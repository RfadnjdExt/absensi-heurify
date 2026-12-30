// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progressive_trust_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProgressiveTrust _$ProgressiveTrustFromJson(Map<String, dynamic> json) =>
    _ProgressiveTrust(
      id: json['id'] as String,
      employeeId: json['employeeId'] as String,
      trustScore: (json['trustScore'] as num).toInt(),
      trustLevel: json['trustLevel'] as String,
      graceQueueEntries: (json['graceQueueEntries'] as num).toInt(),
      syncedEntries: (json['syncedEntries'] as num).toInt(),
      pendingEntries: (json['pendingEntries'] as num).toInt(),
      lastSyncAt: DateTime.parse(json['lastSyncAt'] as String),
      trustFactors: (json['trustFactors'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      improvementSuggestions: (json['improvementSuggestions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ProgressiveTrustToJson(_ProgressiveTrust instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeId': instance.employeeId,
      'trustScore': instance.trustScore,
      'trustLevel': instance.trustLevel,
      'graceQueueEntries': instance.graceQueueEntries,
      'syncedEntries': instance.syncedEntries,
      'pendingEntries': instance.pendingEntries,
      'lastSyncAt': instance.lastSyncAt.toIso8601String(),
      'trustFactors': instance.trustFactors,
      'improvementSuggestions': instance.improvementSuggestions,
    };

_GraceQueueEntry _$GraceQueueEntryFromJson(Map<String, dynamic> json) =>
    _GraceQueueEntry(
      id: json['id'] as String,
      employeeId: json['employeeId'] as String,
      eventType: json['eventType'] as String,
      eventTime: DateTime.parse(json['eventTime'] as String),
      localData: json['localData'] as String,
      serverData: json['serverData'] as String?,
      syncStatus: json['syncStatus'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      syncedAt: json['syncedAt'] == null
          ? null
          : DateTime.parse(json['syncedAt'] as String),
      conflictReason: json['conflictReason'] as String?,
    );

Map<String, dynamic> _$GraceQueueEntryToJson(_GraceQueueEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeId': instance.employeeId,
      'eventType': instance.eventType,
      'eventTime': instance.eventTime.toIso8601String(),
      'localData': instance.localData,
      'serverData': instance.serverData,
      'syncStatus': instance.syncStatus,
      'createdAt': instance.createdAt.toIso8601String(),
      'syncedAt': instance.syncedAt?.toIso8601String(),
      'conflictReason': instance.conflictReason,
    };

_SyncGraceQueueRequest _$SyncGraceQueueRequestFromJson(
  Map<String, dynamic> json,
) => _SyncGraceQueueRequest(
  employeeId: json['employeeId'] as String,
  lastSyncAt: DateTime.parse(json['lastSyncAt'] as String),
  pendingEntryIds: (json['pendingEntryIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$SyncGraceQueueRequestToJson(
  _SyncGraceQueueRequest instance,
) => <String, dynamic>{
  'employeeId': instance.employeeId,
  'lastSyncAt': instance.lastSyncAt.toIso8601String(),
  'pendingEntryIds': instance.pendingEntryIds,
};
