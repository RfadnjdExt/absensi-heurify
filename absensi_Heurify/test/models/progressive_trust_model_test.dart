import 'package:flutter_test/flutter_test.dart';
import 'package:absensi_heurify/models/progressive_trust_model.dart';

void main() {
  group('ProgressiveTrust', () {
    test('should serialize and deserialize correctly', () {
      final trust = ProgressiveTrust(
        id: 'pt_1',
        employeeId: 'EMP001',
        trustScore: 85,
        trustLevel: 'trusted',
        graceQueueEntries: 2,
        syncedEntries: 10,
        pendingEntries: 1,
        lastSyncAt: DateTime(2024, 1, 15, 9, 0, 0),
        trustFactors: ['Kehadiran tepat waktu'],
        improvementSuggestions: ['Pertahankan konsistensi'],
      );

      final json = trust.toJson();
      expect(json['id'], 'pt_1');
      expect(json['employeeId'], 'EMP001');
      expect(json['trustScore'], 85);
      expect(json['trustLevel'], 'trusted');

      final deserialized = ProgressiveTrust.fromJson(json);
      expect(deserialized.id, 'pt_1');
      expect(deserialized.trustScore, 85);
    });
  });

  group('GraceQueueEntry', () {
    test('should serialize and deserialize correctly', () {
      final entry = GraceQueueEntry(
        id: 'gq_1',
        employeeId: 'EMP001',
        eventType: 'clock_in',
        eventTime: DateTime(2024, 1, 15, 8, 0, 0),
        localData: '{"lat": -6.2088}',
        serverData: null,
        syncStatus: 'pending',
        createdAt: DateTime(2024, 1, 15, 8, 0, 0),
        syncedAt: null,
        conflictReason: null,
      );

      final json = entry.toJson();
      expect(json['id'], 'gq_1');
      expect(json['employeeId'], 'EMP001');
      expect(json['eventType'], 'clock_in');
      expect(json['syncStatus'], 'pending');

      final deserialized = GraceQueueEntry.fromJson(json);
      expect(deserialized.id, 'gq_1');
      expect(deserialized.syncStatus, 'pending');
    });
  });

  group('SyncGraceQueueRequest', () {
    test('should serialize and deserialize correctly', () {
      final request = SyncGraceQueueRequest(
        employeeId: 'EMP001',
        lastSyncAt: DateTime(2024, 1, 14),
        pendingEntryIds: ['gq_1', 'gq_2'],
      );

      final json = request.toJson();
      expect(json['employeeId'], 'EMP001');
      expect(json['pendingEntryIds'], ['gq_1', 'gq_2']);

      final deserialized = SyncGraceQueueRequest.fromJson(json);
      expect(deserialized.employeeId, 'EMP001');
      expect(deserialized.pendingEntryIds, ['gq_1', 'gq_2']);
    });
  });
}
