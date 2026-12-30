// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MomentValidationRequest {

 double get latitude; double get longitude; String get attendanceType; int get timestampMs;
/// Create a copy of MomentValidationRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MomentValidationRequestCopyWith<MomentValidationRequest> get copyWith => _$MomentValidationRequestCopyWithImpl<MomentValidationRequest>(this as MomentValidationRequest, _$identity);

  /// Serializes this MomentValidationRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MomentValidationRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MomentValidationRequest&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.attendanceType, _this.attendanceType) || other.attendanceType == _this.attendanceType)&&(identical(other.timestampMs, _this.timestampMs) || other.timestampMs == _this.timestampMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MomentValidationRequest;
  return Object.hash(runtimeType,_this.latitude,_this.longitude,_this.attendanceType,_this.timestampMs);
}

@override
String toString() {
  final _this = this as MomentValidationRequest;
  return 'MomentValidationRequest(latitude: ${_this.latitude}, longitude: ${_this.longitude}, attendanceType: ${_this.attendanceType}, timestampMs: ${_this.timestampMs})';
}


}

/// @nodoc
abstract mixin class $MomentValidationRequestCopyWith<$Res>  {
  factory $MomentValidationRequestCopyWith(MomentValidationRequest value, $Res Function(MomentValidationRequest) _then) = _$MomentValidationRequestCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude, String attendanceType, int timestampMs
});




}
/// @nodoc
class _$MomentValidationRequestCopyWithImpl<$Res>
    implements $MomentValidationRequestCopyWith<$Res> {
  _$MomentValidationRequestCopyWithImpl(this._self, this._then);

  final MomentValidationRequest _self;
  final $Res Function(MomentValidationRequest) _then;

/// Create a copy of MomentValidationRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = null,Object? longitude = null,Object? attendanceType = null,Object? timestampMs = null,}) {
  return _then(MomentValidationRequest(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,attendanceType: null == attendanceType ? _self.attendanceType : attendanceType // ignore: cast_nullable_to_non_nullable
as String,timestampMs: null == timestampMs ? _self.timestampMs : timestampMs // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MomentValidationRequest].
extension MomentValidationRequestPatterns on MomentValidationRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MomentValidationRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MomentValidationRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MomentValidationRequest value)  $default,){
final _that = this;
switch (_that) {
case _MomentValidationRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MomentValidationRequest value)?  $default,){
final _that = this;
switch (_that) {
case _MomentValidationRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double latitude,  double longitude,  String attendanceType,  int timestampMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MomentValidationRequest() when $default != null:
return $default(_that.latitude,_that.longitude,_that.attendanceType,_that.timestampMs);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double latitude,  double longitude,  String attendanceType,  int timestampMs)  $default,) {final _that = this;
switch (_that) {
case _MomentValidationRequest():
return $default(_that.latitude,_that.longitude,_that.attendanceType,_that.timestampMs);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double latitude,  double longitude,  String attendanceType,  int timestampMs)?  $default,) {final _that = this;
switch (_that) {
case _MomentValidationRequest() when $default != null:
return $default(_that.latitude,_that.longitude,_that.attendanceType,_that.timestampMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MomentValidationRequest implements MomentValidationRequest {
  const _MomentValidationRequest({required this.latitude, required this.longitude, required this.attendanceType, required this.timestampMs});
  factory _MomentValidationRequest.fromJson(Map<String, dynamic> json) => _$MomentValidationRequestFromJson(json);

@override final  double latitude;
@override final  double longitude;
@override final  String attendanceType;
@override final  int timestampMs;

/// Create a copy of MomentValidationRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MomentValidationRequestCopyWith<_MomentValidationRequest> get copyWith => __$MomentValidationRequestCopyWithImpl<_MomentValidationRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MomentValidationRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MomentValidationRequest&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.attendanceType, attendanceType) || other.attendanceType == attendanceType)&&(identical(other.timestampMs, timestampMs) || other.timestampMs == timestampMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,latitude,longitude,attendanceType,timestampMs);
}

@override
String toString() {
    return 'MomentValidationRequest(latitude: $latitude, longitude: $longitude, attendanceType: $attendanceType, timestampMs: $timestampMs)';
}


}

/// @nodoc
abstract mixin class _$MomentValidationRequestCopyWith<$Res> implements $MomentValidationRequestCopyWith<$Res> {
  factory _$MomentValidationRequestCopyWith(_MomentValidationRequest value, $Res Function(_MomentValidationRequest) _then) = __$MomentValidationRequestCopyWithImpl;
@override @useResult
$Res call({
 double latitude, double longitude, String attendanceType, int timestampMs
});




}
/// @nodoc
class __$MomentValidationRequestCopyWithImpl<$Res>
    implements _$MomentValidationRequestCopyWith<$Res> {
  __$MomentValidationRequestCopyWithImpl(this._self, this._then);

  final _MomentValidationRequest _self;
  final $Res Function(_MomentValidationRequest) _then;

/// Create a copy of MomentValidationRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,Object? attendanceType = null,Object? timestampMs = null,}) {
  return _then(_MomentValidationRequest(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,attendanceType: null == attendanceType ? _self.attendanceType : attendanceType // ignore: cast_nullable_to_non_nullable
as String,timestampMs: null == timestampMs ? _self.timestampMs : timestampMs // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MomentValidationResponse {

 String get status; String get attendanceId; DateTime get validatedAt; String? get momentTrustToken; bool get isWithinGeofence; double get distanceToZoneMeters;
/// Create a copy of MomentValidationResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MomentValidationResponseCopyWith<MomentValidationResponse> get copyWith => _$MomentValidationResponseCopyWithImpl<MomentValidationResponse>(this as MomentValidationResponse, _$identity);

  /// Serializes this MomentValidationResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MomentValidationResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MomentValidationResponse&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.attendanceId, _this.attendanceId) || other.attendanceId == _this.attendanceId)&&(identical(other.validatedAt, _this.validatedAt) || other.validatedAt == _this.validatedAt)&&(identical(other.momentTrustToken, _this.momentTrustToken) || other.momentTrustToken == _this.momentTrustToken)&&(identical(other.isWithinGeofence, _this.isWithinGeofence) || other.isWithinGeofence == _this.isWithinGeofence)&&(identical(other.distanceToZoneMeters, _this.distanceToZoneMeters) || other.distanceToZoneMeters == _this.distanceToZoneMeters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MomentValidationResponse;
  return Object.hash(runtimeType,_this.status,_this.attendanceId,_this.validatedAt,_this.momentTrustToken,_this.isWithinGeofence,_this.distanceToZoneMeters);
}

@override
String toString() {
  final _this = this as MomentValidationResponse;
  return 'MomentValidationResponse(status: ${_this.status}, attendanceId: ${_this.attendanceId}, validatedAt: ${_this.validatedAt}, momentTrustToken: ${_this.momentTrustToken}, isWithinGeofence: ${_this.isWithinGeofence}, distanceToZoneMeters: ${_this.distanceToZoneMeters})';
}


}

/// @nodoc
abstract mixin class $MomentValidationResponseCopyWith<$Res>  {
  factory $MomentValidationResponseCopyWith(MomentValidationResponse value, $Res Function(MomentValidationResponse) _then) = _$MomentValidationResponseCopyWithImpl;
@useResult
$Res call({
 String status, String attendanceId, DateTime validatedAt, String? momentTrustToken, bool isWithinGeofence, double distanceToZoneMeters
});




}
/// @nodoc
class _$MomentValidationResponseCopyWithImpl<$Res>
    implements $MomentValidationResponseCopyWith<$Res> {
  _$MomentValidationResponseCopyWithImpl(this._self, this._then);

  final MomentValidationResponse _self;
  final $Res Function(MomentValidationResponse) _then;

/// Create a copy of MomentValidationResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? attendanceId = null,Object? validatedAt = null,Object? momentTrustToken = freezed,Object? isWithinGeofence = null,Object? distanceToZoneMeters = null,}) {
  return _then(MomentValidationResponse(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,attendanceId: null == attendanceId ? _self.attendanceId : attendanceId // ignore: cast_nullable_to_non_nullable
as String,validatedAt: null == validatedAt ? _self.validatedAt : validatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,momentTrustToken: freezed == momentTrustToken ? _self.momentTrustToken : momentTrustToken // ignore: cast_nullable_to_non_nullable
as String?,isWithinGeofence: null == isWithinGeofence ? _self.isWithinGeofence : isWithinGeofence // ignore: cast_nullable_to_non_nullable
as bool,distanceToZoneMeters: null == distanceToZoneMeters ? _self.distanceToZoneMeters : distanceToZoneMeters // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [MomentValidationResponse].
extension MomentValidationResponsePatterns on MomentValidationResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MomentValidationResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MomentValidationResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MomentValidationResponse value)  $default,){
final _that = this;
switch (_that) {
case _MomentValidationResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MomentValidationResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MomentValidationResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  String attendanceId,  DateTime validatedAt,  String? momentTrustToken,  bool isWithinGeofence,  double distanceToZoneMeters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MomentValidationResponse() when $default != null:
return $default(_that.status,_that.attendanceId,_that.validatedAt,_that.momentTrustToken,_that.isWithinGeofence,_that.distanceToZoneMeters);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  String attendanceId,  DateTime validatedAt,  String? momentTrustToken,  bool isWithinGeofence,  double distanceToZoneMeters)  $default,) {final _that = this;
switch (_that) {
case _MomentValidationResponse():
return $default(_that.status,_that.attendanceId,_that.validatedAt,_that.momentTrustToken,_that.isWithinGeofence,_that.distanceToZoneMeters);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  String attendanceId,  DateTime validatedAt,  String? momentTrustToken,  bool isWithinGeofence,  double distanceToZoneMeters)?  $default,) {final _that = this;
switch (_that) {
case _MomentValidationResponse() when $default != null:
return $default(_that.status,_that.attendanceId,_that.validatedAt,_that.momentTrustToken,_that.isWithinGeofence,_that.distanceToZoneMeters);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MomentValidationResponse implements MomentValidationResponse {
  const _MomentValidationResponse({required this.status, required this.attendanceId, required this.validatedAt, required this.momentTrustToken, required this.isWithinGeofence, required this.distanceToZoneMeters});
  factory _MomentValidationResponse.fromJson(Map<String, dynamic> json) => _$MomentValidationResponseFromJson(json);

@override final  String status;
@override final  String attendanceId;
@override final  DateTime validatedAt;
@override final  String? momentTrustToken;
@override final  bool isWithinGeofence;
@override final  double distanceToZoneMeters;

/// Create a copy of MomentValidationResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MomentValidationResponseCopyWith<_MomentValidationResponse> get copyWith => __$MomentValidationResponseCopyWithImpl<_MomentValidationResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MomentValidationResponseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MomentValidationResponse&&(identical(other.status, status) || other.status == status)&&(identical(other.attendanceId, attendanceId) || other.attendanceId == attendanceId)&&(identical(other.validatedAt, validatedAt) || other.validatedAt == validatedAt)&&(identical(other.momentTrustToken, momentTrustToken) || other.momentTrustToken == momentTrustToken)&&(identical(other.isWithinGeofence, isWithinGeofence) || other.isWithinGeofence == isWithinGeofence)&&(identical(other.distanceToZoneMeters, distanceToZoneMeters) || other.distanceToZoneMeters == distanceToZoneMeters));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,attendanceId,validatedAt,momentTrustToken,isWithinGeofence,distanceToZoneMeters);
}

@override
String toString() {
    return 'MomentValidationResponse(status: $status, attendanceId: $attendanceId, validatedAt: $validatedAt, momentTrustToken: $momentTrustToken, isWithinGeofence: $isWithinGeofence, distanceToZoneMeters: $distanceToZoneMeters)';
}


}

/// @nodoc
abstract mixin class _$MomentValidationResponseCopyWith<$Res> implements $MomentValidationResponseCopyWith<$Res> {
  factory _$MomentValidationResponseCopyWith(_MomentValidationResponse value, $Res Function(_MomentValidationResponse) _then) = __$MomentValidationResponseCopyWithImpl;
@override @useResult
$Res call({
 String status, String attendanceId, DateTime validatedAt, String? momentTrustToken, bool isWithinGeofence, double distanceToZoneMeters
});




}
/// @nodoc
class __$MomentValidationResponseCopyWithImpl<$Res>
    implements _$MomentValidationResponseCopyWith<$Res> {
  __$MomentValidationResponseCopyWithImpl(this._self, this._then);

  final _MomentValidationResponse _self;
  final $Res Function(_MomentValidationResponse) _then;

/// Create a copy of MomentValidationResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? attendanceId = null,Object? validatedAt = null,Object? momentTrustToken = freezed,Object? isWithinGeofence = null,Object? distanceToZoneMeters = null,}) {
  return _then(_MomentValidationResponse(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,attendanceId: null == attendanceId ? _self.attendanceId : attendanceId // ignore: cast_nullable_to_non_nullable
as String,validatedAt: null == validatedAt ? _self.validatedAt : validatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,momentTrustToken: freezed == momentTrustToken ? _self.momentTrustToken : momentTrustToken // ignore: cast_nullable_to_non_nullable
as String?,isWithinGeofence: null == isWithinGeofence ? _self.isWithinGeofence : isWithinGeofence // ignore: cast_nullable_to_non_nullable
as bool,distanceToZoneMeters: null == distanceToZoneMeters ? _self.distanceToZoneMeters : distanceToZoneMeters // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$AttendanceRecord {

 String get id; String get employeeId; DateTime get clockInTime; DateTime? get clockOutTime; DateTime? get midDayPivotTime; String get status; String get location; double get latitude; double get longitude; String get momentTrustToken; bool get isWithinGeofence; double get distanceToZoneMeters; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of AttendanceRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceRecordCopyWith<AttendanceRecord> get copyWith => _$AttendanceRecordCopyWithImpl<AttendanceRecord>(this as AttendanceRecord, _$identity);

  /// Serializes this AttendanceRecord to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AttendanceRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceRecord&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.clockInTime, _this.clockInTime) || other.clockInTime == _this.clockInTime)&&(identical(other.clockOutTime, _this.clockOutTime) || other.clockOutTime == _this.clockOutTime)&&(identical(other.midDayPivotTime, _this.midDayPivotTime) || other.midDayPivotTime == _this.midDayPivotTime)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.momentTrustToken, _this.momentTrustToken) || other.momentTrustToken == _this.momentTrustToken)&&(identical(other.isWithinGeofence, _this.isWithinGeofence) || other.isWithinGeofence == _this.isWithinGeofence)&&(identical(other.distanceToZoneMeters, _this.distanceToZoneMeters) || other.distanceToZoneMeters == _this.distanceToZoneMeters)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AttendanceRecord;
  return Object.hash(runtimeType,_this.id,_this.employeeId,_this.clockInTime,_this.clockOutTime,_this.midDayPivotTime,_this.status,_this.location,_this.latitude,_this.longitude,_this.momentTrustToken,_this.isWithinGeofence,_this.distanceToZoneMeters,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as AttendanceRecord;
  return 'AttendanceRecord(id: ${_this.id}, employeeId: ${_this.employeeId}, clockInTime: ${_this.clockInTime}, clockOutTime: ${_this.clockOutTime}, midDayPivotTime: ${_this.midDayPivotTime}, status: ${_this.status}, location: ${_this.location}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, momentTrustToken: ${_this.momentTrustToken}, isWithinGeofence: ${_this.isWithinGeofence}, distanceToZoneMeters: ${_this.distanceToZoneMeters}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $AttendanceRecordCopyWith<$Res>  {
  factory $AttendanceRecordCopyWith(AttendanceRecord value, $Res Function(AttendanceRecord) _then) = _$AttendanceRecordCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, DateTime clockInTime, DateTime? clockOutTime, DateTime? midDayPivotTime, String status, String location, double latitude, double longitude, String momentTrustToken, bool isWithinGeofence, double distanceToZoneMeters, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$AttendanceRecordCopyWithImpl<$Res>
    implements $AttendanceRecordCopyWith<$Res> {
  _$AttendanceRecordCopyWithImpl(this._self, this._then);

  final AttendanceRecord _self;
  final $Res Function(AttendanceRecord) _then;

/// Create a copy of AttendanceRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? clockInTime = null,Object? clockOutTime = freezed,Object? midDayPivotTime = freezed,Object? status = null,Object? location = null,Object? latitude = null,Object? longitude = null,Object? momentTrustToken = null,Object? isWithinGeofence = null,Object? distanceToZoneMeters = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(AttendanceRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,clockInTime: null == clockInTime ? _self.clockInTime : clockInTime // ignore: cast_nullable_to_non_nullable
as DateTime,clockOutTime: freezed == clockOutTime ? _self.clockOutTime : clockOutTime // ignore: cast_nullable_to_non_nullable
as DateTime?,midDayPivotTime: freezed == midDayPivotTime ? _self.midDayPivotTime : midDayPivotTime // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,momentTrustToken: null == momentTrustToken ? _self.momentTrustToken : momentTrustToken // ignore: cast_nullable_to_non_nullable
as String,isWithinGeofence: null == isWithinGeofence ? _self.isWithinGeofence : isWithinGeofence // ignore: cast_nullable_to_non_nullable
as bool,distanceToZoneMeters: null == distanceToZoneMeters ? _self.distanceToZoneMeters : distanceToZoneMeters // ignore: cast_nullable_to_non_nullable
as double,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendanceRecord].
extension AttendanceRecordPatterns on AttendanceRecord {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceRecord() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceRecord value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceRecord():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceRecord value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceRecord() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime clockInTime,  DateTime? clockOutTime,  DateTime? midDayPivotTime,  String status,  String location,  double latitude,  double longitude,  String momentTrustToken,  bool isWithinGeofence,  double distanceToZoneMeters,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceRecord() when $default != null:
return $default(_that.id,_that.employeeId,_that.clockInTime,_that.clockOutTime,_that.midDayPivotTime,_that.status,_that.location,_that.latitude,_that.longitude,_that.momentTrustToken,_that.isWithinGeofence,_that.distanceToZoneMeters,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime clockInTime,  DateTime? clockOutTime,  DateTime? midDayPivotTime,  String status,  String location,  double latitude,  double longitude,  String momentTrustToken,  bool isWithinGeofence,  double distanceToZoneMeters,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _AttendanceRecord():
return $default(_that.id,_that.employeeId,_that.clockInTime,_that.clockOutTime,_that.midDayPivotTime,_that.status,_that.location,_that.latitude,_that.longitude,_that.momentTrustToken,_that.isWithinGeofence,_that.distanceToZoneMeters,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  DateTime clockInTime,  DateTime? clockOutTime,  DateTime? midDayPivotTime,  String status,  String location,  double latitude,  double longitude,  String momentTrustToken,  bool isWithinGeofence,  double distanceToZoneMeters,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceRecord() when $default != null:
return $default(_that.id,_that.employeeId,_that.clockInTime,_that.clockOutTime,_that.midDayPivotTime,_that.status,_that.location,_that.latitude,_that.longitude,_that.momentTrustToken,_that.isWithinGeofence,_that.distanceToZoneMeters,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttendanceRecord implements AttendanceRecord {
  const _AttendanceRecord({required this.id, required this.employeeId, required this.clockInTime, required this.clockOutTime, required this.midDayPivotTime, required this.status, required this.location, required this.latitude, required this.longitude, required this.momentTrustToken, required this.isWithinGeofence, required this.distanceToZoneMeters, required this.createdAt, required this.updatedAt});
  factory _AttendanceRecord.fromJson(Map<String, dynamic> json) => _$AttendanceRecordFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  DateTime clockInTime;
@override final  DateTime? clockOutTime;
@override final  DateTime? midDayPivotTime;
@override final  String status;
@override final  String location;
@override final  double latitude;
@override final  double longitude;
@override final  String momentTrustToken;
@override final  bool isWithinGeofence;
@override final  double distanceToZoneMeters;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of AttendanceRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceRecordCopyWith<_AttendanceRecord> get copyWith => __$AttendanceRecordCopyWithImpl<_AttendanceRecord>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendanceRecordToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.clockInTime, clockInTime) || other.clockInTime == clockInTime)&&(identical(other.clockOutTime, clockOutTime) || other.clockOutTime == clockOutTime)&&(identical(other.midDayPivotTime, midDayPivotTime) || other.midDayPivotTime == midDayPivotTime)&&(identical(other.status, status) || other.status == status)&&(identical(other.location, location) || other.location == location)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.momentTrustToken, momentTrustToken) || other.momentTrustToken == momentTrustToken)&&(identical(other.isWithinGeofence, isWithinGeofence) || other.isWithinGeofence == isWithinGeofence)&&(identical(other.distanceToZoneMeters, distanceToZoneMeters) || other.distanceToZoneMeters == distanceToZoneMeters)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,employeeId,clockInTime,clockOutTime,midDayPivotTime,status,location,latitude,longitude,momentTrustToken,isWithinGeofence,distanceToZoneMeters,createdAt,updatedAt);
}

@override
String toString() {
    return 'AttendanceRecord(id: $id, employeeId: $employeeId, clockInTime: $clockInTime, clockOutTime: $clockOutTime, midDayPivotTime: $midDayPivotTime, status: $status, location: $location, latitude: $latitude, longitude: $longitude, momentTrustToken: $momentTrustToken, isWithinGeofence: $isWithinGeofence, distanceToZoneMeters: $distanceToZoneMeters, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$AttendanceRecordCopyWith<$Res> implements $AttendanceRecordCopyWith<$Res> {
  factory _$AttendanceRecordCopyWith(_AttendanceRecord value, $Res Function(_AttendanceRecord) _then) = __$AttendanceRecordCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, DateTime clockInTime, DateTime? clockOutTime, DateTime? midDayPivotTime, String status, String location, double latitude, double longitude, String momentTrustToken, bool isWithinGeofence, double distanceToZoneMeters, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$AttendanceRecordCopyWithImpl<$Res>
    implements _$AttendanceRecordCopyWith<$Res> {
  __$AttendanceRecordCopyWithImpl(this._self, this._then);

  final _AttendanceRecord _self;
  final $Res Function(_AttendanceRecord) _then;

/// Create a copy of AttendanceRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? clockInTime = null,Object? clockOutTime = freezed,Object? midDayPivotTime = freezed,Object? status = null,Object? location = null,Object? latitude = null,Object? longitude = null,Object? momentTrustToken = null,Object? isWithinGeofence = null,Object? distanceToZoneMeters = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_AttendanceRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,clockInTime: null == clockInTime ? _self.clockInTime : clockInTime // ignore: cast_nullable_to_non_nullable
as DateTime,clockOutTime: freezed == clockOutTime ? _self.clockOutTime : clockOutTime // ignore: cast_nullable_to_non_nullable
as DateTime?,midDayPivotTime: freezed == midDayPivotTime ? _self.midDayPivotTime : midDayPivotTime // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,momentTrustToken: null == momentTrustToken ? _self.momentTrustToken : momentTrustToken // ignore: cast_nullable_to_non_nullable
as String,isWithinGeofence: null == isWithinGeofence ? _self.isWithinGeofence : isWithinGeofence // ignore: cast_nullable_to_non_nullable
as bool,distanceToZoneMeters: null == distanceToZoneMeters ? _self.distanceToZoneMeters : distanceToZoneMeters // ignore: cast_nullable_to_non_nullable
as double,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$AttendanceSummary {

 String get statusText; ColorStatus get statusColor; DateTime? get lastClockIn; DateTime? get lastMidDayPivot; int get totalWorkingHours; int get overtimeMinutes;
/// Create a copy of AttendanceSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceSummaryCopyWith<AttendanceSummary> get copyWith => _$AttendanceSummaryCopyWithImpl<AttendanceSummary>(this as AttendanceSummary, _$identity);

  /// Serializes this AttendanceSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AttendanceSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceSummary&&(identical(other.statusText, _this.statusText) || other.statusText == _this.statusText)&&(identical(other.statusColor, _this.statusColor) || other.statusColor == _this.statusColor)&&(identical(other.lastClockIn, _this.lastClockIn) || other.lastClockIn == _this.lastClockIn)&&(identical(other.lastMidDayPivot, _this.lastMidDayPivot) || other.lastMidDayPivot == _this.lastMidDayPivot)&&(identical(other.totalWorkingHours, _this.totalWorkingHours) || other.totalWorkingHours == _this.totalWorkingHours)&&(identical(other.overtimeMinutes, _this.overtimeMinutes) || other.overtimeMinutes == _this.overtimeMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AttendanceSummary;
  return Object.hash(runtimeType,_this.statusText,_this.statusColor,_this.lastClockIn,_this.lastMidDayPivot,_this.totalWorkingHours,_this.overtimeMinutes);
}

@override
String toString() {
  final _this = this as AttendanceSummary;
  return 'AttendanceSummary(statusText: ${_this.statusText}, statusColor: ${_this.statusColor}, lastClockIn: ${_this.lastClockIn}, lastMidDayPivot: ${_this.lastMidDayPivot}, totalWorkingHours: ${_this.totalWorkingHours}, overtimeMinutes: ${_this.overtimeMinutes})';
}


}

/// @nodoc
abstract mixin class $AttendanceSummaryCopyWith<$Res>  {
  factory $AttendanceSummaryCopyWith(AttendanceSummary value, $Res Function(AttendanceSummary) _then) = _$AttendanceSummaryCopyWithImpl;
@useResult
$Res call({
 String statusText, ColorStatus statusColor, DateTime? lastClockIn, DateTime? lastMidDayPivot, int totalWorkingHours, int overtimeMinutes
});


$ColorStatusCopyWith<$Res> get statusColor;

}
/// @nodoc
class _$AttendanceSummaryCopyWithImpl<$Res>
    implements $AttendanceSummaryCopyWith<$Res> {
  _$AttendanceSummaryCopyWithImpl(this._self, this._then);

  final AttendanceSummary _self;
  final $Res Function(AttendanceSummary) _then;

/// Create a copy of AttendanceSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? statusText = null,Object? statusColor = null,Object? lastClockIn = freezed,Object? lastMidDayPivot = freezed,Object? totalWorkingHours = null,Object? overtimeMinutes = null,}) {
  return _then(AttendanceSummary(
statusText: null == statusText ? _self.statusText : statusText // ignore: cast_nullable_to_non_nullable
as String,statusColor: null == statusColor ? _self.statusColor : statusColor // ignore: cast_nullable_to_non_nullable
as ColorStatus,lastClockIn: freezed == lastClockIn ? _self.lastClockIn : lastClockIn // ignore: cast_nullable_to_non_nullable
as DateTime?,lastMidDayPivot: freezed == lastMidDayPivot ? _self.lastMidDayPivot : lastMidDayPivot // ignore: cast_nullable_to_non_nullable
as DateTime?,totalWorkingHours: null == totalWorkingHours ? _self.totalWorkingHours : totalWorkingHours // ignore: cast_nullable_to_non_nullable
as int,overtimeMinutes: null == overtimeMinutes ? _self.overtimeMinutes : overtimeMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of AttendanceSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ColorStatusCopyWith<$Res> get statusColor {
  
  return $ColorStatusCopyWith<$Res>(_self.statusColor, (value) {
    return _then(_self.copyWith(statusColor: value));
  });
}
}


/// Adds pattern-matching-related methods to [AttendanceSummary].
extension AttendanceSummaryPatterns on AttendanceSummary {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceSummary() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceSummary value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceSummary():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceSummary value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceSummary() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String statusText,  ColorStatus statusColor,  DateTime? lastClockIn,  DateTime? lastMidDayPivot,  int totalWorkingHours,  int overtimeMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceSummary() when $default != null:
return $default(_that.statusText,_that.statusColor,_that.lastClockIn,_that.lastMidDayPivot,_that.totalWorkingHours,_that.overtimeMinutes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String statusText,  ColorStatus statusColor,  DateTime? lastClockIn,  DateTime? lastMidDayPivot,  int totalWorkingHours,  int overtimeMinutes)  $default,) {final _that = this;
switch (_that) {
case _AttendanceSummary():
return $default(_that.statusText,_that.statusColor,_that.lastClockIn,_that.lastMidDayPivot,_that.totalWorkingHours,_that.overtimeMinutes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String statusText,  ColorStatus statusColor,  DateTime? lastClockIn,  DateTime? lastMidDayPivot,  int totalWorkingHours,  int overtimeMinutes)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceSummary() when $default != null:
return $default(_that.statusText,_that.statusColor,_that.lastClockIn,_that.lastMidDayPivot,_that.totalWorkingHours,_that.overtimeMinutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttendanceSummary implements AttendanceSummary {
  const _AttendanceSummary({required this.statusText, required this.statusColor, required this.lastClockIn, required this.lastMidDayPivot, required this.totalWorkingHours, required this.overtimeMinutes});
  factory _AttendanceSummary.fromJson(Map<String, dynamic> json) => _$AttendanceSummaryFromJson(json);

@override final  String statusText;
@override final  ColorStatus statusColor;
@override final  DateTime? lastClockIn;
@override final  DateTime? lastMidDayPivot;
@override final  int totalWorkingHours;
@override final  int overtimeMinutes;

/// Create a copy of AttendanceSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceSummaryCopyWith<_AttendanceSummary> get copyWith => __$AttendanceSummaryCopyWithImpl<_AttendanceSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendanceSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceSummary&&(identical(other.statusText, statusText) || other.statusText == statusText)&&(identical(other.statusColor, statusColor) || other.statusColor == statusColor)&&(identical(other.lastClockIn, lastClockIn) || other.lastClockIn == lastClockIn)&&(identical(other.lastMidDayPivot, lastMidDayPivot) || other.lastMidDayPivot == lastMidDayPivot)&&(identical(other.totalWorkingHours, totalWorkingHours) || other.totalWorkingHours == totalWorkingHours)&&(identical(other.overtimeMinutes, overtimeMinutes) || other.overtimeMinutes == overtimeMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,statusText,statusColor,lastClockIn,lastMidDayPivot,totalWorkingHours,overtimeMinutes);
}

@override
String toString() {
    return 'AttendanceSummary(statusText: $statusText, statusColor: $statusColor, lastClockIn: $lastClockIn, lastMidDayPivot: $lastMidDayPivot, totalWorkingHours: $totalWorkingHours, overtimeMinutes: $overtimeMinutes)';
}


}

/// @nodoc
abstract mixin class _$AttendanceSummaryCopyWith<$Res> implements $AttendanceSummaryCopyWith<$Res> {
  factory _$AttendanceSummaryCopyWith(_AttendanceSummary value, $Res Function(_AttendanceSummary) _then) = __$AttendanceSummaryCopyWithImpl;
@override @useResult
$Res call({
 String statusText, ColorStatus statusColor, DateTime? lastClockIn, DateTime? lastMidDayPivot, int totalWorkingHours, int overtimeMinutes
});


@override $ColorStatusCopyWith<$Res> get statusColor;

}
/// @nodoc
class __$AttendanceSummaryCopyWithImpl<$Res>
    implements _$AttendanceSummaryCopyWith<$Res> {
  __$AttendanceSummaryCopyWithImpl(this._self, this._then);

  final _AttendanceSummary _self;
  final $Res Function(_AttendanceSummary) _then;

/// Create a copy of AttendanceSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? statusText = null,Object? statusColor = null,Object? lastClockIn = freezed,Object? lastMidDayPivot = freezed,Object? totalWorkingHours = null,Object? overtimeMinutes = null,}) {
  return _then(_AttendanceSummary(
statusText: null == statusText ? _self.statusText : statusText // ignore: cast_nullable_to_non_nullable
as String,statusColor: null == statusColor ? _self.statusColor : statusColor // ignore: cast_nullable_to_non_nullable
as ColorStatus,lastClockIn: freezed == lastClockIn ? _self.lastClockIn : lastClockIn // ignore: cast_nullable_to_non_nullable
as DateTime?,lastMidDayPivot: freezed == lastMidDayPivot ? _self.lastMidDayPivot : lastMidDayPivot // ignore: cast_nullable_to_non_nullable
as DateTime?,totalWorkingHours: null == totalWorkingHours ? _self.totalWorkingHours : totalWorkingHours // ignore: cast_nullable_to_non_nullable
as int,overtimeMinutes: null == overtimeMinutes ? _self.overtimeMinutes : overtimeMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of AttendanceSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ColorStatusCopyWith<$Res> get statusColor {
  
  return $ColorStatusCopyWith<$Res>(_self.statusColor, (value) {
    return _then(_self.copyWith(statusColor: value));
  });
}
}


/// @nodoc
mixin _$ColorStatus {

 String get hex;
/// Create a copy of ColorStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ColorStatusCopyWith<ColorStatus> get copyWith => _$ColorStatusCopyWithImpl<ColorStatus>(this as ColorStatus, _$identity);

  /// Serializes this ColorStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ColorStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ColorStatus&&(identical(other.hex, _this.hex) || other.hex == _this.hex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ColorStatus;
  return Object.hash(runtimeType,_this.hex);
}

@override
String toString() {
  final _this = this as ColorStatus;
  return 'ColorStatus(hex: ${_this.hex})';
}


}

/// @nodoc
abstract mixin class $ColorStatusCopyWith<$Res>  {
  factory $ColorStatusCopyWith(ColorStatus value, $Res Function(ColorStatus) _then) = _$ColorStatusCopyWithImpl;
@useResult
$Res call({
 String hex
});




}
/// @nodoc
class _$ColorStatusCopyWithImpl<$Res>
    implements $ColorStatusCopyWith<$Res> {
  _$ColorStatusCopyWithImpl(this._self, this._then);

  final ColorStatus _self;
  final $Res Function(ColorStatus) _then;

/// Create a copy of ColorStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hex = null,}) {
  return _then(ColorStatus(
hex: null == hex ? _self.hex : hex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ColorStatus].
extension ColorStatusPatterns on ColorStatus {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ColorStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ColorStatus() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ColorStatus value)  $default,){
final _that = this;
switch (_that) {
case _ColorStatus():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ColorStatus value)?  $default,){
final _that = this;
switch (_that) {
case _ColorStatus() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String hex)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ColorStatus() when $default != null:
return $default(_that.hex);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String hex)  $default,) {final _that = this;
switch (_that) {
case _ColorStatus():
return $default(_that.hex);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String hex)?  $default,) {final _that = this;
switch (_that) {
case _ColorStatus() when $default != null:
return $default(_that.hex);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ColorStatus implements ColorStatus {
  const _ColorStatus({required this.hex});
  factory _ColorStatus.fromJson(Map<String, dynamic> json) => _$ColorStatusFromJson(json);

@override final  String hex;

/// Create a copy of ColorStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ColorStatusCopyWith<_ColorStatus> get copyWith => __$ColorStatusCopyWithImpl<_ColorStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ColorStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ColorStatus&&(identical(other.hex, hex) || other.hex == hex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,hex);
}

@override
String toString() {
    return 'ColorStatus(hex: $hex)';
}


}

/// @nodoc
abstract mixin class _$ColorStatusCopyWith<$Res> implements $ColorStatusCopyWith<$Res> {
  factory _$ColorStatusCopyWith(_ColorStatus value, $Res Function(_ColorStatus) _then) = __$ColorStatusCopyWithImpl;
@override @useResult
$Res call({
 String hex
});




}
/// @nodoc
class __$ColorStatusCopyWithImpl<$Res>
    implements _$ColorStatusCopyWith<$Res> {
  __$ColorStatusCopyWithImpl(this._self, this._then);

  final _ColorStatus _self;
  final $Res Function(_ColorStatus) _then;

/// Create a copy of ColorStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hex = null,}) {
  return _then(_ColorStatus(
hex: null == hex ? _self.hex : hex // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$QuietEscalationRequest {

 String get employeeId; String get reason; String get escalationLevel; DateTime get occurredAt;
/// Create a copy of QuietEscalationRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuietEscalationRequestCopyWith<QuietEscalationRequest> get copyWith => _$QuietEscalationRequestCopyWithImpl<QuietEscalationRequest>(this as QuietEscalationRequest, _$identity);

  /// Serializes this QuietEscalationRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuietEscalationRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuietEscalationRequest&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.escalationLevel, _this.escalationLevel) || other.escalationLevel == _this.escalationLevel)&&(identical(other.occurredAt, _this.occurredAt) || other.occurredAt == _this.occurredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuietEscalationRequest;
  return Object.hash(runtimeType,_this.employeeId,_this.reason,_this.escalationLevel,_this.occurredAt);
}

@override
String toString() {
  final _this = this as QuietEscalationRequest;
  return 'QuietEscalationRequest(employeeId: ${_this.employeeId}, reason: ${_this.reason}, escalationLevel: ${_this.escalationLevel}, occurredAt: ${_this.occurredAt})';
}


}

/// @nodoc
abstract mixin class $QuietEscalationRequestCopyWith<$Res>  {
  factory $QuietEscalationRequestCopyWith(QuietEscalationRequest value, $Res Function(QuietEscalationRequest) _then) = _$QuietEscalationRequestCopyWithImpl;
@useResult
$Res call({
 String employeeId, String reason, String escalationLevel, DateTime occurredAt
});




}
/// @nodoc
class _$QuietEscalationRequestCopyWithImpl<$Res>
    implements $QuietEscalationRequestCopyWith<$Res> {
  _$QuietEscalationRequestCopyWithImpl(this._self, this._then);

  final QuietEscalationRequest _self;
  final $Res Function(QuietEscalationRequest) _then;

/// Create a copy of QuietEscalationRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = null,Object? reason = null,Object? escalationLevel = null,Object? occurredAt = null,}) {
  return _then(QuietEscalationRequest(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,escalationLevel: null == escalationLevel ? _self.escalationLevel : escalationLevel // ignore: cast_nullable_to_non_nullable
as String,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [QuietEscalationRequest].
extension QuietEscalationRequestPatterns on QuietEscalationRequest {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuietEscalationRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuietEscalationRequest() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuietEscalationRequest value)  $default,){
final _that = this;
switch (_that) {
case _QuietEscalationRequest():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuietEscalationRequest value)?  $default,){
final _that = this;
switch (_that) {
case _QuietEscalationRequest() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String employeeId,  String reason,  String escalationLevel,  DateTime occurredAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuietEscalationRequest() when $default != null:
return $default(_that.employeeId,_that.reason,_that.escalationLevel,_that.occurredAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String employeeId,  String reason,  String escalationLevel,  DateTime occurredAt)  $default,) {final _that = this;
switch (_that) {
case _QuietEscalationRequest():
return $default(_that.employeeId,_that.reason,_that.escalationLevel,_that.occurredAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String employeeId,  String reason,  String escalationLevel,  DateTime occurredAt)?  $default,) {final _that = this;
switch (_that) {
case _QuietEscalationRequest() when $default != null:
return $default(_that.employeeId,_that.reason,_that.escalationLevel,_that.occurredAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuietEscalationRequest implements QuietEscalationRequest {
  const _QuietEscalationRequest({required this.employeeId, required this.reason, required this.escalationLevel, required this.occurredAt});
  factory _QuietEscalationRequest.fromJson(Map<String, dynamic> json) => _$QuietEscalationRequestFromJson(json);

@override final  String employeeId;
@override final  String reason;
@override final  String escalationLevel;
@override final  DateTime occurredAt;

/// Create a copy of QuietEscalationRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuietEscalationRequestCopyWith<_QuietEscalationRequest> get copyWith => __$QuietEscalationRequestCopyWithImpl<_QuietEscalationRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuietEscalationRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuietEscalationRequest&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.escalationLevel, escalationLevel) || other.escalationLevel == escalationLevel)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,employeeId,reason,escalationLevel,occurredAt);
}

@override
String toString() {
    return 'QuietEscalationRequest(employeeId: $employeeId, reason: $reason, escalationLevel: $escalationLevel, occurredAt: $occurredAt)';
}


}

/// @nodoc
abstract mixin class _$QuietEscalationRequestCopyWith<$Res> implements $QuietEscalationRequestCopyWith<$Res> {
  factory _$QuietEscalationRequestCopyWith(_QuietEscalationRequest value, $Res Function(_QuietEscalationRequest) _then) = __$QuietEscalationRequestCopyWithImpl;
@override @useResult
$Res call({
 String employeeId, String reason, String escalationLevel, DateTime occurredAt
});




}
/// @nodoc
class __$QuietEscalationRequestCopyWithImpl<$Res>
    implements _$QuietEscalationRequestCopyWith<$Res> {
  __$QuietEscalationRequestCopyWithImpl(this._self, this._then);

  final _QuietEscalationRequest _self;
  final $Res Function(_QuietEscalationRequest) _then;

/// Create a copy of QuietEscalationRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = null,Object? reason = null,Object? escalationLevel = null,Object? occurredAt = null,}) {
  return _then(_QuietEscalationRequest(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,escalationLevel: null == escalationLevel ? _self.escalationLevel : escalationLevel // ignore: cast_nullable_to_non_nullable
as String,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
