import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../core/network/dio_client.dart';

class Profile {
  Profile(this.userId, final Map<dynamic, dynamic> json)
      : name = json['name']?.toString() ?? '-',
        email = json['email']?.toString() ?? '-',
        phone = json['phone']?.toString() ?? '',
        address = json['address']?.toString() ?? '',
        photo = json['photo'] == null ? null : base64Decode(json['photo'] as String);

  final String userId;
  final String name;
  final String email;
  final String phone;
  final String address;
  final Uint8List? photo;
}

/// Satu sumber data profil untuk Home dan menu Lainnya.
class ProfileStore {
  ProfileStore._();

  static final ValueNotifier<Profile?> profile = ValueNotifier<Profile?>(null);
  static String? _requestedFor;

  static Future<void> load(final String userId) async {
    if (_requestedFor == userId) return;
    _requestedFor = userId;
    try {
      final response = await DioClient.instance.get('/profile');
      if (_requestedFor == userId) {
        profile.value = Profile(userId, response.data as Map);
      }
    } catch (e) {
      debugPrint('Profil gagal dimuat: $e');
      if (_requestedFor == userId) _requestedFor = null;
    }
  }

  static void save(final String userId, final Map<dynamic, dynamic> json) {
    _requestedFor = userId;
    profile.value = Profile(userId, json);
  }
}
