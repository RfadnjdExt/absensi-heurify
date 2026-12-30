// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delay_signal_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DelaySignal {

 String get id; String get employeeId; DateTime get occurredAt; String get reason; String get escalationLevel; int get estimatedDelayMinutes; bool get isNotified; bool get isAcknowledged; String? get acknowledgedBy; DateTime? get acknowledgedAt;
/// Create a copy of DelaySignal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DelaySignalCopyWith<DelaySignal> get copyWith => _$DelaySignalCopyWithImpl<DelaySignal>(this as DelaySignal, _$identity);

  /// Serializes this DelaySignal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DelaySignal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DelaySignal&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.occurredAt, _this.occurredAt) || other.occurredAt == _this.occurredAt)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.escalationLevel, _this.escalationLevel) || other.escalationLevel == _this.escalationLevel)&&(identical(other.estimatedDelayMinutes, _this.estimatedDelayMinutes) || other.estimatedDelayMinutes == _this.estimatedDelayMinutes)&&(identical(other.isNotified, _this.isNotified) || other.isNotified == _this.isNotified)&&(identical(other.isAcknowledged, _this.isAcknowledged) || other.isAcknowledged == _this.isAcknowledged)&&(identical(other.acknowledgedBy, _this.acknowledgedBy) || other.acknowledgedBy == _this.acknowledgedBy)&&(identical(other.acknowledgedAt, _this.acknowledgedAt) || other.acknowledgedAt == _this.acknowledgedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DelaySignal;
  return Object.hash(runtimeType,_this.id,_this.employeeId,_this.occurredAt,_this.reason,_this.escalationLevel,_this.estimatedDelayMinutes,_this.isNotified,_this.isAcknowledged,_this.acknowledgedBy,_this.acknowledgedAt);
}

@override
String toString() {
  final _this = this as DelaySignal;
  return 'DelaySignal(id: ${_this.id}, employeeId: ${_this.employeeId}, occurredAt: ${_this.occurredAt}, reason: ${_this.reason}, escalationLevel: ${_this.escalationLevel}, estimatedDelayMinutes: ${_this.estimatedDelayMinutes}, isNotified: ${_this.isNotified}, isAcknowledged: ${_this.isAcknowledged}, acknowledgedBy: ${_this.acknowledgedBy}, acknowledgedAt: ${_this.acknowledgedAt})';
}


}

/// @nodoc
abstract mixin class $DelaySignalCopyWith<$Res>  {
  factory $DelaySignalCopyWith(DelaySignal value, $Res Function(DelaySignal) _then) = _$DelaySignalCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, DateTime occurredAt, String reason, String escalationLevel, int estimatedDelayMinutes, bool isNotified, bool isAcknowledged, String? acknowledgedBy, DateTime? acknowledgedAt
});




}
/// @nodoc
class _$DelaySignalCopyWithImpl<$Res>
    implements $DelaySignalCopyWith<$Res> {
  _$DelaySignalCopyWithImpl(this._self, this._then);

  final DelaySignal _self;
  final $Res Function(DelaySignal) _then;

/// Create a copy of DelaySignal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? occurredAt = null,Object? reason = null,Object? escalationLevel = null,Object? estimatedDelayMinutes = null,Object? isNotified = null,Object? isAcknowledged = null,Object? acknowledgedBy = freezed,Object? acknowledgedAt = freezed,}) {
  return _then(DelaySignal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,escalationLevel: null == escalationLevel ? _self.escalationLevel : escalationLevel // ignore: cast_nullable_to_non_nullable
as String,estimatedDelayMinutes: null == estimatedDelayMinutes ? _self.estimatedDelayMinutes : estimatedDelayMinutes // ignore: cast_nullable_to_non_nullable
as int,isNotified: null == isNotified ? _self.isNotified : isNotified // ignore: cast_nullable_to_non_nullable
as bool,isAcknowledged: null == isAcknowledged ? _self.isAcknowledged : isAcknowledged // ignore: cast_nullable_to_non_nullable
as bool,acknowledgedBy: freezed == acknowledgedBy ? _self.acknowledgedBy : acknowledgedBy // ignore: cast_nullable_to_non_nullable
as String?,acknowledgedAt: freezed == acknowledgedAt ? _self.acknowledgedAt : acknowledgedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [DelaySignal].
extension DelaySignalPatterns on DelaySignal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DelaySignal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DelaySignal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DelaySignal value)  $default,){
final _that = this;
switch (_that) {
case _DelaySignal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DelaySignal value)?  $default,){
final _that = this;
switch (_that) {
case _DelaySignal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime occurredAt,  String reason,  String escalationLevel,  int estimatedDelayMinutes,  bool isNotified,  bool isAcknowledged,  String? acknowledgedBy,  DateTime? acknowledgedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DelaySignal() when $default != null:
return $default(_that.id,_that.employeeId,_that.occurredAt,_that.reason,_that.escalationLevel,_that.estimatedDelayMinutes,_that.isNotified,_that.isAcknowledged,_that.acknowledgedBy,_that.acknowledgedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime occurredAt,  String reason,  String escalationLevel,  int estimatedDelayMinutes,  bool isNotified,  bool isAcknowledged,  String? acknowledgedBy,  DateTime? acknowledgedAt)  $default,) {final _that = this;
switch (_that) {
case _DelaySignal():
return $default(_that.id,_that.employeeId,_that.occurredAt,_that.reason,_that.escalationLevel,_that.estimatedDelayMinutes,_that.isNotified,_that.isAcknowledged,_that.acknowledgedBy,_that.acknowledgedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  DateTime occurredAt,  String reason,  String escalationLevel,  int estimatedDelayMinutes,  bool isNotified,  bool isAcknowledged,  String? acknowledgedBy,  DateTime? acknowledgedAt)?  $default,) {final _that = this;
switch (_that) {
case _DelaySignal() when $default != null:
return $default(_that.id,_that.employeeId,_that.occurredAt,_that.reason,_that.escalationLevel,_that.estimatedDelayMinutes,_that.isNotified,_that.isAcknowledged,_that.acknowledgedBy,_that.acknowledgedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DelaySignal implements DelaySignal {
  const _DelaySignal({required this.id, required this.employeeId, required this.occurredAt, required this.reason, required this.escalationLevel, required this.estimatedDelayMinutes, required this.isNotified, required this.isAcknowledged, required this.acknowledgedBy, required this.acknowledgedAt});
  factory _DelaySignal.fromJson(Map<String, dynamic> json) => _$DelaySignalFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  DateTime occurredAt;
@override final  String reason;
@override final  String escalationLevel;
@override final  int estimatedDelayMinutes;
@override final  bool isNotified;
@override final  bool isAcknowledged;
@override final  String? acknowledgedBy;
@override final  DateTime? acknowledgedAt;

/// Create a copy of DelaySignal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DelaySignalCopyWith<_DelaySignal> get copyWith => __$DelaySignalCopyWithImpl<_DelaySignal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DelaySignalToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DelaySignal&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.escalationLevel, escalationLevel) || other.escalationLevel == escalationLevel)&&(identical(other.estimatedDelayMinutes, estimatedDelayMinutes) || other.estimatedDelayMinutes == estimatedDelayMinutes)&&(identical(other.isNotified, isNotified) || other.isNotified == isNotified)&&(identical(other.isAcknowledged, isAcknowledged) || other.isAcknowledged == isAcknowledged)&&(identical(other.acknowledgedBy, acknowledgedBy) || other.acknowledgedBy == acknowledgedBy)&&(identical(other.acknowledgedAt, acknowledgedAt) || other.acknowledgedAt == acknowledgedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,employeeId,occurredAt,reason,escalationLevel,estimatedDelayMinutes,isNotified,isAcknowledged,acknowledgedBy,acknowledgedAt);
}

@override
String toString() {
    return 'DelaySignal(id: $id, employeeId: $employeeId, occurredAt: $occurredAt, reason: $reason, escalationLevel: $escalationLevel, estimatedDelayMinutes: $estimatedDelayMinutes, isNotified: $isNotified, isAcknowledged: $isAcknowledged, acknowledgedBy: $acknowledgedBy, acknowledgedAt: $acknowledgedAt)';
}


}

/// @nodoc
abstract mixin class _$DelaySignalCopyWith<$Res> implements $DelaySignalCopyWith<$Res> {
  factory _$DelaySignalCopyWith(_DelaySignal value, $Res Function(_DelaySignal) _then) = __$DelaySignalCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, DateTime occurredAt, String reason, String escalationLevel, int estimatedDelayMinutes, bool isNotified, bool isAcknowledged, String? acknowledgedBy, DateTime? acknowledgedAt
});




}
/// @nodoc
class __$DelaySignalCopyWithImpl<$Res>
    implements _$DelaySignalCopyWith<$Res> {
  __$DelaySignalCopyWithImpl(this._self, this._then);

  final _DelaySignal _self;
  final $Res Function(_DelaySignal) _then;

/// Create a copy of DelaySignal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? occurredAt = null,Object? reason = null,Object? escalationLevel = null,Object? estimatedDelayMinutes = null,Object? isNotified = null,Object? isAcknowledged = null,Object? acknowledgedBy = freezed,Object? acknowledgedAt = freezed,}) {
  return _then(_DelaySignal(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,escalationLevel: null == escalationLevel ? _self.escalationLevel : escalationLevel // ignore: cast_nullable_to_non_nullable
as String,estimatedDelayMinutes: null == estimatedDelayMinutes ? _self.estimatedDelayMinutes : estimatedDelayMinutes // ignore: cast_nullable_to_non_nullable
as int,isNotified: null == isNotified ? _self.isNotified : isNotified // ignore: cast_nullable_to_non_nullable
as bool,isAcknowledged: null == isAcknowledged ? _self.isAcknowledged : isAcknowledged // ignore: cast_nullable_to_non_nullable
as bool,acknowledgedBy: freezed == acknowledgedBy ? _self.acknowledgedBy : acknowledgedBy // ignore: cast_nullable_to_non_nullable
as String?,acknowledgedAt: freezed == acknowledgedAt ? _self.acknowledgedAt : acknowledgedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$SendDelaySignalRequest {

 String get employeeId; String get reason; String get escalationLevel; int get estimatedDelayMinutes;
/// Create a copy of SendDelaySignalRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SendDelaySignalRequestCopyWith<SendDelaySignalRequest> get copyWith => _$SendDelaySignalRequestCopyWithImpl<SendDelaySignalRequest>(this as SendDelaySignalRequest, _$identity);

  /// Serializes this SendDelaySignalRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SendDelaySignalRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SendDelaySignalRequest&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.escalationLevel, _this.escalationLevel) || other.escalationLevel == _this.escalationLevel)&&(identical(other.estimatedDelayMinutes, _this.estimatedDelayMinutes) || other.estimatedDelayMinutes == _this.estimatedDelayMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SendDelaySignalRequest;
  return Object.hash(runtimeType,_this.employeeId,_this.reason,_this.escalationLevel,_this.estimatedDelayMinutes);
}

@override
String toString() {
  final _this = this as SendDelaySignalRequest;
  return 'SendDelaySignalRequest(employeeId: ${_this.employeeId}, reason: ${_this.reason}, escalationLevel: ${_this.escalationLevel}, estimatedDelayMinutes: ${_this.estimatedDelayMinutes})';
}


}

/// @nodoc
abstract mixin class $SendDelaySignalRequestCopyWith<$Res>  {
  factory $SendDelaySignalRequestCopyWith(SendDelaySignalRequest value, $Res Function(SendDelaySignalRequest) _then) = _$SendDelaySignalRequestCopyWithImpl;
@useResult
$Res call({
 String employeeId, String reason, String escalationLevel, int estimatedDelayMinutes
});




}
/// @nodoc
class _$SendDelaySignalRequestCopyWithImpl<$Res>
    implements $SendDelaySignalRequestCopyWith<$Res> {
  _$SendDelaySignalRequestCopyWithImpl(this._self, this._then);

  final SendDelaySignalRequest _self;
  final $Res Function(SendDelaySignalRequest) _then;

/// Create a copy of SendDelaySignalRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = null,Object? reason = null,Object? escalationLevel = null,Object? estimatedDelayMinutes = null,}) {
  return _then(SendDelaySignalRequest(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,escalationLevel: null == escalationLevel ? _self.escalationLevel : escalationLevel // ignore: cast_nullable_to_non_nullable
as String,estimatedDelayMinutes: null == estimatedDelayMinutes ? _self.estimatedDelayMinutes : estimatedDelayMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SendDelaySignalRequest].
extension SendDelaySignalRequestPatterns on SendDelaySignalRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SendDelaySignalRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SendDelaySignalRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SendDelaySignalRequest value)  $default,){
final _that = this;
switch (_that) {
case _SendDelaySignalRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SendDelaySignalRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SendDelaySignalRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String employeeId,  String reason,  String escalationLevel,  int estimatedDelayMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SendDelaySignalRequest() when $default != null:
return $default(_that.employeeId,_that.reason,_that.escalationLevel,_that.estimatedDelayMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String employeeId,  String reason,  String escalationLevel,  int estimatedDelayMinutes)  $default,) {final _that = this;
switch (_that) {
case _SendDelaySignalRequest():
return $default(_that.employeeId,_that.reason,_that.escalationLevel,_that.estimatedDelayMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String employeeId,  String reason,  String escalationLevel,  int estimatedDelayMinutes)?  $default,) {final _that = this;
switch (_that) {
case _SendDelaySignalRequest() when $default != null:
return $default(_that.employeeId,_that.reason,_that.escalationLevel,_that.estimatedDelayMinutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SendDelaySignalRequest implements SendDelaySignalRequest {
  const _SendDelaySignalRequest({required this.employeeId, required this.reason, required this.escalationLevel, required this.estimatedDelayMinutes});
  factory _SendDelaySignalRequest.fromJson(Map<String, dynamic> json) => _$SendDelaySignalRequestFromJson(json);

@override final  String employeeId;
@override final  String reason;
@override final  String escalationLevel;
@override final  int estimatedDelayMinutes;

/// Create a copy of SendDelaySignalRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendDelaySignalRequestCopyWith<_SendDelaySignalRequest> get copyWith => __$SendDelaySignalRequestCopyWithImpl<_SendDelaySignalRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SendDelaySignalRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendDelaySignalRequest&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.escalationLevel, escalationLevel) || other.escalationLevel == escalationLevel)&&(identical(other.estimatedDelayMinutes, estimatedDelayMinutes) || other.estimatedDelayMinutes == estimatedDelayMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,employeeId,reason,escalationLevel,estimatedDelayMinutes);
}

@override
String toString() {
    return 'SendDelaySignalRequest(employeeId: $employeeId, reason: $reason, escalationLevel: $escalationLevel, estimatedDelayMinutes: $estimatedDelayMinutes)';
}


}

/// @nodoc
abstract mixin class _$SendDelaySignalRequestCopyWith<$Res> implements $SendDelaySignalRequestCopyWith<$Res> {
  factory _$SendDelaySignalRequestCopyWith(_SendDelaySignalRequest value, $Res Function(_SendDelaySignalRequest) _then) = __$SendDelaySignalRequestCopyWithImpl;
@override @useResult
$Res call({
 String employeeId, String reason, String escalationLevel, int estimatedDelayMinutes
});




}
/// @nodoc
class __$SendDelaySignalRequestCopyWithImpl<$Res>
    implements _$SendDelaySignalRequestCopyWith<$Res> {
  __$SendDelaySignalRequestCopyWithImpl(this._self, this._then);

  final _SendDelaySignalRequest _self;
  final $Res Function(_SendDelaySignalRequest) _then;

/// Create a copy of SendDelaySignalRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = null,Object? reason = null,Object? escalationLevel = null,Object? estimatedDelayMinutes = null,}) {
  return _then(_SendDelaySignalRequest(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,escalationLevel: null == escalationLevel ? _self.escalationLevel : escalationLevel // ignore: cast_nullable_to_non_nullable
as String,estimatedDelayMinutes: null == estimatedDelayMinutes ? _self.estimatedDelayMinutes : estimatedDelayMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$DelaySignalHistory {

 String get employeeId; DateTime get periodStart; DateTime get periodEnd; int get totalSignals; int get lightSignals; int get mediumSignals; int get heavySignals; int get acknowledgedSignals;
/// Create a copy of DelaySignalHistory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DelaySignalHistoryCopyWith<DelaySignalHistory> get copyWith => _$DelaySignalHistoryCopyWithImpl<DelaySignalHistory>(this as DelaySignalHistory, _$identity);

  /// Serializes this DelaySignalHistory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DelaySignalHistory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DelaySignalHistory&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.periodStart, _this.periodStart) || other.periodStart == _this.periodStart)&&(identical(other.periodEnd, _this.periodEnd) || other.periodEnd == _this.periodEnd)&&(identical(other.totalSignals, _this.totalSignals) || other.totalSignals == _this.totalSignals)&&(identical(other.lightSignals, _this.lightSignals) || other.lightSignals == _this.lightSignals)&&(identical(other.mediumSignals, _this.mediumSignals) || other.mediumSignals == _this.mediumSignals)&&(identical(other.heavySignals, _this.heavySignals) || other.heavySignals == _this.heavySignals)&&(identical(other.acknowledgedSignals, _this.acknowledgedSignals) || other.acknowledgedSignals == _this.acknowledgedSignals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DelaySignalHistory;
  return Object.hash(runtimeType,_this.employeeId,_this.periodStart,_this.periodEnd,_this.totalSignals,_this.lightSignals,_this.mediumSignals,_this.heavySignals,_this.acknowledgedSignals);
}

@override
String toString() {
  final _this = this as DelaySignalHistory;
  return 'DelaySignalHistory(employeeId: ${_this.employeeId}, periodStart: ${_this.periodStart}, periodEnd: ${_this.periodEnd}, totalSignals: ${_this.totalSignals}, lightSignals: ${_this.lightSignals}, mediumSignals: ${_this.mediumSignals}, heavySignals: ${_this.heavySignals}, acknowledgedSignals: ${_this.acknowledgedSignals})';
}


}

/// @nodoc
abstract mixin class $DelaySignalHistoryCopyWith<$Res>  {
  factory $DelaySignalHistoryCopyWith(DelaySignalHistory value, $Res Function(DelaySignalHistory) _then) = _$DelaySignalHistoryCopyWithImpl;
@useResult
$Res call({
 String employeeId, DateTime periodStart, DateTime periodEnd, int totalSignals, int lightSignals, int mediumSignals, int heavySignals, int acknowledgedSignals
});




}
/// @nodoc
class _$DelaySignalHistoryCopyWithImpl<$Res>
    implements $DelaySignalHistoryCopyWith<$Res> {
  _$DelaySignalHistoryCopyWithImpl(this._self, this._then);

  final DelaySignalHistory _self;
  final $Res Function(DelaySignalHistory) _then;

/// Create a copy of DelaySignalHistory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = null,Object? periodStart = null,Object? periodEnd = null,Object? totalSignals = null,Object? lightSignals = null,Object? mediumSignals = null,Object? heavySignals = null,Object? acknowledgedSignals = null,}) {
  return _then(DelaySignalHistory(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as DateTime,totalSignals: null == totalSignals ? _self.totalSignals : totalSignals // ignore: cast_nullable_to_non_nullable
as int,lightSignals: null == lightSignals ? _self.lightSignals : lightSignals // ignore: cast_nullable_to_non_nullable
as int,mediumSignals: null == mediumSignals ? _self.mediumSignals : mediumSignals // ignore: cast_nullable_to_non_nullable
as int,heavySignals: null == heavySignals ? _self.heavySignals : heavySignals // ignore: cast_nullable_to_non_nullable
as int,acknowledgedSignals: null == acknowledgedSignals ? _self.acknowledgedSignals : acknowledgedSignals // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DelaySignalHistory].
extension DelaySignalHistoryPatterns on DelaySignalHistory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DelaySignalHistory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DelaySignalHistory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DelaySignalHistory value)  $default,){
final _that = this;
switch (_that) {
case _DelaySignalHistory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DelaySignalHistory value)?  $default,){
final _that = this;
switch (_that) {
case _DelaySignalHistory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String employeeId,  DateTime periodStart,  DateTime periodEnd,  int totalSignals,  int lightSignals,  int mediumSignals,  int heavySignals,  int acknowledgedSignals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DelaySignalHistory() when $default != null:
return $default(_that.employeeId,_that.periodStart,_that.periodEnd,_that.totalSignals,_that.lightSignals,_that.mediumSignals,_that.heavySignals,_that.acknowledgedSignals);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String employeeId,  DateTime periodStart,  DateTime periodEnd,  int totalSignals,  int lightSignals,  int mediumSignals,  int heavySignals,  int acknowledgedSignals)  $default,) {final _that = this;
switch (_that) {
case _DelaySignalHistory():
return $default(_that.employeeId,_that.periodStart,_that.periodEnd,_that.totalSignals,_that.lightSignals,_that.mediumSignals,_that.heavySignals,_that.acknowledgedSignals);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String employeeId,  DateTime periodStart,  DateTime periodEnd,  int totalSignals,  int lightSignals,  int mediumSignals,  int heavySignals,  int acknowledgedSignals)?  $default,) {final _that = this;
switch (_that) {
case _DelaySignalHistory() when $default != null:
return $default(_that.employeeId,_that.periodStart,_that.periodEnd,_that.totalSignals,_that.lightSignals,_that.mediumSignals,_that.heavySignals,_that.acknowledgedSignals);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DelaySignalHistory implements DelaySignalHistory {
  const _DelaySignalHistory({required this.employeeId, required this.periodStart, required this.periodEnd, required this.totalSignals, required this.lightSignals, required this.mediumSignals, required this.heavySignals, required this.acknowledgedSignals});
  factory _DelaySignalHistory.fromJson(Map<String, dynamic> json) => _$DelaySignalHistoryFromJson(json);

@override final  String employeeId;
@override final  DateTime periodStart;
@override final  DateTime periodEnd;
@override final  int totalSignals;
@override final  int lightSignals;
@override final  int mediumSignals;
@override final  int heavySignals;
@override final  int acknowledgedSignals;

/// Create a copy of DelaySignalHistory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DelaySignalHistoryCopyWith<_DelaySignalHistory> get copyWith => __$DelaySignalHistoryCopyWithImpl<_DelaySignalHistory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DelaySignalHistoryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DelaySignalHistory&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.periodEnd, periodEnd) || other.periodEnd == periodEnd)&&(identical(other.totalSignals, totalSignals) || other.totalSignals == totalSignals)&&(identical(other.lightSignals, lightSignals) || other.lightSignals == lightSignals)&&(identical(other.mediumSignals, mediumSignals) || other.mediumSignals == mediumSignals)&&(identical(other.heavySignals, heavySignals) || other.heavySignals == heavySignals)&&(identical(other.acknowledgedSignals, acknowledgedSignals) || other.acknowledgedSignals == acknowledgedSignals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,employeeId,periodStart,periodEnd,totalSignals,lightSignals,mediumSignals,heavySignals,acknowledgedSignals);
}

@override
String toString() {
    return 'DelaySignalHistory(employeeId: $employeeId, periodStart: $periodStart, periodEnd: $periodEnd, totalSignals: $totalSignals, lightSignals: $lightSignals, mediumSignals: $mediumSignals, heavySignals: $heavySignals, acknowledgedSignals: $acknowledgedSignals)';
}


}

/// @nodoc
abstract mixin class _$DelaySignalHistoryCopyWith<$Res> implements $DelaySignalHistoryCopyWith<$Res> {
  factory _$DelaySignalHistoryCopyWith(_DelaySignalHistory value, $Res Function(_DelaySignalHistory) _then) = __$DelaySignalHistoryCopyWithImpl;
@override @useResult
$Res call({
 String employeeId, DateTime periodStart, DateTime periodEnd, int totalSignals, int lightSignals, int mediumSignals, int heavySignals, int acknowledgedSignals
});




}
/// @nodoc
class __$DelaySignalHistoryCopyWithImpl<$Res>
    implements _$DelaySignalHistoryCopyWith<$Res> {
  __$DelaySignalHistoryCopyWithImpl(this._self, this._then);

  final _DelaySignalHistory _self;
  final $Res Function(_DelaySignalHistory) _then;

/// Create a copy of DelaySignalHistory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = null,Object? periodStart = null,Object? periodEnd = null,Object? totalSignals = null,Object? lightSignals = null,Object? mediumSignals = null,Object? heavySignals = null,Object? acknowledgedSignals = null,}) {
  return _then(_DelaySignalHistory(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as DateTime,totalSignals: null == totalSignals ? _self.totalSignals : totalSignals // ignore: cast_nullable_to_non_nullable
as int,lightSignals: null == lightSignals ? _self.lightSignals : lightSignals // ignore: cast_nullable_to_non_nullable
as int,mediumSignals: null == mediumSignals ? _self.mediumSignals : mediumSignals // ignore: cast_nullable_to_non_nullable
as int,heavySignals: null == heavySignals ? _self.heavySignals : heavySignals // ignore: cast_nullable_to_non_nullable
as int,acknowledgedSignals: null == acknowledgedSignals ? _self.acknowledgedSignals : acknowledgedSignals // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
