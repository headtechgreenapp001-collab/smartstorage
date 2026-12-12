package com.example.smart_storage

import android.app.Activity
import android.app.usage.StorageStatsManager
import android.content.ContentResolver
import android.content.ContentUris
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.database.ContentObserver
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.os.Handler
import android.os.Looper
import android.os.StatFs
import android.os.storage.StorageManager
import android.provider.DocumentsContract
import android.provider.MediaStore
import android.provider.Settings
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.util.ArrayDeque
import java.util.concurrent.Executors

/**
 * Android-only plumbing for the Flutter app. Metadata only: this class never
 * opens a file stream and never reads file content.
 *
 * Works with or without an Activity (the WorkManager worker registers it on a
 * headless engine with activity = null).
 */
class StorageChannels private constructor(
    private val context: Context,
    messenger: BinaryMessenger,
    @Volatile private var activity: Activity?
) : MethodChannel.MethodCallHandler, EventChannel.StreamHandler {

    companion object {
        const val METHOD_CHANNEL = "ssa/storage"
        const val EVENT_CHANNEL = "ssa/changes"
        private const val REQ_PERMS = 7101
        private const val REQ_TREE = 7102

        fun register(messenger: BinaryMessenger, context: Context, activity: Activity?): StorageChannels =
            StorageChannels(context, messenger, activity)
    }

    private val io = Executors.newSingleThreadExecutor()
    private val main = Handler(Looper.getMainLooper())
    private val methodChannel = MethodChannel(messenger, METHOD_CHANNEL)
    private val eventChannel = EventChannel(messenger, EVENT_CHANNEL)

    private var eventSink: EventChannel.EventSink? = null
    private var observer: ContentObserver? = null
    private var debounce: Runnable? = null

    private var pendingPermResult: MethodChannel.Result? = null
    private var pendingTreeResult: MethodChannel.Result? = null

    init {
        methodChannel.setMethodCallHandler(this)
        eventChannel.setStreamHandler(this)
    }

    fun dispose() {
        methodChannel.setMethodCallHandler(null)
        eventChannel.setStreamHandler(null)
        unregisterObserver()
        activity = null
        io.shutdown()
    }

    // ------------------------------------------------------------------
    // MethodChannel
    // ------------------------------------------------------------------
    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "permissionState" -> result.success(permissionMap())
            "requestMediaPermission" -> requestMediaPermission(result)
            "openAllFilesSettings" -> openAllFilesSettings(result)
            "pickFolder" -> pickFolder(result)
            "persistedFolders" -> result.success(persistedFolders())
            "releaseFolder" -> {
                val uri = call.argument<String>("uri")
                if (uri == null) {
                    result.error("bad_args", "uri missing", null)
                } else {
                    try {
                        context.contentResolver.releasePersistableUriPermission(
                            Uri.parse(uri), Intent.FLAG_GRANT_READ_URI_PERMISSION
                        )
                    } catch (_: Exception) {
                    }
                    result.success(null)
                }
            }
            "storageStats" -> async(result) { storageStats() }
            "mediaGeneration" -> async(result) { mediaGeneration() }
            "queryMedia" -> {
                val after = (call.argument<Number>("afterId") ?: 0).toLong()
                val limit = (call.argument<Number>("limit") ?: 1000).toInt()
                async(result) { queryMedia(after, limit) }
            }
            "scanFolder" -> {
                val uri = call.argument<String>("uri")
                if (uri == null) result.error("bad_args", "uri missing", null)
                else async(result) { scanFolder(uri) }
            }
            "scheduleBackground" -> {
                val enabled = call.argument<Boolean>("enabled") ?: true
                if (enabled) ReconcileWorker.schedule(context) else ReconcileWorker.cancel(context)
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    /** Runs blocking work off the main thread and posts the result back. */
    private fun async(result: MethodChannel.Result, block: () -> Any?) {
        io.execute {
            try {
                val value = block()
                main.post { result.success(value) }
            } catch (e: SecurityException) {
                main.post { result.error("permission_lost", e.message, null) }
            } catch (e: Exception) {
                main.post { result.error("native_error", e.message, null) }
            }
        }
    }

    // ------------------------------------------------------------------
    // Permissions
    // ------------------------------------------------------------------
    private fun granted(p: String) =
        context.checkSelfPermission(p) == PackageManager.PERMISSION_GRANTED

    private fun mediaPermissions(): Array<String> =
        if (Build.VERSION.SDK_INT >= 33) arrayOf(
            "android.permission.READ_MEDIA_IMAGES",
            "android.permission.READ_MEDIA_VIDEO",
            "android.permission.READ_MEDIA_AUDIO"
        ) else arrayOf("android.permission.READ_EXTERNAL_STORAGE")

    private fun permissionMap(): Map<String, Any> {
        val perms = mediaPermissions()
        val any = perms.any { granted(it) }
        val all = perms.all { granted(it) }
        val allFiles = if (Build.VERSION.SDK_INT >= 30) Environment.isExternalStorageManager() else false
        return mapOf(
            "sdk" to Build.VERSION.SDK_INT,
            "anyMedia" to any,
            "allMedia" to all,
            "allFiles" to allFiles
        )
    }

    private fun requestMediaPermission(result: MethodChannel.Result) {
        val act = activity
        if (act == null) {
            result.error("no_activity", "Permission requests need a visible screen", null)
            return
        }
        if (mediaPermissions().all { granted(it) }) {
            result.success(permissionMap())
            return
        }
        pendingPermResult?.success(permissionMap())
        pendingPermResult = result
        act.requestPermissions(mediaPermissions(), REQ_PERMS)
    }

    fun onPermissionsResult(requestCode: Int) {
        if (requestCode == REQ_PERMS) {
            pendingPermResult?.success(permissionMap())
            pendingPermResult = null
        }
    }

    private fun openAllFilesSettings(result: MethodChannel.Result) {
        val act = activity
        if (act == null || Build.VERSION.SDK_INT < 30) {
            result.success(null)
            return
        }
        try {
            val intent = Intent(
                Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,
                Uri.parse("package:${context.packageName}")
            )
            act.startActivity(intent)
        } catch (e: Exception) {
            act.startActivity(Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION))
        }
        result.success(null)
    }

    // ------------------------------------------------------------------
    // Storage Access Framework
    // ------------------------------------------------------------------
    private fun pickFolder(result: MethodChannel.Result) {
        val act = activity
        if (act == null) {
            result.error("no_activity", "Folder picker needs a visible screen", null)
            return
        }
        pendingTreeResult?.success(null)
        pendingTreeResult = result
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT_TREE).apply {
            addFlags(
                Intent.FLAG_GRANT_READ_URI_PERMISSION or
                        Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION
            )
        }
        @Suppress("DEPRECATION")
        act.startActivityForResult(intent, REQ_TREE)
    }

    fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != REQ_TREE) return false
        val res = pendingTreeResult
        pendingTreeResult = null
        val uri = data?.data
        if (resultCode == Activity.RESULT_OK && uri != null) {
            try {
                context.contentResolver.takePersistableUriPermission(
                    uri, Intent.FLAG_GRANT_READ_URI_PERMISSION
                )
                res?.success(uri.toString())
            } catch (e: Exception) {
                res?.error("native_error", e.message, null)
            }
        } else {
            res?.success(null)
        }
        return true
    }

    private fun persistedFolders(): List<String> =
        context.contentResolver.persistedUriPermissions
            .filter { it.isReadPermission && DocumentsContract.isTreeUri(it.uri) }
            .map { it.uri.toString() }

    private fun scanFolder(treeUriStr: String): List<Map<String, Any?>> {
        val treeUri = Uri.parse(treeUriStr)
        val granted = context.contentResolver.persistedUriPermissions
            .any { it.uri == treeUri && it.isReadPermission }
        if (!granted) throw SecurityException("Folder permission no longer granted")

        val out = ArrayList<Map<String, Any?>>()
        val stack = ArrayDeque<String>()
        stack.add(DocumentsContract.getTreeDocumentId(treeUri))
        val projection = arrayOf(
            DocumentsContract.Document.COLUMN_DOCUMENT_ID,
            DocumentsContract.Document.COLUMN_DISPLAY_NAME,
            DocumentsContract.Document.COLUMN_MIME_TYPE,
            DocumentsContract.Document.COLUMN_SIZE,
            DocumentsContract.Document.COLUMN_LAST_MODIFIED
        )
        while (stack.isNotEmpty()) {
            val parent = stack.removeLast()
            val children = DocumentsContract.buildChildDocumentsUriUsingTree(treeUri, parent)
            context.contentResolver.query(children, projection, null, null, null)?.use { c ->
                while (c.moveToNext()) {
                    val docId = c.getString(0)
                    val name = c.getString(1) ?: "unknown"
                    val mime = c.getString(2)
                    if (mime == DocumentsContract.Document.MIME_TYPE_DIR) {
                        stack.add(docId)
                    } else {
                        val docUri = DocumentsContract.buildDocumentUriUsingTree(treeUri, docId)
                        out.add(
                            mapOf(
                                "key" to "saf:$treeUriStr:$docId",
                                "source" to "saf",
                                "name" to name,
                                "size" to (if (c.isNull(3)) 0L else c.getLong(3)),
                                "modifiedMs" to (if (c.isNull(4)) 0L else c.getLong(4)),
                                "mime" to mime,
                                "mediaType" to null,
                                "uri" to docUri.toString(),
                                "path" to null
                            )
                        )
                    }
                }
            }
        }
        return out
    }

    // ------------------------------------------------------------------
    // MediaStore
    // ------------------------------------------------------------------
    private fun volume(): String =
        if (Build.VERSION.SDK_INT >= 29) MediaStore.VOLUME_EXTERNAL_PRIMARY else "external"

    private fun mediaGeneration(): Long? =
        if (Build.VERSION.SDK_INT >= 30) MediaStore.getGeneration(context, volume()) else null

    private fun queryMedia(afterId: Long, limit: Int): Map<String, Any?> {
        val vol = volume()
        val uri = MediaStore.Files.getContentUri(vol)

        // Use the MediaColumns constants directly. FileColumns is a nested
        // Java interface and must not be assigned to a variable in Kotlin.
        val idColumn = MediaStore.MediaColumns._ID
        val nameColumn = MediaStore.MediaColumns.DISPLAY_NAME
        val sizeColumn = MediaStore.MediaColumns.SIZE
        val modifiedColumn = MediaStore.MediaColumns.DATE_MODIFIED
        val mimeColumn = MediaStore.MediaColumns.MIME_TYPE
        val mediaTypeColumn = MediaStore.Files.FileColumns.MEDIA_TYPE
        val relativePathColumn = MediaStore.MediaColumns.RELATIVE_PATH

        val projection = buildList {
            add(idColumn)
            add(nameColumn)
            add(sizeColumn)
            add(modifiedColumn)
            add(mimeColumn)
            add(mediaTypeColumn)
            add("_data")
            if (Build.VERSION.SDK_INT >= 29) add(relativePathColumn)
        }.toTypedArray()

        // Exclude directory rows and, on newer Android versions,
        // pending or trashed MediaStore entries.
        var selection = "$idColumn > ? AND (format IS NULL OR format != 12289)"
        if (Build.VERSION.SDK_INT >= 29) selection += " AND is_pending = 0"
        if (Build.VERSION.SDK_INT >= 30) selection += " AND is_trashed = 0"

        val args = arrayOf(afterId.toString())

        val cursor = if (Build.VERSION.SDK_INT >= 26) {
            val queryArgs = Bundle().apply {
                putString(ContentResolver.QUERY_ARG_SQL_SELECTION, selection)
                putStringArray(ContentResolver.QUERY_ARG_SQL_SELECTION_ARGS, args)
                putStringArray(ContentResolver.QUERY_ARG_SORT_COLUMNS, arrayOf(idColumn))
                putInt(
                    ContentResolver.QUERY_ARG_SORT_DIRECTION,
                    ContentResolver.QUERY_SORT_DIRECTION_ASCENDING
                )
                putInt(ContentResolver.QUERY_ARG_LIMIT, limit)
            }

            context.contentResolver.query(uri, projection, queryArgs, null)
        } else {
            context.contentResolver.query(
                uri,
                projection,
                selection,
                args,
                "$idColumn ASC LIMIT $limit"
            )
        }

        val items = ArrayList<Map<String, Any?>>()
        var lastId = afterId
        var rows = 0

        cursor?.use { c ->
            val iId = c.getColumnIndexOrThrow(idColumn)
            val iName = c.getColumnIndexOrThrow(nameColumn)
            val iSize = c.getColumnIndexOrThrow(sizeColumn)
            val iModified = c.getColumnIndexOrThrow(modifiedColumn)
            val iMime = c.getColumnIndexOrThrow(mimeColumn)
            val iMediaType = c.getColumnIndexOrThrow(mediaTypeColumn)
            val iData = c.getColumnIndex("_data")

            while (c.moveToNext()) {
                rows++

                val id = c.getLong(iId)
                lastId = id

                val name = c.getString(iName) ?: continue

                items.add(
                    mapOf(
                        "key" to "ms:$vol:$id",
                        "source" to "mediastore",
                        "name" to name,
                        "size" to if (c.isNull(iSize)) 0L else c.getLong(iSize),
                        "modifiedMs" to if (c.isNull(iModified)) {
                            0L
                        } else {
                            c.getLong(iModified) * 1000L
                        },
                        "mime" to c.getString(iMime),
                        "mediaType" to c.getInt(iMediaType),
                        "uri" to ContentUris.withAppendedId(uri, id).toString(),
                        "path" to if (iData >= 0) c.getString(iData) else null
                    )
                )
            }
        }

        return mapOf(
            "items" to items,
            "lastId" to lastId,
            "done" to (rows < limit)
        )
    }

    // ------------------------------------------------------------------
    // Device storage (real values only)
    // ------------------------------------------------------------------
    private fun storageStats(): Map<String, Long>? {
        try {
            if (Build.VERSION.SDK_INT >= 26) {
                val ssm = context.getSystemService(Context.STORAGE_STATS_SERVICE) as StorageStatsManager
                return mapOf(
                    "total" to ssm.getTotalBytes(StorageManager.UUID_DEFAULT),
                    "free" to ssm.getFreeBytes(StorageManager.UUID_DEFAULT)
                )
            }
        } catch (_: Exception) {
        }
        return try {
            val st = StatFs(Environment.getDataDirectory().path)
            mapOf("total" to st.blockCountLong * st.blockSizeLong, "free" to st.availableBlocksLong * st.blockSizeLong)
        } catch (_: Exception) {
            null
        }
    }

    // ------------------------------------------------------------------
    // ContentObserver -> EventChannel (debounced)
    // ------------------------------------------------------------------
    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        eventSink = events
        if (observer != null) return
        val obs = object : ContentObserver(main) {
            override fun onChange(selfChange: Boolean) {
                debounce?.let { main.removeCallbacks(it) }
                val r = Runnable { eventSink?.success("changed") }
                debounce = r
                main.postDelayed(r, 3000)
            }
        }
        try {
            context.contentResolver.registerContentObserver(
                MediaStore.Files.getContentUri(volume()), true, obs
            )
            observer = obs
        } catch (_: Exception) {
        }
    }

    override fun onCancel(arguments: Any?) {
        eventSink = null
        unregisterObserver()
    }

    private fun unregisterObserver() {
        observer?.let { context.contentResolver.unregisterContentObserver(it) }
        observer = null
        debounce?.let { main.removeCallbacks(it) }
        debounce = null
    }
}
