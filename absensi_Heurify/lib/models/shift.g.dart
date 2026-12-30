// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shift.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Shift _$ShiftFromJson(Map<String, dynamic> json) => _Shift(
  id: json['id'] as String,
  name: json['name'] as String,
  startTime: DateTime.parse(json['startTime'] as String),
  endTime: DateTime.parse(json['endTime'] as String),
  zoneType: json['zoneType'] as String,
  requiredSkills: (json['requiredSkills'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  isRhythmStable: json['isRhythmStable'] as bool? ?? false,
);

Map<String, dynamic> _$ShiftToJson(_Shift instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'startTime': instance.startTime.toIso8601String(),
  'endTime': instance.endTime.toIso8601String(),
  'zoneType': instance.zoneType,
  'requiredSkills': instance.requiredSkills,
  'isRhythmStable': instance.isRhythmStable,
};
