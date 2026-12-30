import 'package:flutter_test/flutter_test.dart';
import 'package:absensi_heurify/models/attendance_model.dart';

void main() {
  group('MomentValidationRequest', () {
    test('should serialize and deserialize correctly', () {
      final request = const MomentValidationRequest(
        latitude: -6.2088,
        longitude: 106.8456,
        attendanceType: 'clock_in',
        timestampMs: 1700000000000,
      );

      final json = request.toJson();
      expect(json['latitude'], -6.2088);
      expect(json['longitude'], 106.8456);
      expect(json['attendanceType'], 'clock_in');

      final deserialized = MomentValidationRequest.fromJson(json);
      expect(deserialized.latitude, -6.2088);
      expect(deserialized.attendanceType, 'clock_in');
    });
  });

  group('MomentValidationResponse', () {
    test('should serialize and deserialize correctly', () {
      final response = MomentValidationResponse(
        status: 'verified',
        attendanceId: 'att_123',
        validatedAt: DateTime(2024, 1, 15, 8, 0, 0),
        momentTrustToken: 'token_abc',
        isWithinGeofence: true,
        distanceToZoneMeters: 0.0,
      );

      final json = response.toJson();
      expect(json['status'], 'verified');
      expect(json['attendanceId'], 'att_123');

      final deserialized = MomentValidationResponse.fromJson(json);
      expect(deserialized.status, 'verified');
      expect(deserialized.attendanceId, 'att_123');
    });
  });

  group('AttendanceRecord', () {
    test('should serialize and deserialize correctly', () {
      final record = AttendanceRecord(
        id: 'att_1',
        employeeId: 'EMP001',
        clockInTime: DateTime(2024, 1, 15, 8, 0, 0),
        clockOutTime: null,
        midDayPivotTime: null,
        status: 'hadir',
        location: '-6.2088,106.8456',
        latitude: -6.2088,
        longitude: 106.8456,
        momentTrustToken: 'token_abc',
        isWithinGeofence: true,
        distanceToZoneMeters: 0.0,
        createdAt: DateTime(2024, 1, 15, 8, 0, 0),
        updatedAt: DateTime(2024, 1, 15, 8, 0, 0),
      );

      final json = record.toJson();
      expect(json['id'], 'att_1');
      expect(json['status'], 'hadir');

      final deserialized = AttendanceRecord.fromJson(json);
      expect(deserialized.id, 'att_1');
      expect(deserialized.status, 'hadir');
    });
  });
}
