// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_hub_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OverlapWindow _$OverlapWindowFromJson(Map<String, dynamic> json) =>
    _OverlapWindow(
      id: json['id'] as String,
      teamId: json['teamId'] as String,
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      memberIds: (json['memberIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      overlapScore: (json['overlapScore'] as num).toDouble(),
    );

Map<String, dynamic> _$OverlapWindowToJson(_OverlapWindow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'teamId': instance.teamId,
      'startTime': instance.startTime.toIso8601String(),
      'endTime': instance.endTime.toIso8601String(),
      'durationMinutes': instance.durationMinutes,
      'memberIds': instance.memberIds,
      'overlapScore': instance.overlapScore,
    };

_RhythmDrift _$RhythmDriftFromJson(Map<String, dynamic> json) => _RhythmDrift(
  id: json['id'] as String,
  employeeId: json['employeeId'] as String,
  detectedAt: DateTime.parse(json['detectedAt'] as String),
  driftType: json['driftType'] as String,
  severity: (json['severity'] as num).toDouble(),
  description: json['description'] as String,
  suggestedActions: (json['suggestedActions'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$RhythmDriftToJson(_RhythmDrift instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeId': instance.employeeId,
      'detectedAt': instance.detectedAt.toIso8601String(),
      'driftType': instance.driftType,
      'severity': instance.severity,
      'description': instance.description,
      'suggestedActions': instance.suggestedActions,
    };

_QuietCheckIn _$QuietCheckInFromJson(Map<String, dynamic> json) =>
    _QuietCheckIn(
      id: json['id'] as String,
      fromEmployeeId: json['fromEmployeeId'] as String,
      toEmployeeId: json['toEmployeeId'] as String,
      sentAt: DateTime.parse(json['sentAt'] as String),
      mood: json['mood'] as String,
      message: json['message'] as String?,
      isRead: json['isRead'] as bool,
    );

Map<String, dynamic> _$QuietCheckInToJson(_QuietCheckIn instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fromEmployeeId': instance.fromEmployeeId,
      'toEmployeeId': instance.toEmployeeId,
      'sentAt': instance.sentAt.toIso8601String(),
      'mood': instance.mood,
      'message': instance.message,
      'isRead': instance.isRead,
    };

_SendQuietCheckInRequest _$SendQuietCheckInRequestFromJson(
  Map<String, dynamic> json,
) => _SendQuietCheckInRequest(
  toEmployeeId: json['toEmployeeId'] as String,
  mood: json['mood'] as String,
  message: json['message'] as String?,
);

Map<String, dynamic> _$SendQuietCheckInRequestToJson(
  _SendQuietCheckInRequest instance,
) => <String, dynamic>{
  'toEmployeeId': instance.toEmployeeId,
  'mood': instance.mood,
  'message': instance.message,
};

_TeamMember _$TeamMemberFromJson(Map<String, dynamic> json) => _TeamMember(
  id: json['id'] as String,
  employeeId: json['employeeId'] as String,
  fullName: json['fullName'] as String,
  role: json['role'] as String,
  status: json['status'] as String,
  lastSeen: DateTime.parse(json['lastSeen'] as String),
  avatarUrl: json['avatarUrl'] as String?,
  isInOverlapWindow: json['isInOverlapWindow'] as bool,
);

Map<String, dynamic> _$TeamMemberToJson(_TeamMember instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeId': instance.employeeId,
      'fullName': instance.fullName,
      'role': instance.role,
      'status': instance.status,
      'lastSeen': instance.lastSeen.toIso8601String(),
      'avatarUrl': instance.avatarUrl,
      'isInOverlapWindow': instance.isInOverlapWindow,
    };
