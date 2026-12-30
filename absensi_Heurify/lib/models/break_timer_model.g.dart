// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'break_timer_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BreakTimerSession _$BreakTimerSessionFromJson(Map<String, dynamic> json) =>
    _BreakTimerSession(
      id: json['id'] as String,
      employeeId: json['employeeId'] as String,
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: json['endTime'] == null
          ? null
          : DateTime.parse(json['endTime'] as String),
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      elapsedMinutes: (json['elapsedMinutes'] as num).toInt(),
      isActive: json['isActive'] as bool,
      breakType: json['breakType'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$BreakTimerSessionToJson(_BreakTimerSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeId': instance.employeeId,
      'startTime': instance.startTime.toIso8601String(),
      'endTime': instance.endTime?.toIso8601String(),
      'durationMinutes': instance.durationMinutes,
      'elapsedMinutes': instance.elapsedMinutes,
      'isActive': instance.isActive,
      'breakType': instance.breakType,
      'status': instance.status,
    };

_StartBreakRequest _$StartBreakRequestFromJson(Map<String, dynamic> json) =>
    _StartBreakRequest(
      employeeId: json['employeeId'] as String,
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      breakType: json['breakType'] as String,
    );

Map<String, dynamic> _$StartBreakRequestToJson(_StartBreakRequest instance) =>
    <String, dynamic>{
      'employeeId': instance.employeeId,
      'durationMinutes': instance.durationMinutes,
      'breakType': instance.breakType,
    };

_EndBreakRequest _$EndBreakRequestFromJson(Map<String, dynamic> json) =>
    _EndBreakRequest(sessionId: json['sessionId'] as String);

Map<String, dynamic> _$EndBreakRequestToJson(_EndBreakRequest instance) =>
    <String, dynamic>{'sessionId': instance.sessionId};

_BreakSummary _$BreakSummaryFromJson(Map<String, dynamic> json) =>
    _BreakSummary(
      employeeId: json['employeeId'] as String,
      date: DateTime.parse(json['date'] as String),
      totalBreakMinutes: (json['totalBreakMinutes'] as num).toInt(),
      totalSessions: (json['totalSessions'] as num).toInt(),
      onTimeBreaks: (json['onTimeBreaks'] as num).toInt(),
      lateBreaks: (json['lateBreaks'] as num).toInt(),
      skippedBreaks: (json['skippedBreaks'] as num).toInt(),
    );

Map<String, dynamic> _$BreakSummaryToJson(_BreakSummary instance) =>
    <String, dynamic>{
      'employeeId': instance.employeeId,
      'date': instance.date.toIso8601String(),
      'totalBreakMinutes': instance.totalBreakMinutes,
      'totalSessions': instance.totalSessions,
      'onTimeBreaks': instance.onTimeBreaks,
      'lateBreaks': instance.lateBreaks,
      'skippedBreaks': instance.skippedBreaks,
    };
