import 'package:flutter_test/flutter_test.dart';
import 'package:absensi_heurify/models/dead_zone_model.dart';

void main() {
  group('DeadZoneProfile', () {
    test('should serialize and deserialize correctly', () {
      final profile = DeadZoneProfile(
        id: 'dz_1',
        employeeId: 'EMP001',
        latitude: -6.2088,
        longitude: 106.8456,
        zoneName: 'Kantor Pusat',
        signalStatus: 'weak',
        signalStrengthPercent: 25,
        isDeadZone: false,
        lastChecked: DateTime(2024, 1, 15, 10, 0, 0),
        recommendedActions: ['Pindah ke area lain'],
      );

      final json = profile.toJson();
      expect(json['id'], 'dz_1');
      expect(json['employeeId'], 'EMP001');
      expect(json['latitude'], -6.2088);
      expect(json['isDeadZone'], false);

      final deserialized = DeadZoneProfile.fromJson(json);
      expect(deserialized.id, 'dz_1');
      expect(deserialized.signalStrengthPercent, 25);
    });
  });

  group('CheckSignalRequest', () {
    test('should serialize and deserialize correctly', () {
      final request = const CheckSignalRequest(
        latitude: -6.2088,
        longitude: 106.8456,
      );

      final json = request.toJson();
      expect(json['latitude'], -6.2088);
      expect(json['longitude'], 106.8456);

      final deserialized = CheckSignalRequest.fromJson(json);
      expect(deserialized.latitude, -6.2088);
    });
  });

  group('SignalHistory', () {
    test('should serialize and deserialize correctly', () {
      final history = SignalHistory(
        employeeId: 'EMP001',
        checkedAt: DateTime(2024, 1, 15, 10, 0, 0),
        latitude: -6.2088,
        longitude: 106.8456,
        signalStatus: 'strong',
        signalStrengthPercent: 85,
      );

      final json = history.toJson();
      expect(json['employeeId'], 'EMP001');
      expect(json['signalStatus'], 'strong');

      final deserialized = SignalHistory.fromJson(json);
      expect(deserialized.employeeId, 'EMP001');
      expect(deserialized.signalStrengthPercent, 85);
    });
  });
}
