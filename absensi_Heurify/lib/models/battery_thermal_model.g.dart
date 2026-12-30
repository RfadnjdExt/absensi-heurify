// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'battery_thermal_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BatteryThermalStatus _$BatteryThermalStatusFromJson(
  Map<String, dynamic> json,
) => _BatteryThermalStatus(
  id: json['id'] as String,
  employeeId: json['employeeId'] as String,
  batteryLevelPercent: (json['batteryLevelPercent'] as num).toInt(),
  isCharging: json['isCharging'] as bool,
  temperatureCelsius: (json['temperatureCelsius'] as num).toDouble(),
  thermalState: json['thermalState'] as String,
  isPowerSaveMode: json['isPowerSaveMode'] as bool,
  checkedAt: DateTime.parse(json['checkedAt'] as String),
  recommendations: (json['recommendations'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
);

Map<String, dynamic> _$BatteryThermalStatusToJson(
  _BatteryThermalStatus instance,
) => <String, dynamic>{
  'id': instance.id,
  'employeeId': instance.employeeId,
  'batteryLevelPercent': instance.batteryLevelPercent,
  'isCharging': instance.isCharging,
  'temperatureCelsius': instance.temperatureCelsius,
  'thermalState': instance.thermalState,
  'isPowerSaveMode': instance.isPowerSaveMode,
  'checkedAt': instance.checkedAt.toIso8601String(),
  'recommendations': instance.recommendations,
};

_BatteryThermalRequest _$BatteryThermalRequestFromJson(
  Map<String, dynamic> json,
) => _BatteryThermalRequest(employeeId: json['employeeId'] as String);

Map<String, dynamic> _$BatteryThermalRequestToJson(
  _BatteryThermalRequest instance,
) => <String, dynamic>{'employeeId': instance.employeeId};

_BatteryThermalHistory _$BatteryThermalHistoryFromJson(
  Map<String, dynamic> json,
) => _BatteryThermalHistory(
  employeeId: json['employeeId'] as String,
  periodStart: DateTime.parse(json['periodStart'] as String),
  periodEnd: DateTime.parse(json['periodEnd'] as String),
  averageBatteryLevel: (json['averageBatteryLevel'] as num).toInt(),
  criticalTemperatureEvents: (json['criticalTemperatureEvents'] as num).toInt(),
  powerSaveActivations: (json['powerSaveActivations'] as num).toInt(),
);

Map<String, dynamic> _$BatteryThermalHistoryToJson(
  _BatteryThermalHistory instance,
) => <String, dynamic>{
  'employeeId': instance.employeeId,
  'periodStart': instance.periodStart.toIso8601String(),
  'periodEnd': instance.periodEnd.toIso8601String(),
  'averageBatteryLevel': instance.averageBatteryLevel,
  'criticalTemperatureEvents': instance.criticalTemperatureEvents,
  'powerSaveActivations': instance.powerSaveActivations,
};
