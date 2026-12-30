import 'package:flutter_test/flutter_test.dart';
import 'package:absensi_heurify/models/micro_win_model.dart';

void main() {
  group('MicroWin', () {
    test('should serialize and deserialize correctly', () {
      final win = MicroWin(
        id: 'mw_1',
        employeeId: 'EMP001',
        date: DateTime(2024, 1, 15),
        title: 'Selesaikan laporan',
        description: 'Laporan bulanan selesai tepat waktu',
        category: 'productivity',
        moodScore: 4,
        isCelebrated: false,
        createdAt: DateTime(2024, 1, 15, 10, 0, 0),
      );

      final json = win.toJson();
      expect(json['id'], 'mw_1');
      expect(json['employeeId'], 'EMP001');
      expect(json['title'], 'Selesaikan laporan');
      expect(json['category'], 'productivity');

      final deserialized = MicroWin.fromJson(json);
      expect(deserialized.id, 'mw_1');
      expect(deserialized.title, 'Selesaikan laporan');
    });
  });

  group('CreateMicroWinRequest', () {
    test('should serialize and deserialize correctly', () {
      final request = CreateMicroWinRequest(
        employeeId: 'EMP001',
        date: DateTime(2024, 1, 15),
        title: 'Test win',
        description: 'Test description',
        category: 'wellness',
        moodScore: 5,
      );

      final json = request.toJson();
      expect(json['employeeId'], 'EMP001');
      expect(json['moodScore'], 5);

      final deserialized = CreateMicroWinRequest.fromJson(json);
      expect(deserialized.employeeId, 'EMP001');
      expect(deserialized.moodScore, 5);
    });
  });

  group('MicroWinSummary', () {
    test('should serialize and deserialize correctly', () {
      final summary = MicroWinSummary(
        employeeId: 'EMP001',
        periodStart: DateTime(2024, 1, 8),
        periodEnd: DateTime(2024, 1, 15),
        totalWins: 5,
        averageMoodScore: 4,
        topCategories: ['productivity', 'wellness'],
        insights: ['Great week!'],
      );

      final json = summary.toJson();
      expect(json['employeeId'], 'EMP001');
      expect(json['totalWins'], 5);

      final deserialized = MicroWinSummary.fromJson(json);
      expect(deserialized.employeeId, 'EMP001');
      expect(deserialized.totalWins, 5);
    });
  });
}
