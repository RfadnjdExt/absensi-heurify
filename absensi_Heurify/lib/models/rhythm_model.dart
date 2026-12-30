import 'package:freezed_annotation/freezed_annotation.dart';

part 'rhythm_model.freezed.dart';
part 'rhythm_model.g.dart';

@freezed
abstract class RhythmStory with _$RhythmStory {
  const factory RhythmStory({
    required final String id,
    required final String employeeId,
    required final DateTime cycleStartDate,
    required final DateTime cycleEndDate,
    required final int totalWorkDays,
    required final int totalWorkHours,
    required final int totalOvertimeHours,
    required final int totalBreakMinutes,
    required final int totalFocusMinutes,
    required final double rhythmConsistencyScore,
    required final double recoveryScore,
    required final List<DailyRhythmEntry> dailyEntries,
    required final List<String> insights,
    required final List<String> recommendations,
  }) = _RhythmStory;

  factory RhythmStory.fromJson(final Map<String, dynamic> json) =>
      _$RhythmStoryFromJson(json);
}

@freezed
abstract class DailyRhythmEntry with _$DailyRhythmEntry {
  const factory DailyRhythmEntry({
    required final DateTime date,
    required final String dayName,
    required final int workMinutes,
    required final int breakMinutes,
    required final int focusMinutes,
    required final String mood,
    required final bool isOnTime,
    required final bool isWithinGeofence,
  }) = _DailyRhythmEntry;

  factory DailyRhythmEntry.fromJson(final Map<String, dynamic> json) =>
      _$DailyRhythmEntryFromJson(json);
}

@freezed
abstract class OffDutyBoundary with _$OffDutyBoundary {
  const factory OffDutyBoundary({
    required final String id,
    required final String employeeId,
    required final DateTime offClockStart,
    required final DateTime? offClockEnd,
    required final bool isBoundaryActive,
    required final String boundaryType,
    required final int protectedMinutes,
    required final List<String> violationEvents,
  }) = _OffDutyBoundary;

  factory OffDutyBoundary.fromJson(final Map<String, dynamic> json) =>
      _$OffDutyBoundaryFromJson(json);
}

@freezed
abstract class ReconcileEntry with _$ReconcileEntry {
  const factory ReconcileEntry({
    required final String id,
    required final String employeeId,
    required final DateTime eventTime,
    required final String eventType,
    required final String status,
    required final String? localData,
    required final String? serverData,
    required final DateTime? syncedAt,
    required final String? conflictReason,
  }) = _ReconcileEntry;

  factory ReconcileEntry.fromJson(final Map<String, dynamic> json) =>
      _$ReconcileEntryFromJson(json);
}

@freezed
abstract class BackgroundSyncRequest with _$BackgroundSyncRequest {
  const factory BackgroundSyncRequest({
    required final String employeeId,
    required final DateTime lastSyncAt,
    required final List<String> pendingEventIds,
  }) = _BackgroundSyncRequest;

  factory BackgroundSyncRequest.fromJson(final Map<String, dynamic> json) =>
      _$BackgroundSyncRequestFromJson(json);
}
