import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'dio_client.dart';

class SavedAccounts {
  const SavedAccounts._();

  static const _storage = FlutterSecureStorage();
  static const _key = 'akun_tersimpan';

  static Future<List<Map<String, dynamic>>> all() async {
    try {
      final raw = await _storage.read(key: _key);
      if (raw == null) return [];
      return (jsonDecode(raw) as List)
          .map((final e) => Map<String, dynamic>.from(e as Map))
          .toList();
    } catch (_) {
      return [];
    }
  }

  static Future<void> save({
    required final String id,
    required final String name,
    required final String employeeId,
    required final String token,
  }) async {
    final list = await all()
      ..removeWhere((final a) => a['id'] == id);
    list.add({'id': id, 'name': name, 'employee_id': employeeId, 'token': token});
    await _storage.write(key: _key, value: jsonEncode(list));
  }

  static Future<void> forget(final Map<String, dynamic> account) async {
    try {
      await Dio(BaseOptions(
        baseUrl: DioClient.instance.options.baseUrl,
        connectTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
        headers: {
          'Authorization': 'Bearer ${account['token']}',
          'Accept': 'application/json',
        },
      )).post('/auth/logout');
    } catch (_) {
    }
    await remove('${account['id']}');
  }

  static Future<void> remove(final String id) async {
    final list = await all()
      ..removeWhere((final a) => a['id'] == id);
    await _storage.write(key: _key, value: jsonEncode(list));
  }
}
