// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'overlap_window.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OverlapWindow _$OverlapWindowFromJson(Map<String, dynamic> json) =>
    _OverlapWindow(
      id: json['id'] as String,
      memberIds: (json['memberIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      overlapScore: (json['overlapScore'] as num).toDouble(),
    );

Map<String, dynamic> _$OverlapWindowToJson(_OverlapWindow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'memberIds': instance.memberIds,
      'startTime': instance.startTime.toIso8601String(),
      'endTime': instance.endTime.toIso8601String(),
      'overlapScore': instance.overlapScore,
    };
