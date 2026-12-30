import 'package:freezed_annotation/freezed_annotation.dart';

part 'battery_thermal_model.freezed.dart';
part 'battery_thermal_model.g.dart';

@freezed
abstract class BatteryThermalStatus with _$BatteryThermalStatus {
  const factory BatteryThermalStatus({
    required final String id,
    required final String employeeId,
    required final int batteryLevelPercent,
    required final bool isCharging,
    required final double temperatureCelsius,
    required final String thermalState,
    required final bool isPowerSaveMode,
    required final DateTime checkedAt,
    required final List<String> recommendations,
  }) = _BatteryThermalStatus;

  factory BatteryThermalStatus.fromJson(final Map<String, dynamic> json) =>
      _$BatteryThermalStatusFromJson(json);
}

@freezed
abstract class BatteryThermalRequest with _$BatteryThermalRequest {
  const factory BatteryThermalRequest({
    required final String employeeId,
  }) = _BatteryThermalRequest;

  factory BatteryThermalRequest.fromJson(final Map<String, dynamic> json) =>
      _$BatteryThermalRequestFromJson(json);
}

@freezed
abstract class BatteryThermalHistory with _$BatteryThermalHistory {
  const factory BatteryThermalHistory({
    required final String employeeId,
    required final DateTime periodStart,
    required final DateTime periodEnd,
    required final int averageBatteryLevel,
    required final int criticalTemperatureEvents,
    required final int powerSaveActivations,
  }) = _BatteryThermalHistory;

  factory BatteryThermalHistory.fromJson(final Map<String, dynamic> json) =>
      _$BatteryThermalHistoryFromJson(json);
}
