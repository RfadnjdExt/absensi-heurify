// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShiftSwapRequest _$ShiftSwapRequestFromJson(Map<String, dynamic> json) =>
    _ShiftSwapRequest(
      id: json['id'] as String,
      fromEmployeeId: json['fromEmployeeId'] as String,
      toEmployeeId: json['toEmployeeId'] as String,
      shiftDate: json['shiftDate'] as String,
      fromShift: json['fromShift'] as String,
      toShift: json['toShift'] as String,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      respondedAt: json['respondedAt'] == null
          ? null
          : DateTime.parse(json['respondedAt'] as String),
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$ShiftSwapRequestToJson(_ShiftSwapRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fromEmployeeId': instance.fromEmployeeId,
      'toEmployeeId': instance.toEmployeeId,
      'shiftDate': instance.shiftDate,
      'fromShift': instance.fromShift,
      'toShift': instance.toShift,
      'status': instance.status,
      'createdAt': instance.createdAt.toIso8601String(),
      'respondedAt': instance.respondedAt?.toIso8601String(),
      'reason': instance.reason,
    };

_CreateShiftSwapRequest _$CreateShiftSwapRequestFromJson(
  Map<String, dynamic> json,
) => _CreateShiftSwapRequest(
  toEmployeeId: json['toEmployeeId'] as String,
  shiftDate: json['shiftDate'] as String,
  fromShift: json['fromShift'] as String,
  toShift: json['toShift'] as String,
  reason: json['reason'] as String,
);

Map<String, dynamic> _$CreateShiftSwapRequestToJson(
  _CreateShiftSwapRequest instance,
) => <String, dynamic>{
  'toEmployeeId': instance.toEmployeeId,
  'shiftDate': instance.shiftDate,
  'fromShift': instance.fromShift,
  'toShift': instance.toShift,
  'reason': instance.reason,
};

_BalanceSimulation _$BalanceSimulationFromJson(Map<String, dynamic> json) =>
    _BalanceSimulation(
      employeeId: json['employeeId'] as String,
      overtimeBalanceMinutes: (json['overtimeBalanceMinutes'] as num).toInt(),
      timeOffBalanceMinutes: (json['timeOffBalanceMinutes'] as num).toInt(),
      projectedOvertimeMinutes: (json['projectedOvertimeMinutes'] as num)
          .toInt(),
      projectedTimeOffMinutes: (json['projectedTimeOffMinutes'] as num).toInt(),
      canTakeAdditionalShift: json['canTakeAdditionalShift'] as bool,
    );

Map<String, dynamic> _$BalanceSimulationToJson(_BalanceSimulation instance) =>
    <String, dynamic>{
      'employeeId': instance.employeeId,
      'overtimeBalanceMinutes': instance.overtimeBalanceMinutes,
      'timeOffBalanceMinutes': instance.timeOffBalanceMinutes,
      'projectedOvertimeMinutes': instance.projectedOvertimeMinutes,
      'projectedTimeOffMinutes': instance.projectedTimeOffMinutes,
      'canTakeAdditionalShift': instance.canTakeAdditionalShift,
    };

_CognitiveLoadWarning _$CognitiveLoadWarningFromJson(
  Map<String, dynamic> json,
) => _CognitiveLoadWarning(
  id: json['id'] as String,
  employeeId: json['employeeId'] as String,
  detectedAt: DateTime.parse(json['detectedAt'] as String),
  level: json['level'] as String,
  meetingDensityScore: (json['meetingDensityScore'] as num).toInt(),
  cognitiveLoadScore: (json['cognitiveLoadScore'] as num).toInt(),
  recommendations: (json['recommendations'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$CognitiveLoadWarningToJson(
  _CognitiveLoadWarning instance,
) => <String, dynamic>{
  'id': instance.id,
  'employeeId': instance.employeeId,
  'detectedAt': instance.detectedAt.toIso8601String(),
  'level': instance.level,
  'meetingDensityScore': instance.meetingDensityScore,
  'cognitiveLoadScore': instance.cognitiveLoadScore,
  'recommendations': instance.recommendations,
};
