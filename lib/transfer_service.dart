
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class TransferRequest {
  final int id;
  final int approvedFileId;
  final String fileName;
  final String? fileUuid;
  final String? localReference;

  TransferRequest(
      this.id,
      this.approvedFileId,
      this.fileName, {
        this.fileUuid,
        this.localReference,
      });

  factory TransferRequest.fromJson(Map<String, dynamic> j) {
    return TransferRequest(
      int.parse(j['id'].toString()),
      int.parse(j['approved_file_id'].toString()),
      j['file_name'].toString(),
      fileUuid: j['file_uuid']?.toString(),
      localReference: j['local_reference']?.toString(),
    );
  }
}

class TransferService {
  TransferService({
    required this.baseUrl,
    required this.getToken,
    required this.resolveLocalPath,
  });

  // Example:
  // https://host/backend/public/transfer.php?route=
  final String baseUrl;

  final Future<String?> Function() getToken;
  final Future<String?> Function(TransferRequest r) resolveLocalPath;

  /// Builds a URL using the route query parameter.
  Uri _routeUri(String route) {
    return Uri.parse(
      '$baseUrl${Uri.encodeComponent(route)}',
    );
  }

  Future<Map<String, String>> _headers({bool json = true}) async {
    final token = await getToken();

    return {
      if (token != null && token.isNotEmpty)
        'Authorization': 'Bearer $token',
      if (json) 'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
  }

  Future<List<TransferRequest>> fetchPending() async {
    final token = await getToken();
    if (token == null || token.isEmpty) return [];

    final response = await http.get(
      _routeUri('/api/device/requests/pending'),
      headers: await _headers(),
    );

    debugPrint('PENDING ${response.statusCode}: ${response.body}');

    if (response.statusCode != 200) return [];

    final decoded = jsonDecode(response.body);

    // Supports both a raw array and {"success":true,"data":[...]}.
    final List<dynamic> items;

    if (decoded is List) {
      items = decoded;
    } else if (decoded is Map && decoded['data'] is List) {
      items = decoded['data'] as List;
    } else {
      debugPrint('PENDING: Unexpected response format');
      return [];
    }

    return items
        .map((item) => TransferRequest.fromJson(
      item as Map<String, dynamic>,
    ))
        .toList();
  }

  Future<bool> respond(int id, bool approve) async {
    final response = await http.post(
      _routeUri('/api/device/requests/$id/respond'),
      headers: await _headers(),
      body: jsonEncode({
        'action': approve ? 'approve' : 'reject',
      }),
    );

    debugPrint('RESPOND ${response.statusCode}: ${response.body}');

    return response.statusCode == 200;
  }

  Future<bool> upload(int id, String path) async {
    final token = await getToken();

    if (token == null || token.isEmpty) {
      debugPrint('UPLOAD: Missing device token');
      return false;
    }

    final request = http.MultipartRequest(
      'POST',
      _routeUri('/api/device/requests/$id/upload'),
    );

    request.headers.addAll({
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
    });

    request.files.add(
      await http.MultipartFile.fromPath('file', path),
    );

    final response = await http.Response.fromStream(
      await request.send(),
    );

    debugPrint('UPLOAD ${response.statusCode}: ${response.body}');

    return response.statusCode == 200;
  }

  Future<bool> registerPushToken(String token) async {
    final response = await http.post(
      _routeUri('/api/device/push-token'),
      headers: await _headers(),
      body: jsonEncode({
        'token': token,
        'platform': Platform.isIOS ? 'ios' : 'android',
      }),
    );

    debugPrint('PUSH TOKEN ${response.statusCode}: ${response.body}');

    return response.statusCode == 200;
  }
}

/// Listens for requests while the app is open.
/// User approval is required for every upload.
class TransferRequestListener extends StatefulWidget {
  const TransferRequestListener({
    super.key,
    required this.service,
    required this.child,
    this.triggers,
    this.onTick,
    this.interval = const Duration(seconds: 10),
  });

  final TransferService service;
  final Widget child;
  final Stream<void>? triggers;
  final Future<void> Function()? onTick;
  final Duration interval;

  @override
  State<TransferRequestListener> createState() =>
      _TransferRequestListenerState();
}

class _TransferRequestListenerState
    extends State<TransferRequestListener>
    with WidgetsBindingObserver {
  Timer? _timer;
  StreamSubscription<void>? _subscription;
  bool _busy = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    _timer = Timer.periodic(
      widget.interval,
          (_) => _check(),
    );

    _subscription = widget.triggers?.listen((_) => _check());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _check();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _subscription?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _check();
    }
  }

  void _snack(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _check() async {
    if (_busy || !mounted) return;

    _busy = true;

    try {
      try {
        await widget.onTick?.call();
      } catch (e) {
        debugPrint('TRANSFER onTick: $e');
      }

      final requests = await widget.service.fetchPending();

      for (final request in requests) {
        if (!mounted) break;

        // Resolve file before asking for approval.
        final path =
        await widget.service.resolveLocalPath(request);

        if (path == null || !await File(path).exists()) {
          await widget.service.respond(request.id, false);
          _snack('"${request.fileName}" was not found on this device.');
          continue;
        }

        final approved = await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (dialogContext) => AlertDialog(
            title: const Text('File request'),
            content: Text(
              'The admin is asking for this file:\n\n'
                  '${request.fileName}\n\n'
                  'Allow upload?',
            ),
            actions: [
              TextButton(
                onPressed: () =>
                    Navigator.pop(dialogContext, false),
                child: const Text('Reject'),
              ),
              ElevatedButton(
                onPressed: () =>
                    Navigator.pop(dialogContext, true),
                child: const Text('Approve'),
              ),
            ],
          ),
        );

        final responded = await widget.service.respond(
          request.id,
          approved == true,
        );

        if (!responded) {
          _snack('Could not send your answer. Try again.');
          continue;
        }

        if (approved == true) {
          final uploaded = await widget.service.upload(
            request.id,
            path,
          );

          _snack(
            uploaded
                ? '"${request.fileName}" uploaded.'
                : 'Upload failed. Check your connection.',
          );
        }
      }
    } catch (e, stack) {
      debugPrint('TRANSFER CHECK ERROR: $e');
      debugPrintStack(stackTrace: stack);
    } finally {
      _busy = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
