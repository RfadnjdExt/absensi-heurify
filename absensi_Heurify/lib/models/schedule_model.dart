import 'package:freezed_annotation/freezed_annotation.dart';

part 'schedule_model.freezed.dart';
part 'schedule_model.g.dart';

@freezed
abstract class ShiftSwapRequest with _$ShiftSwapRequest {
  const factory ShiftSwapRequest({
    required final String id,
    required final String fromEmployeeId,
    required final String toEmployeeId,
    required final String shiftDate,
    required final String fromShift,
    required final String toShift,
    required final String status,
    required final DateTime createdAt,
    required final DateTime? respondedAt,
    required final String? reason,
  }) = _ShiftSwapRequest;

  factory ShiftSwapRequest.fromJson(final Map<String, dynamic> json) =>
      _$ShiftSwapRequestFromJson(json);
}

@freezed
abstract class CreateShiftSwapRequest with _$CreateShiftSwapRequest {
  const factory CreateShiftSwapRequest({
    required final String toEmployeeId,
    required final String shiftDate,
    required final String fromShift,
    required final String toShift,
    required final String reason,
  }) = _CreateShiftSwapRequest;

  factory CreateShiftSwapRequest.fromJson(final Map<String, dynamic> json) =>
      _$CreateShiftSwapRequestFromJson(json);
}

@freezed
abstract class BalanceSimulation with _$BalanceSimulation {
  const factory BalanceSimulation({
    required final String employeeId,
    required final int overtimeBalanceMinutes,
    required final int timeOffBalanceMinutes,
    required final int projectedOvertimeMinutes,
    required final int projectedTimeOffMinutes,
    required final bool canTakeAdditionalShift,
  }) = _BalanceSimulation;

  factory BalanceSimulation.fromJson(final Map<String, dynamic> json) =>
      _$BalanceSimulationFromJson(json);
}

@freezed
abstract class CognitiveLoadWarning with _$CognitiveLoadWarning {
  const factory CognitiveLoadWarning({
    required final String id,
    required final String employeeId,
    required final DateTime detectedAt,
    required final String level,
    required final int meetingDensityScore,
    required final int cognitiveLoadScore,
    required final List<String> recommendations,
  }) = _CognitiveLoadWarning;

  factory CognitiveLoadWarning.fromJson(final Map<String, dynamic> json) =>
      _$CognitiveLoadWarningFromJson(json);
}
