import 'package:flutter_test/flutter_test.dart';
import 'package:absensi_heurify/models/break_timer_model.dart';

void main() {
  group('BreakTimerSession', () {
    test('should serialize and deserialize correctly', () {
      final session = BreakTimerSession(
        id: 'bt_1',
        employeeId: 'EMP001',
        startTime: DateTime(2024, 1, 15, 10, 0, 0),
        endTime: null,
        durationMinutes: 15,
        elapsedMinutes: 5,
        isActive: true,
        breakType: 'short',
        status: 'active',
      );

      final json = session.toJson();
      expect(json['id'], 'bt_1');
      expect(json['employeeId'], 'EMP001');
      expect(json['durationMinutes'], 15);
      expect(json['isActive'], true);

      final deserialized = BreakTimerSession.fromJson(json);
      expect(deserialized.id, 'bt_1');
      expect(deserialized.durationMinutes, 15);
    });
  });

  group('StartBreakRequest', () {
    test('should serialize and deserialize correctly', () {
      final request = const StartBreakRequest(
        employeeId: 'EMP001',
        durationMinutes: 15,
        breakType: 'short',
      );

      final json = request.toJson();
      expect(json['employeeId'], 'EMP001');
      expect(json['durationMinutes'], 15);
      expect(json['breakType'], 'short');

      final deserialized = StartBreakRequest.fromJson(json);
      expect(deserialized.employeeId, 'EMP001');
      expect(deserialized.breakType, 'short');
    });
  });

  group('EndBreakRequest', () {
    test('should serialize and deserialize correctly', () {
      final request = const EndBreakRequest(sessionId: 'bt_1');

      final json = request.toJson();
      expect(json['sessionId'], 'bt_1');

      final deserialized = EndBreakRequest.fromJson(json);
      expect(deserialized.sessionId, 'bt_1');
    });
  });

  group('BreakSummary', () {
    test('should serialize and deserialize correctly', () {
      final summary = BreakSummary(
        employeeId: 'EMP001',
        date: DateTime(2024, 1, 15),
        totalBreakMinutes: 45,
        totalSessions: 3,
        onTimeBreaks: 2,
        lateBreaks: 1,
        skippedBreaks: 0,
      );

      final json = summary.toJson();
      expect(json['employeeId'], 'EMP001');
      expect(json['totalBreakMinutes'], 45);

      final deserialized = BreakSummary.fromJson(json);
      expect(deserialized.employeeId, 'EMP001');
      expect(deserialized.totalBreakMinutes, 45);
    });
  });
}
