import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_model.freezed.dart';
part 'attendance_model.g.dart';

@freezed
abstract class MomentValidationRequest with _$MomentValidationRequest {
  const factory MomentValidationRequest({
    required final double latitude,
    required final double longitude,
    required final String attendanceType,
    required final int timestampMs,
  }) = _MomentValidationRequest;

  factory MomentValidationRequest.fromJson(final Map<String, dynamic> json) =>
      _$MomentValidationRequestFromJson(json);
}

@freezed
abstract class MomentValidationResponse with _$MomentValidationResponse {
  const factory MomentValidationResponse({
    required final String status,
    required final String attendanceId,
    required final DateTime validatedAt,
    required final String? momentTrustToken,
    required final bool isWithinGeofence,
    required final double distanceToZoneMeters,
  }) = _MomentValidationResponse;

  factory MomentValidationResponse.fromJson(final Map<String, dynamic> json) =>
      _$MomentValidationResponseFromJson(json);
}

@freezed
abstract class AttendanceRecord with _$AttendanceRecord {
  const factory AttendanceRecord({
    required final String id,
    required final String employeeId,
    required final DateTime clockInTime,
    required final DateTime? clockOutTime,
    required final DateTime? midDayPivotTime,
    required final String status,
    required final String location,
    required final double latitude,
    required final double longitude,
    required final String momentTrustToken,
    required final bool isWithinGeofence,
    required final double distanceToZoneMeters,
    required final DateTime createdAt,
    required final DateTime updatedAt,
  }) = _AttendanceRecord;

  factory AttendanceRecord.fromJson(final Map<String, dynamic> json) =>
      _$AttendanceRecordFromJson(json);
}

@freezed
abstract class AttendanceSummary with _$AttendanceSummary {
  const factory AttendanceSummary({
    required final String statusText,
    required final ColorStatus statusColor,
    required final DateTime? lastClockIn,
    required final DateTime? lastMidDayPivot,
    required final int totalWorkingHours,
    required final int overtimeMinutes,
  }) = _AttendanceSummary;

  factory AttendanceSummary.fromJson(final Map<String, dynamic> json) =>
      _$AttendanceSummaryFromJson(json);
}

@freezed
abstract class ColorStatus with _$ColorStatus {
  const factory ColorStatus({
    required final String hex,
  }) = _ColorStatus;

  factory ColorStatus.fromJson(final Map<String, dynamic> json) =>
      _$ColorStatusFromJson(json);
}

@freezed
abstract class QuietEscalationRequest with _$QuietEscalationRequest {
  const factory QuietEscalationRequest({
    required final String employeeId,
    required final String reason,
    required final String escalationLevel,
    required final DateTime occurredAt,
  }) = _QuietEscalationRequest;

  factory QuietEscalationRequest.fromJson(final Map<String, dynamic> json) =>
      _$QuietEscalationRequestFromJson(json);
}
