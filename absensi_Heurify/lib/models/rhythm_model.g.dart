// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rhythm_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RhythmStory _$RhythmStoryFromJson(Map<String, dynamic> json) => _RhythmStory(
  id: json['id'] as String,
  employeeId: json['employeeId'] as String,
  cycleStartDate: DateTime.parse(json['cycleStartDate'] as String),
  cycleEndDate: DateTime.parse(json['cycleEndDate'] as String),
  totalWorkDays: (json['totalWorkDays'] as num).toInt(),
  totalWorkHours: (json['totalWorkHours'] as num).toInt(),
  totalOvertimeHours: (json['totalOvertimeHours'] as num).toInt(),
  totalBreakMinutes: (json['totalBreakMinutes'] as num).toInt(),
  totalFocusMinutes: (json['totalFocusMinutes'] as num).toInt(),
  rhythmConsistencyScore: (json['rhythmConsistencyScore'] as num).toDouble(),
  recoveryScore: (json['recoveryScore'] as num).toDouble(),
  dailyEntries: (json['dailyEntries'] as List<dynamic>)
      .map((e) => DailyRhythmEntry.fromJson(e as Map<String, dynamic>))
      .toList(),
  insights: (json['insights'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  recommendations: (json['recommendations'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$RhythmStoryToJson(_RhythmStory instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeId': instance.employeeId,
      'cycleStartDate': instance.cycleStartDate.toIso8601String(),
      'cycleEndDate': instance.cycleEndDate.toIso8601String(),
      'totalWorkDays': instance.totalWorkDays,
      'totalWorkHours': instance.totalWorkHours,
      'totalOvertimeHours': instance.totalOvertimeHours,
      'totalBreakMinutes': instance.totalBreakMinutes,
      'totalFocusMinutes': instance.totalFocusMinutes,
      'rhythmConsistencyScore': instance.rhythmConsistencyScore,
      'recoveryScore': instance.recoveryScore,
      'dailyEntries': instance.dailyEntries,
      'insights': instance.insights,
      'recommendations': instance.recommendations,
    };

_DailyRhythmEntry _$DailyRhythmEntryFromJson(Map<String, dynamic> json) =>
    _DailyRhythmEntry(
      date: DateTime.parse(json['date'] as String),
      dayName: json['dayName'] as String,
      workMinutes: (json['workMinutes'] as num).toInt(),
      breakMinutes: (json['breakMinutes'] as num).toInt(),
      focusMinutes: (json['focusMinutes'] as num).toInt(),
      mood: json['mood'] as String,
      isOnTime: json['isOnTime'] as bool,
      isWithinGeofence: json['isWithinGeofence'] as bool,
    );

Map<String, dynamic> _$DailyRhythmEntryToJson(_DailyRhythmEntry instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'dayName': instance.dayName,
      'workMinutes': instance.workMinutes,
      'breakMinutes': instance.breakMinutes,
      'focusMinutes': instance.focusMinutes,
      'mood': instance.mood,
      'isOnTime': instance.isOnTime,
      'isWithinGeofence': instance.isWithinGeofence,
    };

_OffDutyBoundary _$OffDutyBoundaryFromJson(Map<String, dynamic> json) =>
    _OffDutyBoundary(
      id: json['id'] as String,
      employeeId: json['employeeId'] as String,
      offClockStart: DateTime.parse(json['offClockStart'] as String),
      offClockEnd: json['offClockEnd'] == null
          ? null
          : DateTime.parse(json['offClockEnd'] as String),
      isBoundaryActive: json['isBoundaryActive'] as bool,
      boundaryType: json['boundaryType'] as String,
      protectedMinutes: (json['protectedMinutes'] as num).toInt(),
      violationEvents: (json['violationEvents'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$OffDutyBoundaryToJson(_OffDutyBoundary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeId': instance.employeeId,
      'offClockStart': instance.offClockStart.toIso8601String(),
      'offClockEnd': instance.offClockEnd?.toIso8601String(),
      'isBoundaryActive': instance.isBoundaryActive,
      'boundaryType': instance.boundaryType,
      'protectedMinutes': instance.protectedMinutes,
      'violationEvents': instance.violationEvents,
    };

_ReconcileEntry _$ReconcileEntryFromJson(Map<String, dynamic> json) =>
    _ReconcileEntry(
      id: json['id'] as String,
      employeeId: json['employeeId'] as String,
      eventTime: DateTime.parse(json['eventTime'] as String),
      eventType: json['eventType'] as String,
      status: json['status'] as String,
      localData: json['localData'] as String?,
      serverData: json['serverData'] as String?,
      syncedAt: json['syncedAt'] == null
          ? null
          : DateTime.parse(json['syncedAt'] as String),
      conflictReason: json['conflictReason'] as String?,
    );

Map<String, dynamic> _$ReconcileEntryToJson(_ReconcileEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeId': instance.employeeId,
      'eventTime': instance.eventTime.toIso8601String(),
      'eventType': instance.eventType,
      'status': instance.status,
      'localData': instance.localData,
      'serverData': instance.serverData,
      'syncedAt': instance.syncedAt?.toIso8601String(),
      'conflictReason': instance.conflictReason,
    };

_BackgroundSyncRequest _$BackgroundSyncRequestFromJson(
  Map<String, dynamic> json,
) => _BackgroundSyncRequest(
  employeeId: json['employeeId'] as String,
  lastSyncAt: DateTime.parse(json['lastSyncAt'] as String),
  pendingEventIds: (json['pendingEventIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$BackgroundSyncRequestToJson(
  _BackgroundSyncRequest instance,
) => <String, dynamic>{
  'employeeId': instance.employeeId,
  'lastSyncAt': instance.lastSyncAt.toIso8601String(),
  'pendingEventIds': instance.pendingEventIds,
};
