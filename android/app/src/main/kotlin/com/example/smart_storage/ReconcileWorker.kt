package com.example.smart_storage

import android.content.Context
import android.os.Handler
import android.os.Looper
import androidx.concurrent.futures.CallbackToFutureAdapter
import androidx.work.BackoffPolicy
import androidx.work.Constraints
import androidx.work.ExistingPeriodicWorkPolicy
import androidx.work.ListenableWorker
import androidx.work.PeriodicWorkRequestBuilder
import androidx.work.WorkManager
import androidx.work.WorkerParameters
import com.google.common.util.concurrent.ListenableFuture
import io.flutter.FlutterInjector
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicBoolean

/**
 * Periodic reconciliation + sync (not continuous polling).
 * Boots a headless Flutter engine, runs Dart `backgroundMain`, and waits for
 * the Dart side to report back through the "ssa/background" channel.
 */
class ReconcileWorker(ctx: Context, params: WorkerParameters) : ListenableWorker(ctx, params) {

    companion object {
        private const val UNIQUE_NAME = "ssa_reconcile"
        private const val TIMEOUT_MS = 8 * 60 * 1000L

        fun schedule(context: Context) {
            val constraints = Constraints.Builder().setRequiresBatteryNotLow(true).build()
            val request = PeriodicWorkRequestBuilder<ReconcileWorker>(6, TimeUnit.HOURS)
                .setConstraints(constraints)
                .setBackoffCriteria(BackoffPolicy.EXPONENTIAL, 15, TimeUnit.MINUTES)
                .build()
            WorkManager.getInstance(context).enqueueUniquePeriodicWork(
                UNIQUE_NAME, ExistingPeriodicWorkPolicy.KEEP, request
            )
        }

        fun cancel(context: Context) {
            WorkManager.getInstance(context).cancelUniqueWork(UNIQUE_NAME)
        }
    }

    private var engine: FlutterEngine? = null
    private var channels: StorageChannels? = null

    override fun startWork(): ListenableFuture<Result> =
        CallbackToFutureAdapter.getFuture { completer ->
            val main = Handler(Looper.getMainLooper())
            val finished = AtomicBoolean(false)

            fun finish(res: Result) {
                if (!finished.compareAndSet(false, true)) return
                main.post {
                    channels?.dispose()
                    channels = null
                    engine?.destroy()
                    engine = null
                    completer.set(res)
                }
            }

            main.post {
                try {
                    val loader = FlutterInjector.instance().flutterLoader()
                    loader.startInitialization(applicationContext)
                    loader.ensureInitializationCompleteAsync(applicationContext, null, main) {
                        val eng = FlutterEngine(applicationContext)
                        engine = eng
                        channels = StorageChannels.register(
                            eng.dartExecutor.binaryMessenger, applicationContext, null
                        )
                        MethodChannel(eng.dartExecutor.binaryMessenger, "ssa/background")
                            .setMethodCallHandler { call, result ->
                                if (call.method == "finished") {
                                    result.success(null)
                                    val ok = call.argument<Boolean>("success") == true
                                    finish(if (ok) Result.success() else Result.retry())
                                } else {
                                    result.notImplemented()
                                }
                            }
                        eng.dartExecutor.executeDartEntrypoint(
                            DartExecutor.DartEntrypoint(loader.findAppBundlePath(), "backgroundMain")
                        )
                        main.postDelayed({ finish(Result.retry()) }, TIMEOUT_MS)
                    }
                } catch (e: Exception) {
                    finish(Result.retry())
                }
            }
            "ssa_reconcile_worker"
        }

    override fun onStopped() {
        Handler(Looper.getMainLooper()).post {
            channels?.dispose()
            channels = null
            engine?.destroy()
            engine = null
        }
    }
}
