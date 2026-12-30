import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:geolocator/geolocator.dart';

class LocationService {
  const LocationService._();

  static Future<({double? latitude, double? longitude, String? error})>
      current() async {
    try {
      if (!kIsWeb) {
        final serviceEnabled = await Geolocator.isLocationServiceEnabled();
        if (!serviceEnabled) {
          return (
            latitude: null,
            longitude: null,
            error: 'GPS/lokasi tidak aktif',
          );
        }
        var permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }
        if (permission == LocationPermission.denied ||
            permission == LocationPermission.deniedForever) {
          return (
            latitude: null,
            longitude: null,
            error: 'Izin lokasi ditolak',
          );
        }
      }
      try {
        final pos = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
            timeLimit: Duration(seconds: 12),
          ),
        );
        return (latitude: pos.latitude, longitude: pos.longitude, error: null);
      } on TimeoutException {
        final pos = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.low,
            timeLimit: Duration(seconds: 10),
          ),
        );
        return (latitude: pos.latitude, longitude: pos.longitude, error: null);
      }
    } on TimeoutException {
      return (
        latitude: null,
        longitude: null,
        error: 'GPS timeout - pastikan izin lokasi browser diizinkan',
      );
    } on PermissionDeniedException {
      return (
        latitude: null,
        longitude: null,
        error: 'Izin lokasi ditolak - klik ikon lokasi di address bar',
      );
    } on LocationServiceDisabledException {
      return (
        latitude: null,
        longitude: null,
        error: 'GPS/lokasi tidak aktif',
      );
    } catch (e) {
      final s = '$e';
      final short = s.length > 70 ? s.substring(0, 70) : s;
      return (
        latitude: null,
        longitude: null,
        error: 'Lokasi tidak tersedia ($short)',
      );
    }
  }
}
