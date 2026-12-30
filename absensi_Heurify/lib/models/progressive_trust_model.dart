import 'package:freezed_annotation/freezed_annotation.dart';

part 'progressive_trust_model.freezed.dart';
part 'progressive_trust_model.g.dart';

@freezed
abstract class ProgressiveTrust with _$ProgressiveTrust {
  const factory ProgressiveTrust({
    required final String id,
    required final String employeeId,
    required final int trustScore,
    required final String trustLevel,
    required final int graceQueueEntries,
    required final int syncedEntries,
    required final int pendingEntries,
    required final DateTime lastSyncAt,
    required final List<String> trustFactors,
    required final List<String> improvementSuggestions,
  }) = _ProgressiveTrust;

  factory ProgressiveTrust.fromJson(final Map<String, dynamic> json) =>
      _$ProgressiveTrustFromJson(json);
}

@freezed
abstract class GraceQueueEntry with _$GraceQueueEntry {
  const factory GraceQueueEntry({
    required final String id,
    required final String employeeId,
    required final String eventType,
    required final DateTime eventTime,
    required final String localData,
    required final String? serverData,
    required final String syncStatus,
    required final DateTime createdAt,
    required final DateTime? syncedAt,
    required final String? conflictReason,
  }) = _GraceQueueEntry;

  factory GraceQueueEntry.fromJson(final Map<String, dynamic> json) =>
      _$GraceQueueEntryFromJson(json);
}

@freezed
abstract class SyncGraceQueueRequest with _$SyncGraceQueueRequest {
  const factory SyncGraceQueueRequest({
    required final String employeeId,
    required final DateTime lastSyncAt,
    required final List<String> pendingEntryIds,
  }) = _SyncGraceQueueRequest;

  factory SyncGraceQueueRequest.fromJson(final Map<String, dynamic> json) =>
      _$SyncGraceQueueRequestFromJson(json);
}
