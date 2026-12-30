import 'package:freezed_annotation/freezed_annotation.dart';

part 'team_hub_model.freezed.dart';
part 'team_hub_model.g.dart';

@freezed
abstract class OverlapWindow with _$OverlapWindow {
  const factory OverlapWindow({
    required final String id,
    required final String teamId,
    required final DateTime startTime,
    required final DateTime endTime,
    required final int durationMinutes,
    required final List<String> memberIds,
    required final double overlapScore,
  }) = _OverlapWindow;

  factory OverlapWindow.fromJson(final Map<String, dynamic> json) =>
      _$OverlapWindowFromJson(json);
}

@freezed
abstract class RhythmDrift with _$RhythmDrift {
  const factory RhythmDrift({
    required final String id,
    required final String employeeId,
    required final DateTime detectedAt,
    required final String driftType,
    required final double severity,
    required final String description,
    required final List<String> suggestedActions,
  }) = _RhythmDrift;

  factory RhythmDrift.fromJson(final Map<String, dynamic> json) =>
      _$RhythmDriftFromJson(json);
}

@freezed
abstract class QuietCheckIn with _$QuietCheckIn {
  const factory QuietCheckIn({
    required final String id,
    required final String fromEmployeeId,
    required final String toEmployeeId,
    required final DateTime sentAt,
    required final String mood,
    required final String? message,
    required final bool isRead,
  }) = _QuietCheckIn;

  factory QuietCheckIn.fromJson(final Map<String, dynamic> json) =>
      _$QuietCheckInFromJson(json);
}

@freezed
abstract class SendQuietCheckInRequest with _$SendQuietCheckInRequest {
  const factory SendQuietCheckInRequest({
    required final String toEmployeeId,
    required final String mood,
    required final String? message,
  }) = _SendQuietCheckInRequest;

  factory SendQuietCheckInRequest.fromJson(final Map<String, dynamic> json) =>
      _$SendQuietCheckInRequestFromJson(json);
}

@freezed
abstract class TeamMember with _$TeamMember {
  const factory TeamMember({
    required final String id,
    required final String employeeId,
    required final String fullName,
    required final String role,
    required final String status,
    required final DateTime lastSeen,
    required final String? avatarUrl,
    required final bool isInOverlapWindow,
  }) = _TeamMember;

  factory TeamMember.fromJson(final Map<String, dynamic> json) =>
      _$TeamMemberFromJson(json);
}
