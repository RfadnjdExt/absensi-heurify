// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MomentValidationRequest _$MomentValidationRequestFromJson(
  Map<String, dynamic> json,
) => _MomentValidationRequest(
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  attendanceType: json['attendanceType'] as String,
  timestampMs: (json['timestampMs'] as num).toInt(),
);

Map<String, dynamic> _$MomentValidationRequestToJson(
  _MomentValidationRequest instance,
) => <String, dynamic>{
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'attendanceType': instance.attendanceType,
  'timestampMs': instance.timestampMs,
};

_MomentValidationResponse _$MomentValidationResponseFromJson(
  Map<String, dynamic> json,
) => _MomentValidationResponse(
  status: json['status'] as String,
  attendanceId: json['attendanceId'] as String,
  validatedAt: DateTime.parse(json['validatedAt'] as String),
  momentTrustToken: json['momentTrustToken'] as String?,
  isWithinGeofence: json['isWithinGeofence'] as bool,
  distanceToZoneMeters: (json['distanceToZoneMeters'] as num).toDouble(),
);

Map<String, dynamic> _$MomentValidationResponseToJson(
  _MomentValidationResponse instance,
) => <String, dynamic>{
  'status': instance.status,
  'attendanceId': instance.attendanceId,
  'validatedAt': instance.validatedAt.toIso8601String(),
  'momentTrustToken': instance.momentTrustToken,
  'isWithinGeofence': instance.isWithinGeofence,
  'distanceToZoneMeters': instance.distanceToZoneMeters,
};

_AttendanceRecord _$AttendanceRecordFromJson(Map<String, dynamic> json) =>
    _AttendanceRecord(
      id: json['id'] as String,
      employeeId: json['employeeId'] as String,
      clockInTime: DateTime.parse(json['clockInTime'] as String),
      clockOutTime: json['clockOutTime'] == null
          ? null
          : DateTime.parse(json['clockOutTime'] as String),
      midDayPivotTime: json['midDayPivotTime'] == null
          ? null
          : DateTime.parse(json['midDayPivotTime'] as String),
      status: json['status'] as String,
      location: json['location'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      momentTrustToken: json['momentTrustToken'] as String,
      isWithinGeofence: json['isWithinGeofence'] as bool,
      distanceToZoneMeters: (json['distanceToZoneMeters'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$AttendanceRecordToJson(_AttendanceRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employeeId': instance.employeeId,
      'clockInTime': instance.clockInTime.toIso8601String(),
      'clockOutTime': instance.clockOutTime?.toIso8601String(),
      'midDayPivotTime': instance.midDayPivotTime?.toIso8601String(),
      'status': instance.status,
      'location': instance.location,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'momentTrustToken': instance.momentTrustToken,
      'isWithinGeofence': instance.isWithinGeofence,
      'distanceToZoneMeters': instance.distanceToZoneMeters,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

_AttendanceSummary _$AttendanceSummaryFromJson(Map<String, dynamic> json) =>
    _AttendanceSummary(
      statusText: json['statusText'] as String,
      statusColor: ColorStatus.fromJson(
        json['statusColor'] as Map<String, dynamic>,
      ),
      lastClockIn: json['lastClockIn'] == null
          ? null
          : DateTime.parse(json['lastClockIn'] as String),
      lastMidDayPivot: json['lastMidDayPivot'] == null
          ? null
          : DateTime.parse(json['lastMidDayPivot'] as String),
      totalWorkingHours: (json['totalWorkingHours'] as num).toInt(),
      overtimeMinutes: (json['overtimeMinutes'] as num).toInt(),
    );

Map<String, dynamic> _$AttendanceSummaryToJson(_AttendanceSummary instance) =>
    <String, dynamic>{
      'statusText': instance.statusText,
      'statusColor': instance.statusColor,
      'lastClockIn': instance.lastClockIn?.toIso8601String(),
      'lastMidDayPivot': instance.lastMidDayPivot?.toIso8601String(),
      'totalWorkingHours': instance.totalWorkingHours,
      'overtimeMinutes': instance.overtimeMinutes,
    };

_ColorStatus _$ColorStatusFromJson(Map<String, dynamic> json) =>
    _ColorStatus(hex: json['hex'] as String);

Map<String, dynamic> _$ColorStatusToJson(_ColorStatus instance) =>
    <String, dynamic>{'hex': instance.hex};

_QuietEscalationRequest _$QuietEscalationRequestFromJson(
  Map<String, dynamic> json,
) => _QuietEscalationRequest(
  employeeId: json['employeeId'] as String,
  reason: json['reason'] as String,
  escalationLevel: json['escalationLevel'] as String,
  occurredAt: DateTime.parse(json['occurredAt'] as String),
);

Map<String, dynamic> _$QuietEscalationRequestToJson(
  _QuietEscalationRequest instance,
) => <String, dynamic>{
  'employeeId': instance.employeeId,
  'reason': instance.reason,
  'escalationLevel': instance.escalationLevel,
  'occurredAt': instance.occurredAt.toIso8601String(),
};
