// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delay_signal_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DelaySignal _$DelaySignalFromJson(Map<String, dynamic> json) => _DelaySignal(
  id: json['id'] as String,
  employeeId: json['employeeId'] as String,
  occurredAt: DateTime.parse(json['occurredAt'] as String),
  reason: json['reason'] as String,
  escalationLevel: json['escalationLevel'] as String,
  estimatedDelayMinutes: (json['estimatedDelayMinutes'] as num).toInt(),
  isNotified: json['isNotified'] as bool,
  isAcknowledged: json['isAcknowledged'] as bool,
  acknowledgedBy: json['acknowledgedBy'] as String?,
  acknowledgedAt: json['acknowledgedAt'] == null
      ? null
      : DateTime.parse(json['acknowledgedAt'] as String),
);

Map<String, dynamic> _$DelaySignalToJson(_DelaySignal instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeId': instance.employeeId,
      'occurredAt': instance.occurredAt.toIso8601String(),
      'reason': instance.reason,
      'escalationLevel': instance.escalationLevel,
      'estimatedDelayMinutes': instance.estimatedDelayMinutes,
      'isNotified': instance.isNotified,
      'isAcknowledged': instance.isAcknowledged,
      'acknowledgedBy': instance.acknowledgedBy,
      'acknowledgedAt': instance.acknowledgedAt?.toIso8601String(),
    };

_SendDelaySignalRequest _$SendDelaySignalRequestFromJson(
  Map<String, dynamic> json,
) => _SendDelaySignalRequest(
  employeeId: json['employeeId'] as String,
  reason: json['reason'] as String,
  escalationLevel: json['escalationLevel'] as String,
  estimatedDelayMinutes: (json['estimatedDelayMinutes'] as num).toInt(),
);

Map<String, dynamic> _$SendDelaySignalRequestToJson(
  _SendDelaySignalRequest instance,
) => <String, dynamic>{
  'employeeId': instance.employeeId,
  'reason': instance.reason,
  'escalationLevel': instance.escalationLevel,
  'estimatedDelayMinutes': instance.estimatedDelayMinutes,
};

_DelaySignalHistory _$DelaySignalHistoryFromJson(Map<String, dynamic> json) =>
    _DelaySignalHistory(
      employeeId: json['employeeId'] as String,
      periodStart: DateTime.parse(json['periodStart'] as String),
      periodEnd: DateTime.parse(json['periodEnd'] as String),
      totalSignals: (json['totalSignals'] as num).toInt(),
      lightSignals: (json['lightSignals'] as num).toInt(),
      mediumSignals: (json['mediumSignals'] as num).toInt(),
      heavySignals: (json['heavySignals'] as num).toInt(),
      acknowledgedSignals: (json['acknowledgedSignals'] as num).toInt(),
    );

Map<String, dynamic> _$DelaySignalHistoryToJson(_DelaySignalHistory instance) =>
    <String, dynamic>{
      'employeeId': instance.employeeId,
      'periodStart': instance.periodStart.toIso8601String(),
      'periodEnd': instance.periodEnd.toIso8601String(),
      'totalSignals': instance.totalSignals,
      'lightSignals': instance.lightSignals,
      'mediumSignals': instance.mediumSignals,
      'heavySignals': instance.heavySignals,
      'acknowledgedSignals': instance.acknowledgedSignals,
    };
