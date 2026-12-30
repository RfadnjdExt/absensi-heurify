// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dead_zone_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeadZoneProfile _$DeadZoneProfileFromJson(Map<String, dynamic> json) =>
    _DeadZoneProfile(
      id: json['id'] as String,
      employeeId: json['employeeId'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      zoneName: json['zoneName'] as String,
      signalStatus: json['signalStatus'] as String,
      signalStrengthPercent: (json['signalStrengthPercent'] as num).toInt(),
      isDeadZone: json['isDeadZone'] as bool,
      lastChecked: DateTime.parse(json['lastChecked'] as String),
      recommendedActions: (json['recommendedActions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$DeadZoneProfileToJson(_DeadZoneProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeId': instance.employeeId,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'zoneName': instance.zoneName,
      'signalStatus': instance.signalStatus,
      'signalStrengthPercent': instance.signalStrengthPercent,
      'isDeadZone': instance.isDeadZone,
      'lastChecked': instance.lastChecked.toIso8601String(),
      'recommendedActions': instance.recommendedActions,
    };

_CheckSignalRequest _$CheckSignalRequestFromJson(Map<String, dynamic> json) =>
    _CheckSignalRequest(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );

Map<String, dynamic> _$CheckSignalRequestToJson(_CheckSignalRequest instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };

_SignalHistory _$SignalHistoryFromJson(Map<String, dynamic> json) =>
    _SignalHistory(
      employeeId: json['employeeId'] as String,
      checkedAt: DateTime.parse(json['checkedAt'] as String),
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      signalStatus: json['signalStatus'] as String,
      signalStrengthPercent: (json['signalStrengthPercent'] as num).toInt(),
    );

Map<String, dynamic> _$SignalHistoryToJson(_SignalHistory instance) =>
    <String, dynamic>{
      'employeeId': instance.employeeId,
      'checkedAt': instance.checkedAt.toIso8601String(),
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'signalStatus': instance.signalStatus,
      'signalStrengthPercent': instance.signalStrengthPercent,
    };
