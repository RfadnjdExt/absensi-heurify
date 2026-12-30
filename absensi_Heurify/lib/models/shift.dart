import 'package:freezed_annotation/freezed_annotation.dart';

part 'shift.freezed.dart';
part 'shift.g.dart';

@freezed
abstract class Shift with _$Shift {
  const factory Shift({
    required final String id,
    required final String name,
    required final DateTime startTime,
    required final DateTime endTime,
    required final String zoneType,
    required final List<String> requiredSkills,
    @Default(false) final bool isRhythmStable,
  }) = _Shift;

  factory Shift.fromJson(final Map<String, dynamic> json) => _$ShiftFromJson(json);
}
