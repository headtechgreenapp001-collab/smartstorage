
import 'dart:io' show Platform;

import 'package:dio/dio.dart';

class ApiException implements Exception {
  ApiException({
    required this.message,
    this.statusCode,
    this.code,
    this.isNetwork = false,
  });

  final String message;
  final int? statusCode;
  final String? code;
  final bool isNetwork;

  bool get isAuth => statusCode == 401 || statusCode == 403;

  factory ApiException.fromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException(
          message: 'Network unavailable',
          isNetwork: true,
        );
      default:
        break;
    }

    final status = e.response?.statusCode;

    if (status == null) {
      return ApiException(
        message: 'Network unavailable',
        isNetwork: true,
      );
    }

    String? code;
    String message = 'Server error ($status)';
    final data = e.response?.data;

    if (data is Map && data['error'] is Map) {
      final err = data['error'] as Map;
      code = err['code']?.toString();
      message = err['message']?.toString() ?? message;
    }

    return ApiException(
      message: message,
      statusCode: status,
      code: code,
    );
  }

  @override
  String toString() => 'ApiException($statusCode, $code): $message';
}

/// HTTPS-only JSON client for the PHP backend.
class ApiClient {
  ApiClient({
    required String baseUrl,
    required this.allowInsecure,
  }) : _dio = Dio(
    BaseOptions(
      baseUrl: baseUrl.endsWith('/')
          ? baseUrl.substring(0, baseUrl.length - 1)
          : baseUrl,
      connectTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Accept': 'application/json'},
      contentType: 'application/json',
    ),
  ) {
    final uri = Uri.tryParse(_dio.options.baseUrl);

    if (uri == null || uri.host.isEmpty) {
      throw ApiException(
        message: 'Invalid server URL',
        code: 'invalid_url',
      );
    }

    if (uri.scheme != 'https' && !allowInsecure) {
      throw ApiException(
        message: 'HTTPS is required for the server URL',
        code: 'https_required',
      );
    }
  }

  final Dio _dio;
  final bool allowInsecure;

  // Android remains android; iPhone is now correctly identified as ios.
  String get _platform => Platform.isIOS ? 'ios' : 'android';

  Future<Map<String, dynamic>> _post(
      String path,
      Map<String, dynamic> body, {
        String? token,
      }) async {
    try {
      final res = await _dio.post<dynamic>(
        path,
        data: body,
        options: Options(
          headers: token == null
              ? null
              : {'Authorization': 'Bearer $token'},
        ),
      );

      return Map<String, dynamic>.from(res.data as Map);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<Map<String, dynamic>> deviceCheck({
    required String deviceId,
    required String appVersion,
    String? token,
  }) =>
      _post(
        '/api/device/check',
        {
          'device_id': deviceId,
          'app_version': appVersion,
          'platform': _platform,
        },
        token: token,
      );

  Future<Map<String, dynamic>> deviceRegister({
    required String deviceId,
    required String appVersion,
    String? enrollmentCode,
  }) =>
      _post(
        '/api/device/register',
        {
          'device_id': deviceId,
          'app_version': appVersion,
          'platform': _platform,
          if (enrollmentCode != null && enrollmentCode.isNotEmpty)
            'enrollment_code': enrollmentCode,
        },
      );

  Future<Map<String, dynamic>> syncFiles({
    required String token,
    required Map<String, dynamic> body,
  }) =>
      _post('/api/files/sync', body, token: token);

  Future<Map<String, dynamic>> revokeSelf({
    required String deviceId,
    required String token,
  }) =>
      _post('/api/devices/$deviceId/revoke', const {}, token: token);
}
