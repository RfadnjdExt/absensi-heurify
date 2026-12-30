import 'package:freezed_annotation/freezed_annotation.dart';

part 'break_timer_model.freezed.dart';
part 'break_timer_model.g.dart';

@freezed
abstract class BreakTimerSession with _$BreakTimerSession {
  const factory BreakTimerSession({
    required final String id,
    required final String employeeId,
    required final DateTime startTime,
    required final DateTime? endTime,
    required final int durationMinutes,
    required final int elapsedMinutes,
    required final bool isActive,
    required final String breakType,
    required final String status,
  }) = _BreakTimerSession;

  factory BreakTimerSession.fromJson(final Map<String, dynamic> json) =>
      _$BreakTimerSessionFromJson(json);
}

@freezed
abstract class StartBreakRequest with _$StartBreakRequest {
  const factory StartBreakRequest({
    required final String employeeId,
    required final int durationMinutes,
    required final String breakType,
  }) = _StartBreakRequest;

  factory StartBreakRequest.fromJson(final Map<String, dynamic> json) =>
      _$StartBreakRequestFromJson(json);
}

@freezed
abstract class EndBreakRequest with _$EndBreakRequest {
  const factory EndBreakRequest({
    required final String sessionId,
  }) = _EndBreakRequest;

  factory EndBreakRequest.fromJson(final Map<String, dynamic> json) =>
      _$EndBreakRequestFromJson(json);
}

@freezed
abstract class BreakSummary with _$BreakSummary {
  const factory BreakSummary({
    required final String employeeId,
    required final DateTime date,
    required final int totalBreakMinutes,
    required final int totalSessions,
    required final int onTimeBreaks,
    required final int lateBreaks,
    required final int skippedBreaks,
  }) = _BreakSummary;

  factory BreakSummary.fromJson(final Map<String, dynamic> json) =>
      _$BreakSummaryFromJson(json);
}
