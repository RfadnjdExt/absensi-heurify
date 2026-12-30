import 'package:flutter/services.dart';

class MethodChannelBridge {
  static const platform = MethodChannel('com.heurify.absensi/method');

  static Future<Map<String, dynamic>?> validateMoment({
    required final double latitude,
    required final double longitude,
    required final String attendanceType,
  }) async {
    try {
      final result = await platform.invokeMapMethod<String, dynamic>(
        'validateMoment',
        {
          'latitude': latitude,
          'longitude': longitude,
          'attendance_type': attendanceType,
          'timestamp_ms': DateTime.now().millisecondsSinceEpoch,
        },
      );
      return result;
    } on PlatformException catch (e) {
      return {'error': e.message, 'code': e.code};
    }
  }

  static Future<void> startGeofenceMonitoring({
    required final double latitude,
    required final double longitude,
    required final double radiusMeters,
  }) async {
    try {
      await platform.invokeMethod('startGeofenceMonitoring', {
        'latitude': latitude,
        'longitude': longitude,
        'radius_meters': radiusMeters,
      });
    } on PlatformException catch (e) {
      throw Exception('Gagal memulai geofence: ${e.message}');
    }
  }

  static Future<Map<String, dynamic>?> getBatteryThermalStatus() async {
    try {
      final result = await platform.invokeMapMethod<String, dynamic>(
        'getBatteryThermalStatus',
      );
      return result;
    } on PlatformException catch (e) {
      return {'error': e.message, 'code': e.code};
    }
  }

  static Future<void> saveEncryptedQueueEntry(final Map<String, dynamic> entry) async {
    try {
      await platform.invokeMethod('saveEncryptedQueueEntry', entry);
    } on PlatformException catch (e) {
      throw Exception('Gagal menyimpan antrean terenkripsi: ${e.message}');
    }
  }

  static Future<void> triggerBackgroundSync() async {
    try {
      await platform.invokeMethod('triggerBackgroundSync');
    } on PlatformException catch (e) {
      throw Exception('Gagal memicu sinkronisasi latar belakang: ${e.message}');
    }
  }

  static Future<Map<String, dynamic>?> checkSignalStatus() async {
    try {
      final result = await platform.invokeMapMethod<String, dynamic>(
        'checkSignalStatus',
      );
      return result;
    } on PlatformException catch (e) {
      return {'error': e.message, 'code': e.code};
    }
  }
}
