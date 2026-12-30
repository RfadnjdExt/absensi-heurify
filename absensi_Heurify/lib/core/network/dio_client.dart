import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class DioClient {
  DioClient._();

  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: kIsWeb ? 'http://127.0.0.1:8000/api' : 'http://10.0.2.2:8000/api',
  );

  static const _storage = FlutterSecureStorage();
  static const _tokenKey = 'auth_token';

  static final Dio instance = _create();

  static Dio _create() {
    final dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Accept': 'application/json'},
    ));

    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (final options, final handler) async {
        final token = await getAuthToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onError: (final error, final handler) {
        debugPrint('API ${error.response?.statusCode}: '
            '${error.requestOptions.method} ${error.requestOptions.uri}');
        handler.next(error);
      },
    ));

    return dio;
  }

  static Future<void> setAuthToken(final String token) =>
      _storage.write(key: _tokenKey, value: token);

  static Future<String?> getAuthToken() => _storage.read(key: _tokenKey);

  static Future<void> clearAuthToken() => _storage.delete(key: _tokenKey);
}
