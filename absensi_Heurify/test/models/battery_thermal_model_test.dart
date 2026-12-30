import 'package:flutter_test/flutter_test.dart';
import 'package:absensi_heurify/models/battery_thermal_model.dart';

void main() {
  group('BatteryThermalStatus', () {
    test('should serialize and deserialize correctly', () {
      final status = BatteryThermalStatus(
        id: 'bt_1',
        employeeId: 'EMP001',
        batteryLevelPercent: 45,
        isCharging: false,
        temperatureCelsius: 32.5,
        thermalState: 'warm',
        isPowerSaveMode: false,
        checkedAt: DateTime(2024, 1, 15, 10, 0, 0),
        recommendations: ['Aktifkan mode hemat daya'],
      );

      final json = status.toJson();
      expect(json['id'], 'bt_1');
      expect(json['employeeId'], 'EMP001');
      expect(json['batteryLevelPercent'], 45);
      expect(json['thermalState'], 'warm');

      final deserialized = BatteryThermalStatus.fromJson(json);
      expect(deserialized.id, 'bt_1');
      expect(deserialized.batteryLevelPercent, 45);
    });
  });

  group('BatteryThermalRequest', () {
    test('should serialize and deserialize correctly', () {
      final request = const BatteryThermalRequest(employeeId: 'EMP001');

      final json = request.toJson();
      expect(json['employeeId'], 'EMP001');

      final deserialized = BatteryThermalRequest.fromJson(json);
      expect(deserialized.employeeId, 'EMP001');
    });
  });

  group('BatteryThermalHistory', () {
    test('should serialize and deserialize correctly', () {
      final history = BatteryThermalHistory(
        employeeId: 'EMP001',
        periodStart: DateTime(2024, 1, 8),
        periodEnd: DateTime(2024, 1, 15),
        averageBatteryLevel: 75,
        criticalTemperatureEvents: 0,
        powerSaveActivations: 2,
      );

      final json = history.toJson();
      expect(json['employeeId'], 'EMP001');
      expect(json['averageBatteryLevel'], 75);

      final deserialized = BatteryThermalHistory.fromJson(json);
      expect(deserialized.employeeId, 'EMP001');
      expect(deserialized.averageBatteryLevel, 75);
    });
  });
}
