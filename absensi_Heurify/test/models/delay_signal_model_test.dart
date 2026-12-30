import 'package:flutter_test/flutter_test.dart';
import 'package:absensi_heurify/models/delay_signal_model.dart';

void main() {
  group('DelaySignal', () {
    test('should serialize and deserialize correctly', () {
      final signal = DelaySignal(
        id: 'ds_1',
        employeeId: 'EMP001',
        occurredAt: DateTime(2024, 1, 15, 9, 0, 0),
        reason: 'Macet di jalan raya',
        escalationLevel: 'light',
        estimatedDelayMinutes: 15,
        isNotified: true,
        isAcknowledged: false,
        acknowledgedBy: null,
        acknowledgedAt: null,
      );

      final json = signal.toJson();
      expect(json['id'], 'ds_1');
      expect(json['employeeId'], 'EMP001');
      expect(json['reason'], 'Macet di jalan raya');
      expect(json['escalationLevel'], 'light');

      final deserialized = DelaySignal.fromJson(json);
      expect(deserialized.id, 'ds_1');
      expect(deserialized.reason, 'Macet di jalan raya');
    });
  });

  group('SendDelaySignalRequest', () {
    test('should serialize and deserialize correctly', () {
      final request = const SendDelaySignalRequest(
        employeeId: 'EMP001',
        reason: 'Test reason',
        escalationLevel: 'medium',
        estimatedDelayMinutes: 30,
      );

      final json = request.toJson();
      expect(json['employeeId'], 'EMP001');
      expect(json['reason'], 'Test reason');
      expect(json['escalationLevel'], 'medium');
      expect(json['estimatedDelayMinutes'], 30);

      final deserialized = SendDelaySignalRequest.fromJson(json);
      expect(deserialized.employeeId, 'EMP001');
      expect(deserialized.estimatedDelayMinutes, 30);
    });
  });

  group('DelaySignalHistory', () {
    test('should serialize and deserialize correctly', () {
      final history = DelaySignalHistory(
        employeeId: 'EMP001',
        periodStart: DateTime(2024, 1, 1),
        periodEnd: DateTime(2024, 1, 15),
        totalSignals: 3,
        lightSignals: 2,
        mediumSignals: 1,
        heavySignals: 0,
        acknowledgedSignals: 1,
      );

      final json = history.toJson();
      expect(json['employeeId'], 'EMP001');
      expect(json['totalSignals'], 3);

      final deserialized = DelaySignalHistory.fromJson(json);
      expect(deserialized.employeeId, 'EMP001');
      expect(deserialized.totalSignals, 3);
    });
  });
}
