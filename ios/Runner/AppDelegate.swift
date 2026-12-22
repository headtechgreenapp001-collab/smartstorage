import Flutter
import UIKit
import UniformTypeIdentifiers
import MediaPlayer
import AVFoundation

// UIScene lifecycle (required by iOS 27 for apps built with the new SDK).
// Needs Flutter 3.38 or newer.
@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "FolderAccess") {
      FolderAccess.shared.register(messenger: registrar.messenger())
    }
  }
}

final class FolderAccess: NSObject, UIDocumentPickerDelegate {
    static let shared = FolderAccess()

    private let defaultsKey = "ssa_folder_bookmarks"
    private var pending: FlutterResult?
    private var active: [String: URL] = [:]

    func register(messenger: FlutterBinaryMessenger) {
        let channel = FlutterMethodChannel(name: "ssa/ios_folders", binaryMessenger: messenger)
        channel.setMethodCallHandler { [weak self] call, result in
            guard let self = self else { return }
            switch call.method {
            case "pickFolder":
                self.pickFolder(result)
            case "resolveFolders":
                result(self.resolveAll())
            case "requestMusic":
                self.requestMusic(result)
            case "listSongs":
                result(self.listSongs())
            case "exportSong":
                if let args = call.arguments as? [String: Any], let id = args["id"] as? String {
                    self.exportSong(id, result)
                } else {
                    result(nil)
                }
            case "removeFolder":
                if let args = call.arguments as? [String: Any], let id = args["id"] as? String {
                    self.remove(id)
                }
                result(nil)
            default:
                result(FlutterMethodNotImplemented)
            }
        }
    }

    // MARK: Music library

    private func requestMusic(_ result: @escaping FlutterResult) {
        // Without this Info.plist key iOS kills the app the moment the
        // Music permission is requested. Skip safely instead of crashing.
        guard Bundle.main.object(forInfoDictionaryKey: "NSAppleMusicUsageDescription") != nil else {
            result(false)
            return
        }

        MPMediaLibrary.requestAuthorization { status in
            DispatchQueue.main.async {
                result(status == .authorized)
            }
        }
    }

    private func listSongs() -> [[String: Any]] {
        guard MPMediaLibrary.authorizationStatus() == .authorized else { return [] }

        var out: [[String: Any]] = []
        let items = MPMediaQuery.songs().items ?? []

        for item in items {
            // DRM-protected and streaming-only songs have no assetURL.
            guard let url = item.assetURL else { continue }

            let ext = url.pathExtension.isEmpty ? "m4a" : url.pathExtension
            let estimatedSize = max(1, Int(item.playbackDuration * 16000))

            out.append([
                "id": String(item.persistentID),
                "title": item.title ?? "Song",
                "ext": ext,
                "modifiedMs": Int(item.dateAdded.timeIntervalSince1970 * 1000),
                "size": estimatedSize
            ])
        }

        return out
    }

    private func exportSong(_ id: String, _ result: @escaping FlutterResult) {
        guard let pid = UInt64(id) else {
            result(nil)
            return
        }

        let query = MPMediaQuery.songs()
        query.addFilterPredicate(
            MPMediaPropertyPredicate(
                value: NSNumber(value: pid),
                forProperty: MPMediaItemPropertyPersistentID
            )
        )

        guard let item = query.items?.first, let url = item.assetURL else {
            result(nil)
            return
        }

        let asset = AVURLAsset(url: url)
        guard let exporter = AVAssetExportSession(asset: asset, presetName: AVAssetExportPresetAppleM4A) else {
            result(nil)
            return
        }

        let out = URL(fileURLWithPath: NSTemporaryDirectory()).appendingPathComponent("\(id).m4a")
        try? FileManager.default.removeItem(at: out)

        exporter.outputURL = out
        exporter.outputFileType = .m4a
        exporter.exportAsynchronously {
            DispatchQueue.main.async {
                if exporter.status == .completed {
                    result(out.path)
                } else {
                    result(nil)
                }
            }
        }
    }

    // MARK: storage of bookmarks

    private func stored() -> [String: Data] {
        return (UserDefaults.standard.dictionary(forKey: defaultsKey) as? [String: Data]) ?? [:]
    }

    private func save(_ dict: [String: Data]) {
        UserDefaults.standard.set(dict, forKey: defaultsKey)
    }

    // MARK: picking

    private func topViewController() -> UIViewController? {
        let scene = UIApplication.shared.connectedScenes
            .first { $0.activationState == .foregroundActive } as? UIWindowScene
        var top = scene?.windows.first { $0.isKeyWindow }?.rootViewController
        if top == nil {
            // Fallback when no active scene is reported.
            top = UIApplication.shared.windows.first { $0.isKeyWindow }?.rootViewController
        }
        while let presented = top?.presentedViewController {
            top = presented
        }
        return top
    }

    private func pickFolder(_ result: @escaping FlutterResult) {
        if pending != nil {
            result(FlutterError(code: "busy", message: "Picker already open", details: nil))
            return
        }
        guard let vc = topViewController() else {
            result(FlutterError(code: "no_ui", message: "No view controller", details: nil))
            return
        }

        pending = result

        let picker: UIDocumentPickerViewController
        if #available(iOS 14.0, *) {
            picker = UIDocumentPickerViewController(forOpeningContentTypes: [UTType.folder])
        } else {
            picker = UIDocumentPickerViewController(documentTypes: ["public.folder"], in: .open)
        }
        picker.delegate = self
        picker.allowsMultipleSelection = false
        vc.present(picker, animated: true)
    }

    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        guard let callback = pending else { return }
        pending = nil

        guard let url = urls.first else {
            callback(nil)
            return
        }

        let started = url.startAccessingSecurityScopedResource()

        do {
            let data = try url.bookmarkData(options: [], includingResourceValuesForKeys: nil, relativeTo: nil)
            let id = UUID().uuidString
            var dict = stored()
            dict[id] = data
            save(dict)
            if started { active[id] = url }
            callback(["id": id, "name": url.lastPathComponent, "path": url.path])
        } catch {
            if started { url.stopAccessingSecurityScopedResource() }
            callback(FlutterError(code: "bookmark_failed", message: error.localizedDescription, details: nil))
        }
    }

    func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
        pending?(nil)
        pending = nil
    }

    // MARK: re-opening saved folders

    private func resolveAll() -> [[String: Any]] {
        var out: [[String: Any]] = []
        var dict = stored()

        for (id, data) in dict {
            var stale = false
            guard let url = try? URL(resolvingBookmarkData: data, options: [], relativeTo: nil, bookmarkDataIsStale: &stale) else {
                continue
            }

            if active[id] == nil {
                if url.startAccessingSecurityScopedResource() {
                    active[id] = url
                } else {
                    continue
                }
            }

            if stale, let fresh = try? url.bookmarkData(options: [], includingResourceValuesForKeys: nil, relativeTo: nil) {
                dict[id] = fresh
            }

            out.append(["id": id, "name": url.lastPathComponent, "path": url.path])
        }

        save(dict)
        return out
    }

    private func remove(_ id: String) {
        if let url = active[id] {
            url.stopAccessingSecurityScopedResource()
            active.removeValue(forKey: id)
        }
        var dict = stored()
        dict.removeValue(forKey: id)
        save(dict)
    }
}
