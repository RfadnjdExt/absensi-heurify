import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../models/check_in_model.dart';

class CheckInService {
  CheckInService(this._dio);

  final Dio _dio;

  static const String endpoint = 'quiet-check-in';

  Future<void> send(final CheckInModel data) async {
    try {
      await _dio.post(endpoint, data: data.toJson());
    } on DioException catch (e) {
      debugPrint('URL: ${e.requestOptions.method} ${e.requestOptions.uri}');
      debugPrint('Status: ${e.response?.statusCode}');
      debugPrint('Body: ${e.response?.data}');
      rethrow;
    }
  }
}
