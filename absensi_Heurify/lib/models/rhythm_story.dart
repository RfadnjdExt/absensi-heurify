import 'package:freezed_annotation/freezed_annotation.dart';

part 'rhythm_story.freezed.dart';
part 'rhythm_story.g.dart';

@freezed
abstract class RhythmStory with _$RhythmStory {
  const factory RhythmStory({
    required final String id,
    required final DateTime date,
    required final int totalWorkHours,
    required final int breakMinutes,
    required final int focusSessions,
    required final int quietCheckIns,
    required final String rhythmLevel,
    @Default(false) final bool streakProtected,
  }) = _RhythmStory;

  factory RhythmStory.fromJson(final Map<String, dynamic> json) =>
      _$RhythmStoryFromJson(json);
}
