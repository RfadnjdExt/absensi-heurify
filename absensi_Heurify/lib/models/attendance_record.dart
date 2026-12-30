import 'package:freezed_annotation/freezed_annotation.dart';

part 'attendance_record.freezed.dart';
part 'attendance_record.g.dart';

@freezed
abstract class AttendanceRecord with _$AttendanceRecord {
  const factory AttendanceRecord({
    required final String id,
    required final String userId,
    required final String type,
    required final DateTime timestamp,
    required final double latitude,
    required final double longitude,
    required final String status,
    @Default(false) final bool isEphemeral,
    final String? contextShiftTag,
    final String? deviceTrustToken,
  }) = _AttendanceRecord;

  factory AttendanceRecord.fromJson(final Map<String, dynamic> json) =>
      _$AttendanceRecordFromJson(json);
}
