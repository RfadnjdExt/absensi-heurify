import 'package:freezed_annotation/freezed_annotation.dart';

part 'overlap_window.freezed.dart';
part 'overlap_window.g.dart';

@freezed
abstract class OverlapWindow with _$OverlapWindow {
  const factory OverlapWindow({
    required final String id,
    required final List<String> memberIds,
    required final DateTime startTime,
    required final DateTime endTime,
    required final double overlapScore,
  }) = _OverlapWindow;

  factory OverlapWindow.fromJson(final Map<String, dynamic> json) =>
      _$OverlapWindowFromJson(json);
}
