import 'package:freezed_annotation/freezed_annotation.dart';

part 'delay_signal_model.freezed.dart';
part 'delay_signal_model.g.dart';

@freezed
abstract class DelaySignal with _$DelaySignal {
  const factory DelaySignal({
    required final String id,
    required final String employeeId,
    required final DateTime occurredAt,
    required final String reason,
    required final String escalationLevel,
    required final int estimatedDelayMinutes,
    required final bool isNotified,
    required final bool isAcknowledged,
    required final String? acknowledgedBy,
    required final DateTime? acknowledgedAt,
  }) = _DelaySignal;

  factory DelaySignal.fromJson(final Map<String, dynamic> json) =>
      _$DelaySignalFromJson(json);
}

@freezed
abstract class SendDelaySignalRequest with _$SendDelaySignalRequest {
  const factory SendDelaySignalRequest({
    required final String employeeId,
    required final String reason,
    required final String escalationLevel,
    required final int estimatedDelayMinutes,
  }) = _SendDelaySignalRequest;

  factory SendDelaySignalRequest.fromJson(final Map<String, dynamic> json) =>
      _$SendDelaySignalRequestFromJson(json);
}

@freezed
abstract class DelaySignalHistory with _$DelaySignalHistory {
  const factory DelaySignalHistory({
    required final String employeeId,
    required final DateTime periodStart,
    required final DateTime periodEnd,
    required final int totalSignals,
    required final int lightSignals,
    required final int mediumSignals,
    required final int heavySignals,
    required final int acknowledgedSignals,
  }) = _DelaySignalHistory;

  factory DelaySignalHistory.fromJson(final Map<String, dynamic> json) =>
      _$DelaySignalHistoryFromJson(json);
}
