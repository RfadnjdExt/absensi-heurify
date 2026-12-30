import 'package:freezed_annotation/freezed_annotation.dart';

part 'dead_zone_model.freezed.dart';
part 'dead_zone_model.g.dart';

@freezed
abstract class DeadZoneProfile with _$DeadZoneProfile {
  const factory DeadZoneProfile({
    required final String id,
    required final String employeeId,
    required final double latitude,
    required final double longitude,
    required final String zoneName,
    required final String signalStatus,
    required final int signalStrengthPercent,
    required final bool isDeadZone,
    required final DateTime lastChecked,
    required final List<String> recommendedActions,
  }) = _DeadZoneProfile;

  factory DeadZoneProfile.fromJson(final Map<String, dynamic> json) =>
      _$DeadZoneProfileFromJson(json);
}

@freezed
abstract class CheckSignalRequest with _$CheckSignalRequest {
  const factory CheckSignalRequest({
    required final double latitude,
    required final double longitude,
  }) = _CheckSignalRequest;

  factory CheckSignalRequest.fromJson(final Map<String, dynamic> json) =>
      _$CheckSignalRequestFromJson(json);
}

@freezed
abstract class SignalHistory with _$SignalHistory {
  const factory SignalHistory({
    required final String employeeId,
    required final DateTime checkedAt,
    required final double latitude,
    required final double longitude,
    required final String signalStatus,
    required final int signalStrengthPercent,
  }) = _SignalHistory;

  factory SignalHistory.fromJson(final Map<String, dynamic> json) =>
      _$SignalHistoryFromJson(json);
}
