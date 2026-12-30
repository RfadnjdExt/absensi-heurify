// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'micro_win_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MicroWin _$MicroWinFromJson(Map<String, dynamic> json) => _MicroWin(
  id: json['id'] as String,
  employeeId: json['employeeId'] as String,
  date: DateTime.parse(json['date'] as String),
  title: json['title'] as String,
  description: json['description'] as String,
  category: json['category'] as String,
  moodScore: (json['moodScore'] as num).toInt(),
  isCelebrated: json['isCelebrated'] as bool,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$MicroWinToJson(_MicroWin instance) => <String, dynamic>{
  'id': instance.id,
  'employeeId': instance.employeeId,
  'date': instance.date.toIso8601String(),
  'title': instance.title,
  'description': instance.description,
  'category': instance.category,
  'moodScore': instance.moodScore,
  'isCelebrated': instance.isCelebrated,
  'createdAt': instance.createdAt.toIso8601String(),
};

_CreateMicroWinRequest _$CreateMicroWinRequestFromJson(
  Map<String, dynamic> json,
) => _CreateMicroWinRequest(
  employeeId: json['employeeId'] as String,
  date: DateTime.parse(json['date'] as String),
  title: json['title'] as String,
  description: json['description'] as String,
  category: json['category'] as String,
  moodScore: (json['moodScore'] as num).toInt(),
);

Map<String, dynamic> _$CreateMicroWinRequestToJson(
  _CreateMicroWinRequest instance,
) => <String, dynamic>{
  'employeeId': instance.employeeId,
  'date': instance.date.toIso8601String(),
  'title': instance.title,
  'description': instance.description,
  'category': instance.category,
  'moodScore': instance.moodScore,
};

_MicroWinSummary _$MicroWinSummaryFromJson(Map<String, dynamic> json) =>
    _MicroWinSummary(
      employeeId: json['employeeId'] as String,
      periodStart: DateTime.parse(json['periodStart'] as String),
      periodEnd: DateTime.parse(json['periodEnd'] as String),
      totalWins: (json['totalWins'] as num).toInt(),
      averageMoodScore: (json['averageMoodScore'] as num).toInt(),
      topCategories: (json['topCategories'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      insights: (json['insights'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$MicroWinSummaryToJson(_MicroWinSummary instance) =>
    <String, dynamic>{
      'employeeId': instance.employeeId,
      'periodStart': instance.periodStart.toIso8601String(),
      'periodEnd': instance.periodEnd.toIso8601String(),
      'totalWins': instance.totalWins,
      'averageMoodScore': instance.averageMoodScore,
      'topCategories': instance.topCategories,
      'insights': instance.insights,
    };
