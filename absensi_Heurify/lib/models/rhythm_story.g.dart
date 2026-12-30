// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rhythm_story.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RhythmStory _$RhythmStoryFromJson(Map<String, dynamic> json) => _RhythmStory(
  id: json['id'] as String,
  date: DateTime.parse(json['date'] as String),
  totalWorkHours: (json['totalWorkHours'] as num).toInt(),
  breakMinutes: (json['breakMinutes'] as num).toInt(),
  focusSessions: (json['focusSessions'] as num).toInt(),
  quietCheckIns: (json['quietCheckIns'] as num).toInt(),
  rhythmLevel: json['rhythmLevel'] as String,
  streakProtected: json['streakProtected'] as bool? ?? false,
);

Map<String, dynamic> _$RhythmStoryToJson(_RhythmStory instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date.toIso8601String(),
      'totalWorkHours': instance.totalWorkHours,
      'breakMinutes': instance.breakMinutes,
      'focusSessions': instance.focusSessions,
      'quietCheckIns': instance.quietCheckIns,
      'rhythmLevel': instance.rhythmLevel,
      'streakProtected': instance.streakProtected,
    };
