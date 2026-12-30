// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'break_timer_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BreakTimerSession {

 String get id; String get employeeId; DateTime get startTime; DateTime? get endTime; int get durationMinutes; int get elapsedMinutes; bool get isActive; String get breakType; String get status;
/// Create a copy of BreakTimerSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BreakTimerSessionCopyWith<BreakTimerSession> get copyWith => _$BreakTimerSessionCopyWithImpl<BreakTimerSession>(this as BreakTimerSession, _$identity);

  /// Serializes this BreakTimerSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BreakTimerSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BreakTimerSession&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.elapsedMinutes, _this.elapsedMinutes) || other.elapsedMinutes == _this.elapsedMinutes)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.breakType, _this.breakType) || other.breakType == _this.breakType)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BreakTimerSession;
  return Object.hash(runtimeType,_this.id,_this.employeeId,_this.startTime,_this.endTime,_this.durationMinutes,_this.elapsedMinutes,_this.isActive,_this.breakType,_this.status);
}

@override
String toString() {
  final _this = this as BreakTimerSession;
  return 'BreakTimerSession(id: ${_this.id}, employeeId: ${_this.employeeId}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, durationMinutes: ${_this.durationMinutes}, elapsedMinutes: ${_this.elapsedMinutes}, isActive: ${_this.isActive}, breakType: ${_this.breakType}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $BreakTimerSessionCopyWith<$Res>  {
  factory $BreakTimerSessionCopyWith(BreakTimerSession value, $Res Function(BreakTimerSession) _then) = _$BreakTimerSessionCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, DateTime startTime, DateTime? endTime, int durationMinutes, int elapsedMinutes, bool isActive, String breakType, String status
});




}
/// @nodoc
class _$BreakTimerSessionCopyWithImpl<$Res>
    implements $BreakTimerSessionCopyWith<$Res> {
  _$BreakTimerSessionCopyWithImpl(this._self, this._then);

  final BreakTimerSession _self;
  final $Res Function(BreakTimerSession) _then;

/// Create a copy of BreakTimerSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? startTime = null,Object? endTime = freezed,Object? durationMinutes = null,Object? elapsedMinutes = null,Object? isActive = null,Object? breakType = null,Object? status = null,}) {
  return _then(BreakTimerSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime?,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,elapsedMinutes: null == elapsedMinutes ? _self.elapsedMinutes : elapsedMinutes // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,breakType: null == breakType ? _self.breakType : breakType // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BreakTimerSession].
extension BreakTimerSessionPatterns on BreakTimerSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BreakTimerSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BreakTimerSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BreakTimerSession value)  $default,){
final _that = this;
switch (_that) {
case _BreakTimerSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BreakTimerSession value)?  $default,){
final _that = this;
switch (_that) {
case _BreakTimerSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime startTime,  DateTime? endTime,  int durationMinutes,  int elapsedMinutes,  bool isActive,  String breakType,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BreakTimerSession() when $default != null:
return $default(_that.id,_that.employeeId,_that.startTime,_that.endTime,_that.durationMinutes,_that.elapsedMinutes,_that.isActive,_that.breakType,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime startTime,  DateTime? endTime,  int durationMinutes,  int elapsedMinutes,  bool isActive,  String breakType,  String status)  $default,) {final _that = this;
switch (_that) {
case _BreakTimerSession():
return $default(_that.id,_that.employeeId,_that.startTime,_that.endTime,_that.durationMinutes,_that.elapsedMinutes,_that.isActive,_that.breakType,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  DateTime startTime,  DateTime? endTime,  int durationMinutes,  int elapsedMinutes,  bool isActive,  String breakType,  String status)?  $default,) {final _that = this;
switch (_that) {
case _BreakTimerSession() when $default != null:
return $default(_that.id,_that.employeeId,_that.startTime,_that.endTime,_that.durationMinutes,_that.elapsedMinutes,_that.isActive,_that.breakType,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BreakTimerSession implements BreakTimerSession {
  const _BreakTimerSession({required this.id, required this.employeeId, required this.startTime, required this.endTime, required this.durationMinutes, required this.elapsedMinutes, required this.isActive, required this.breakType, required this.status});
  factory _BreakTimerSession.fromJson(Map<String, dynamic> json) => _$BreakTimerSessionFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  DateTime startTime;
@override final  DateTime? endTime;
@override final  int durationMinutes;
@override final  int elapsedMinutes;
@override final  bool isActive;
@override final  String breakType;
@override final  String status;

/// Create a copy of BreakTimerSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BreakTimerSessionCopyWith<_BreakTimerSession> get copyWith => __$BreakTimerSessionCopyWithImpl<_BreakTimerSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BreakTimerSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BreakTimerSession&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.elapsedMinutes, elapsedMinutes) || other.elapsedMinutes == elapsedMinutes)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.breakType, breakType) || other.breakType == breakType)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,employeeId,startTime,endTime,durationMinutes,elapsedMinutes,isActive,breakType,status);
}

@override
String toString() {
    return 'BreakTimerSession(id: $id, employeeId: $employeeId, startTime: $startTime, endTime: $endTime, durationMinutes: $durationMinutes, elapsedMinutes: $elapsedMinutes, isActive: $isActive, breakType: $breakType, status: $status)';
}


}

/// @nodoc
abstract mixin class _$BreakTimerSessionCopyWith<$Res> implements $BreakTimerSessionCopyWith<$Res> {
  factory _$BreakTimerSessionCopyWith(_BreakTimerSession value, $Res Function(_BreakTimerSession) _then) = __$BreakTimerSessionCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, DateTime startTime, DateTime? endTime, int durationMinutes, int elapsedMinutes, bool isActive, String breakType, String status
});




}
/// @nodoc
class __$BreakTimerSessionCopyWithImpl<$Res>
    implements _$BreakTimerSessionCopyWith<$Res> {
  __$BreakTimerSessionCopyWithImpl(this._self, this._then);

  final _BreakTimerSession _self;
  final $Res Function(_BreakTimerSession) _then;

/// Create a copy of BreakTimerSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? startTime = null,Object? endTime = freezed,Object? durationMinutes = null,Object? elapsedMinutes = null,Object? isActive = null,Object? breakType = null,Object? status = null,}) {
  return _then(_BreakTimerSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime?,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,elapsedMinutes: null == elapsedMinutes ? _self.elapsedMinutes : elapsedMinutes // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,breakType: null == breakType ? _self.breakType : breakType // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$StartBreakRequest {

 String get employeeId; int get durationMinutes; String get breakType;
/// Create a copy of StartBreakRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartBreakRequestCopyWith<StartBreakRequest> get copyWith => _$StartBreakRequestCopyWithImpl<StartBreakRequest>(this as StartBreakRequest, _$identity);

  /// Serializes this StartBreakRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StartBreakRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartBreakRequest&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&(identical(other.breakType, _this.breakType) || other.breakType == _this.breakType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StartBreakRequest;
  return Object.hash(runtimeType,_this.employeeId,_this.durationMinutes,_this.breakType);
}

@override
String toString() {
  final _this = this as StartBreakRequest;
  return 'StartBreakRequest(employeeId: ${_this.employeeId}, durationMinutes: ${_this.durationMinutes}, breakType: ${_this.breakType})';
}


}

/// @nodoc
abstract mixin class $StartBreakRequestCopyWith<$Res>  {
  factory $StartBreakRequestCopyWith(StartBreakRequest value, $Res Function(StartBreakRequest) _then) = _$StartBreakRequestCopyWithImpl;
@useResult
$Res call({
 String employeeId, int durationMinutes, String breakType
});




}
/// @nodoc
class _$StartBreakRequestCopyWithImpl<$Res>
    implements $StartBreakRequestCopyWith<$Res> {
  _$StartBreakRequestCopyWithImpl(this._self, this._then);

  final StartBreakRequest _self;
  final $Res Function(StartBreakRequest) _then;

/// Create a copy of StartBreakRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = null,Object? durationMinutes = null,Object? breakType = null,}) {
  return _then(StartBreakRequest(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,breakType: null == breakType ? _self.breakType : breakType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StartBreakRequest].
extension StartBreakRequestPatterns on StartBreakRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StartBreakRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StartBreakRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StartBreakRequest value)  $default,){
final _that = this;
switch (_that) {
case _StartBreakRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StartBreakRequest value)?  $default,){
final _that = this;
switch (_that) {
case _StartBreakRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String employeeId,  int durationMinutes,  String breakType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StartBreakRequest() when $default != null:
return $default(_that.employeeId,_that.durationMinutes,_that.breakType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String employeeId,  int durationMinutes,  String breakType)  $default,) {final _that = this;
switch (_that) {
case _StartBreakRequest():
return $default(_that.employeeId,_that.durationMinutes,_that.breakType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String employeeId,  int durationMinutes,  String breakType)?  $default,) {final _that = this;
switch (_that) {
case _StartBreakRequest() when $default != null:
return $default(_that.employeeId,_that.durationMinutes,_that.breakType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StartBreakRequest implements StartBreakRequest {
  const _StartBreakRequest({required this.employeeId, required this.durationMinutes, required this.breakType});
  factory _StartBreakRequest.fromJson(Map<String, dynamic> json) => _$StartBreakRequestFromJson(json);

@override final  String employeeId;
@override final  int durationMinutes;
@override final  String breakType;

/// Create a copy of StartBreakRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartBreakRequestCopyWith<_StartBreakRequest> get copyWith => __$StartBreakRequestCopyWithImpl<_StartBreakRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StartBreakRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartBreakRequest&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.breakType, breakType) || other.breakType == breakType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,employeeId,durationMinutes,breakType);
}

@override
String toString() {
    return 'StartBreakRequest(employeeId: $employeeId, durationMinutes: $durationMinutes, breakType: $breakType)';
}


}

/// @nodoc
abstract mixin class _$StartBreakRequestCopyWith<$Res> implements $StartBreakRequestCopyWith<$Res> {
  factory _$StartBreakRequestCopyWith(_StartBreakRequest value, $Res Function(_StartBreakRequest) _then) = __$StartBreakRequestCopyWithImpl;
@override @useResult
$Res call({
 String employeeId, int durationMinutes, String breakType
});




}
/// @nodoc
class __$StartBreakRequestCopyWithImpl<$Res>
    implements _$StartBreakRequestCopyWith<$Res> {
  __$StartBreakRequestCopyWithImpl(this._self, this._then);

  final _StartBreakRequest _self;
  final $Res Function(_StartBreakRequest) _then;

/// Create a copy of StartBreakRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = null,Object? durationMinutes = null,Object? breakType = null,}) {
  return _then(_StartBreakRequest(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,breakType: null == breakType ? _self.breakType : breakType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$EndBreakRequest {

 String get sessionId;
/// Create a copy of EndBreakRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EndBreakRequestCopyWith<EndBreakRequest> get copyWith => _$EndBreakRequestCopyWithImpl<EndBreakRequest>(this as EndBreakRequest, _$identity);

  /// Serializes this EndBreakRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EndBreakRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EndBreakRequest&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EndBreakRequest;
  return Object.hash(runtimeType,_this.sessionId);
}

@override
String toString() {
  final _this = this as EndBreakRequest;
  return 'EndBreakRequest(sessionId: ${_this.sessionId})';
}


}

/// @nodoc
abstract mixin class $EndBreakRequestCopyWith<$Res>  {
  factory $EndBreakRequestCopyWith(EndBreakRequest value, $Res Function(EndBreakRequest) _then) = _$EndBreakRequestCopyWithImpl;
@useResult
$Res call({
 String sessionId
});




}
/// @nodoc
class _$EndBreakRequestCopyWithImpl<$Res>
    implements $EndBreakRequestCopyWith<$Res> {
  _$EndBreakRequestCopyWithImpl(this._self, this._then);

  final EndBreakRequest _self;
  final $Res Function(EndBreakRequest) _then;

/// Create a copy of EndBreakRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,}) {
  return _then(EndBreakRequest(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EndBreakRequest].
extension EndBreakRequestPatterns on EndBreakRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EndBreakRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EndBreakRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EndBreakRequest value)  $default,){
final _that = this;
switch (_that) {
case _EndBreakRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EndBreakRequest value)?  $default,){
final _that = this;
switch (_that) {
case _EndBreakRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EndBreakRequest() when $default != null:
return $default(_that.sessionId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId)  $default,) {final _that = this;
switch (_that) {
case _EndBreakRequest():
return $default(_that.sessionId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId)?  $default,) {final _that = this;
switch (_that) {
case _EndBreakRequest() when $default != null:
return $default(_that.sessionId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EndBreakRequest implements EndBreakRequest {
  const _EndBreakRequest({required this.sessionId});
  factory _EndBreakRequest.fromJson(Map<String, dynamic> json) => _$EndBreakRequestFromJson(json);

@override final  String sessionId;

/// Create a copy of EndBreakRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EndBreakRequestCopyWith<_EndBreakRequest> get copyWith => __$EndBreakRequestCopyWithImpl<_EndBreakRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EndBreakRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EndBreakRequest&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sessionId);
}

@override
String toString() {
    return 'EndBreakRequest(sessionId: $sessionId)';
}


}

/// @nodoc
abstract mixin class _$EndBreakRequestCopyWith<$Res> implements $EndBreakRequestCopyWith<$Res> {
  factory _$EndBreakRequestCopyWith(_EndBreakRequest value, $Res Function(_EndBreakRequest) _then) = __$EndBreakRequestCopyWithImpl;
@override @useResult
$Res call({
 String sessionId
});




}
/// @nodoc
class __$EndBreakRequestCopyWithImpl<$Res>
    implements _$EndBreakRequestCopyWith<$Res> {
  __$EndBreakRequestCopyWithImpl(this._self, this._then);

  final _EndBreakRequest _self;
  final $Res Function(_EndBreakRequest) _then;

/// Create a copy of EndBreakRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,}) {
  return _then(_EndBreakRequest(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BreakSummary {

 String get employeeId; DateTime get date; int get totalBreakMinutes; int get totalSessions; int get onTimeBreaks; int get lateBreaks; int get skippedBreaks;
/// Create a copy of BreakSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BreakSummaryCopyWith<BreakSummary> get copyWith => _$BreakSummaryCopyWithImpl<BreakSummary>(this as BreakSummary, _$identity);

  /// Serializes this BreakSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BreakSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BreakSummary&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.totalBreakMinutes, _this.totalBreakMinutes) || other.totalBreakMinutes == _this.totalBreakMinutes)&&(identical(other.totalSessions, _this.totalSessions) || other.totalSessions == _this.totalSessions)&&(identical(other.onTimeBreaks, _this.onTimeBreaks) || other.onTimeBreaks == _this.onTimeBreaks)&&(identical(other.lateBreaks, _this.lateBreaks) || other.lateBreaks == _this.lateBreaks)&&(identical(other.skippedBreaks, _this.skippedBreaks) || other.skippedBreaks == _this.skippedBreaks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BreakSummary;
  return Object.hash(runtimeType,_this.employeeId,_this.date,_this.totalBreakMinutes,_this.totalSessions,_this.onTimeBreaks,_this.lateBreaks,_this.skippedBreaks);
}

@override
String toString() {
  final _this = this as BreakSummary;
  return 'BreakSummary(employeeId: ${_this.employeeId}, date: ${_this.date}, totalBreakMinutes: ${_this.totalBreakMinutes}, totalSessions: ${_this.totalSessions}, onTimeBreaks: ${_this.onTimeBreaks}, lateBreaks: ${_this.lateBreaks}, skippedBreaks: ${_this.skippedBreaks})';
}


}

/// @nodoc
abstract mixin class $BreakSummaryCopyWith<$Res>  {
  factory $BreakSummaryCopyWith(BreakSummary value, $Res Function(BreakSummary) _then) = _$BreakSummaryCopyWithImpl;
@useResult
$Res call({
 String employeeId, DateTime date, int totalBreakMinutes, int totalSessions, int onTimeBreaks, int lateBreaks, int skippedBreaks
});




}
/// @nodoc
class _$BreakSummaryCopyWithImpl<$Res>
    implements $BreakSummaryCopyWith<$Res> {
  _$BreakSummaryCopyWithImpl(this._self, this._then);

  final BreakSummary _self;
  final $Res Function(BreakSummary) _then;

/// Create a copy of BreakSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = null,Object? date = null,Object? totalBreakMinutes = null,Object? totalSessions = null,Object? onTimeBreaks = null,Object? lateBreaks = null,Object? skippedBreaks = null,}) {
  return _then(BreakSummary(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,totalBreakMinutes: null == totalBreakMinutes ? _self.totalBreakMinutes : totalBreakMinutes // ignore: cast_nullable_to_non_nullable
as int,totalSessions: null == totalSessions ? _self.totalSessions : totalSessions // ignore: cast_nullable_to_non_nullable
as int,onTimeBreaks: null == onTimeBreaks ? _self.onTimeBreaks : onTimeBreaks // ignore: cast_nullable_to_non_nullable
as int,lateBreaks: null == lateBreaks ? _self.lateBreaks : lateBreaks // ignore: cast_nullable_to_non_nullable
as int,skippedBreaks: null == skippedBreaks ? _self.skippedBreaks : skippedBreaks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BreakSummary].
extension BreakSummaryPatterns on BreakSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BreakSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BreakSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BreakSummary value)  $default,){
final _that = this;
switch (_that) {
case _BreakSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BreakSummary value)?  $default,){
final _that = this;
switch (_that) {
case _BreakSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String employeeId,  DateTime date,  int totalBreakMinutes,  int totalSessions,  int onTimeBreaks,  int lateBreaks,  int skippedBreaks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BreakSummary() when $default != null:
return $default(_that.employeeId,_that.date,_that.totalBreakMinutes,_that.totalSessions,_that.onTimeBreaks,_that.lateBreaks,_that.skippedBreaks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String employeeId,  DateTime date,  int totalBreakMinutes,  int totalSessions,  int onTimeBreaks,  int lateBreaks,  int skippedBreaks)  $default,) {final _that = this;
switch (_that) {
case _BreakSummary():
return $default(_that.employeeId,_that.date,_that.totalBreakMinutes,_that.totalSessions,_that.onTimeBreaks,_that.lateBreaks,_that.skippedBreaks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String employeeId,  DateTime date,  int totalBreakMinutes,  int totalSessions,  int onTimeBreaks,  int lateBreaks,  int skippedBreaks)?  $default,) {final _that = this;
switch (_that) {
case _BreakSummary() when $default != null:
return $default(_that.employeeId,_that.date,_that.totalBreakMinutes,_that.totalSessions,_that.onTimeBreaks,_that.lateBreaks,_that.skippedBreaks);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BreakSummary implements BreakSummary {
  const _BreakSummary({required this.employeeId, required this.date, required this.totalBreakMinutes, required this.totalSessions, required this.onTimeBreaks, required this.lateBreaks, required this.skippedBreaks});
  factory _BreakSummary.fromJson(Map<String, dynamic> json) => _$BreakSummaryFromJson(json);

@override final  String employeeId;
@override final  DateTime date;
@override final  int totalBreakMinutes;
@override final  int totalSessions;
@override final  int onTimeBreaks;
@override final  int lateBreaks;
@override final  int skippedBreaks;

/// Create a copy of BreakSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BreakSummaryCopyWith<_BreakSummary> get copyWith => __$BreakSummaryCopyWithImpl<_BreakSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BreakSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BreakSummary&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.date, date) || other.date == date)&&(identical(other.totalBreakMinutes, totalBreakMinutes) || other.totalBreakMinutes == totalBreakMinutes)&&(identical(other.totalSessions, totalSessions) || other.totalSessions == totalSessions)&&(identical(other.onTimeBreaks, onTimeBreaks) || other.onTimeBreaks == onTimeBreaks)&&(identical(other.lateBreaks, lateBreaks) || other.lateBreaks == lateBreaks)&&(identical(other.skippedBreaks, skippedBreaks) || other.skippedBreaks == skippedBreaks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,employeeId,date,totalBreakMinutes,totalSessions,onTimeBreaks,lateBreaks,skippedBreaks);
}

@override
String toString() {
    return 'BreakSummary(employeeId: $employeeId, date: $date, totalBreakMinutes: $totalBreakMinutes, totalSessions: $totalSessions, onTimeBreaks: $onTimeBreaks, lateBreaks: $lateBreaks, skippedBreaks: $skippedBreaks)';
}


}

/// @nodoc
abstract mixin class _$BreakSummaryCopyWith<$Res> implements $BreakSummaryCopyWith<$Res> {
  factory _$BreakSummaryCopyWith(_BreakSummary value, $Res Function(_BreakSummary) _then) = __$BreakSummaryCopyWithImpl;
@override @useResult
$Res call({
 String employeeId, DateTime date, int totalBreakMinutes, int totalSessions, int onTimeBreaks, int lateBreaks, int skippedBreaks
});




}
/// @nodoc
class __$BreakSummaryCopyWithImpl<$Res>
    implements _$BreakSummaryCopyWith<$Res> {
  __$BreakSummaryCopyWithImpl(this._self, this._then);

  final _BreakSummary _self;
  final $Res Function(_BreakSummary) _then;

/// Create a copy of BreakSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = null,Object? date = null,Object? totalBreakMinutes = null,Object? totalSessions = null,Object? onTimeBreaks = null,Object? lateBreaks = null,Object? skippedBreaks = null,}) {
  return _then(_BreakSummary(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,totalBreakMinutes: null == totalBreakMinutes ? _self.totalBreakMinutes : totalBreakMinutes // ignore: cast_nullable_to_non_nullable
as int,totalSessions: null == totalSessions ? _self.totalSessions : totalSessions // ignore: cast_nullable_to_non_nullable
as int,onTimeBreaks: null == onTimeBreaks ? _self.onTimeBreaks : onTimeBreaks // ignore: cast_nullable_to_non_nullable
as int,lateBreaks: null == lateBreaks ? _self.lateBreaks : lateBreaks // ignore: cast_nullable_to_non_nullable
as int,skippedBreaks: null == skippedBreaks ? _self.skippedBreaks : skippedBreaks // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
