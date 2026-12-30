// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'schedule_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShiftSwapRequest {

 String get id; String get fromEmployeeId; String get toEmployeeId; String get shiftDate; String get fromShift; String get toShift; String get status; DateTime get createdAt; DateTime? get respondedAt; String? get reason;
/// Create a copy of ShiftSwapRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShiftSwapRequestCopyWith<ShiftSwapRequest> get copyWith => _$ShiftSwapRequestCopyWithImpl<ShiftSwapRequest>(this as ShiftSwapRequest, _$identity);

  /// Serializes this ShiftSwapRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShiftSwapRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShiftSwapRequest&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fromEmployeeId, _this.fromEmployeeId) || other.fromEmployeeId == _this.fromEmployeeId)&&(identical(other.toEmployeeId, _this.toEmployeeId) || other.toEmployeeId == _this.toEmployeeId)&&(identical(other.shiftDate, _this.shiftDate) || other.shiftDate == _this.shiftDate)&&(identical(other.fromShift, _this.fromShift) || other.fromShift == _this.fromShift)&&(identical(other.toShift, _this.toShift) || other.toShift == _this.toShift)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.respondedAt, _this.respondedAt) || other.respondedAt == _this.respondedAt)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShiftSwapRequest;
  return Object.hash(runtimeType,_this.id,_this.fromEmployeeId,_this.toEmployeeId,_this.shiftDate,_this.fromShift,_this.toShift,_this.status,_this.createdAt,_this.respondedAt,_this.reason);
}

@override
String toString() {
  final _this = this as ShiftSwapRequest;
  return 'ShiftSwapRequest(id: ${_this.id}, fromEmployeeId: ${_this.fromEmployeeId}, toEmployeeId: ${_this.toEmployeeId}, shiftDate: ${_this.shiftDate}, fromShift: ${_this.fromShift}, toShift: ${_this.toShift}, status: ${_this.status}, createdAt: ${_this.createdAt}, respondedAt: ${_this.respondedAt}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $ShiftSwapRequestCopyWith<$Res>  {
  factory $ShiftSwapRequestCopyWith(ShiftSwapRequest value, $Res Function(ShiftSwapRequest) _then) = _$ShiftSwapRequestCopyWithImpl;
@useResult
$Res call({
 String id, String fromEmployeeId, String toEmployeeId, String shiftDate, String fromShift, String toShift, String status, DateTime createdAt, DateTime? respondedAt, String? reason
});




}
/// @nodoc
class _$ShiftSwapRequestCopyWithImpl<$Res>
    implements $ShiftSwapRequestCopyWith<$Res> {
  _$ShiftSwapRequestCopyWithImpl(this._self, this._then);

  final ShiftSwapRequest _self;
  final $Res Function(ShiftSwapRequest) _then;

/// Create a copy of ShiftSwapRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fromEmployeeId = null,Object? toEmployeeId = null,Object? shiftDate = null,Object? fromShift = null,Object? toShift = null,Object? status = null,Object? createdAt = null,Object? respondedAt = freezed,Object? reason = freezed,}) {
  return _then(ShiftSwapRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fromEmployeeId: null == fromEmployeeId ? _self.fromEmployeeId : fromEmployeeId // ignore: cast_nullable_to_non_nullable
as String,toEmployeeId: null == toEmployeeId ? _self.toEmployeeId : toEmployeeId // ignore: cast_nullable_to_non_nullable
as String,shiftDate: null == shiftDate ? _self.shiftDate : shiftDate // ignore: cast_nullable_to_non_nullable
as String,fromShift: null == fromShift ? _self.fromShift : fromShift // ignore: cast_nullable_to_non_nullable
as String,toShift: null == toShift ? _self.toShift : toShift // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,respondedAt: freezed == respondedAt ? _self.respondedAt : respondedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ShiftSwapRequest].
extension ShiftSwapRequestPatterns on ShiftSwapRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShiftSwapRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShiftSwapRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShiftSwapRequest value)  $default,){
final _that = this;
switch (_that) {
case _ShiftSwapRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShiftSwapRequest value)?  $default,){
final _that = this;
switch (_that) {
case _ShiftSwapRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String fromEmployeeId,  String toEmployeeId,  String shiftDate,  String fromShift,  String toShift,  String status,  DateTime createdAt,  DateTime? respondedAt,  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShiftSwapRequest() when $default != null:
return $default(_that.id,_that.fromEmployeeId,_that.toEmployeeId,_that.shiftDate,_that.fromShift,_that.toShift,_that.status,_that.createdAt,_that.respondedAt,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String fromEmployeeId,  String toEmployeeId,  String shiftDate,  String fromShift,  String toShift,  String status,  DateTime createdAt,  DateTime? respondedAt,  String? reason)  $default,) {final _that = this;
switch (_that) {
case _ShiftSwapRequest():
return $default(_that.id,_that.fromEmployeeId,_that.toEmployeeId,_that.shiftDate,_that.fromShift,_that.toShift,_that.status,_that.createdAt,_that.respondedAt,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String fromEmployeeId,  String toEmployeeId,  String shiftDate,  String fromShift,  String toShift,  String status,  DateTime createdAt,  DateTime? respondedAt,  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _ShiftSwapRequest() when $default != null:
return $default(_that.id,_that.fromEmployeeId,_that.toEmployeeId,_that.shiftDate,_that.fromShift,_that.toShift,_that.status,_that.createdAt,_that.respondedAt,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShiftSwapRequest implements ShiftSwapRequest {
  const _ShiftSwapRequest({required this.id, required this.fromEmployeeId, required this.toEmployeeId, required this.shiftDate, required this.fromShift, required this.toShift, required this.status, required this.createdAt, required this.respondedAt, required this.reason});
  factory _ShiftSwapRequest.fromJson(Map<String, dynamic> json) => _$ShiftSwapRequestFromJson(json);

@override final  String id;
@override final  String fromEmployeeId;
@override final  String toEmployeeId;
@override final  String shiftDate;
@override final  String fromShift;
@override final  String toShift;
@override final  String status;
@override final  DateTime createdAt;
@override final  DateTime? respondedAt;
@override final  String? reason;

/// Create a copy of ShiftSwapRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShiftSwapRequestCopyWith<_ShiftSwapRequest> get copyWith => __$ShiftSwapRequestCopyWithImpl<_ShiftSwapRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShiftSwapRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShiftSwapRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.fromEmployeeId, fromEmployeeId) || other.fromEmployeeId == fromEmployeeId)&&(identical(other.toEmployeeId, toEmployeeId) || other.toEmployeeId == toEmployeeId)&&(identical(other.shiftDate, shiftDate) || other.shiftDate == shiftDate)&&(identical(other.fromShift, fromShift) || other.fromShift == fromShift)&&(identical(other.toShift, toShift) || other.toShift == toShift)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.respondedAt, respondedAt) || other.respondedAt == respondedAt)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,fromEmployeeId,toEmployeeId,shiftDate,fromShift,toShift,status,createdAt,respondedAt,reason);
}

@override
String toString() {
    return 'ShiftSwapRequest(id: $id, fromEmployeeId: $fromEmployeeId, toEmployeeId: $toEmployeeId, shiftDate: $shiftDate, fromShift: $fromShift, toShift: $toShift, status: $status, createdAt: $createdAt, respondedAt: $respondedAt, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$ShiftSwapRequestCopyWith<$Res> implements $ShiftSwapRequestCopyWith<$Res> {
  factory _$ShiftSwapRequestCopyWith(_ShiftSwapRequest value, $Res Function(_ShiftSwapRequest) _then) = __$ShiftSwapRequestCopyWithImpl;
@override @useResult
$Res call({
 String id, String fromEmployeeId, String toEmployeeId, String shiftDate, String fromShift, String toShift, String status, DateTime createdAt, DateTime? respondedAt, String? reason
});




}
/// @nodoc
class __$ShiftSwapRequestCopyWithImpl<$Res>
    implements _$ShiftSwapRequestCopyWith<$Res> {
  __$ShiftSwapRequestCopyWithImpl(this._self, this._then);

  final _ShiftSwapRequest _self;
  final $Res Function(_ShiftSwapRequest) _then;

/// Create a copy of ShiftSwapRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fromEmployeeId = null,Object? toEmployeeId = null,Object? shiftDate = null,Object? fromShift = null,Object? toShift = null,Object? status = null,Object? createdAt = null,Object? respondedAt = freezed,Object? reason = freezed,}) {
  return _then(_ShiftSwapRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fromEmployeeId: null == fromEmployeeId ? _self.fromEmployeeId : fromEmployeeId // ignore: cast_nullable_to_non_nullable
as String,toEmployeeId: null == toEmployeeId ? _self.toEmployeeId : toEmployeeId // ignore: cast_nullable_to_non_nullable
as String,shiftDate: null == shiftDate ? _self.shiftDate : shiftDate // ignore: cast_nullable_to_non_nullable
as String,fromShift: null == fromShift ? _self.fromShift : fromShift // ignore: cast_nullable_to_non_nullable
as String,toShift: null == toShift ? _self.toShift : toShift // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,respondedAt: freezed == respondedAt ? _self.respondedAt : respondedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CreateShiftSwapRequest {

 String get toEmployeeId; String get shiftDate; String get fromShift; String get toShift; String get reason;
/// Create a copy of CreateShiftSwapRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateShiftSwapRequestCopyWith<CreateShiftSwapRequest> get copyWith => _$CreateShiftSwapRequestCopyWithImpl<CreateShiftSwapRequest>(this as CreateShiftSwapRequest, _$identity);

  /// Serializes this CreateShiftSwapRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateShiftSwapRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateShiftSwapRequest&&(identical(other.toEmployeeId, _this.toEmployeeId) || other.toEmployeeId == _this.toEmployeeId)&&(identical(other.shiftDate, _this.shiftDate) || other.shiftDate == _this.shiftDate)&&(identical(other.fromShift, _this.fromShift) || other.fromShift == _this.fromShift)&&(identical(other.toShift, _this.toShift) || other.toShift == _this.toShift)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateShiftSwapRequest;
  return Object.hash(runtimeType,_this.toEmployeeId,_this.shiftDate,_this.fromShift,_this.toShift,_this.reason);
}

@override
String toString() {
  final _this = this as CreateShiftSwapRequest;
  return 'CreateShiftSwapRequest(toEmployeeId: ${_this.toEmployeeId}, shiftDate: ${_this.shiftDate}, fromShift: ${_this.fromShift}, toShift: ${_this.toShift}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $CreateShiftSwapRequestCopyWith<$Res>  {
  factory $CreateShiftSwapRequestCopyWith(CreateShiftSwapRequest value, $Res Function(CreateShiftSwapRequest) _then) = _$CreateShiftSwapRequestCopyWithImpl;
@useResult
$Res call({
 String toEmployeeId, String shiftDate, String fromShift, String toShift, String reason
});




}
/// @nodoc
class _$CreateShiftSwapRequestCopyWithImpl<$Res>
    implements $CreateShiftSwapRequestCopyWith<$Res> {
  _$CreateShiftSwapRequestCopyWithImpl(this._self, this._then);

  final CreateShiftSwapRequest _self;
  final $Res Function(CreateShiftSwapRequest) _then;

/// Create a copy of CreateShiftSwapRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? toEmployeeId = null,Object? shiftDate = null,Object? fromShift = null,Object? toShift = null,Object? reason = null,}) {
  return _then(CreateShiftSwapRequest(
toEmployeeId: null == toEmployeeId ? _self.toEmployeeId : toEmployeeId // ignore: cast_nullable_to_non_nullable
as String,shiftDate: null == shiftDate ? _self.shiftDate : shiftDate // ignore: cast_nullable_to_non_nullable
as String,fromShift: null == fromShift ? _self.fromShift : fromShift // ignore: cast_nullable_to_non_nullable
as String,toShift: null == toShift ? _self.toShift : toShift // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateShiftSwapRequest].
extension CreateShiftSwapRequestPatterns on CreateShiftSwapRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateShiftSwapRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateShiftSwapRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateShiftSwapRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateShiftSwapRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateShiftSwapRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateShiftSwapRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String toEmployeeId,  String shiftDate,  String fromShift,  String toShift,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateShiftSwapRequest() when $default != null:
return $default(_that.toEmployeeId,_that.shiftDate,_that.fromShift,_that.toShift,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String toEmployeeId,  String shiftDate,  String fromShift,  String toShift,  String reason)  $default,) {final _that = this;
switch (_that) {
case _CreateShiftSwapRequest():
return $default(_that.toEmployeeId,_that.shiftDate,_that.fromShift,_that.toShift,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String toEmployeeId,  String shiftDate,  String fromShift,  String toShift,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _CreateShiftSwapRequest() when $default != null:
return $default(_that.toEmployeeId,_that.shiftDate,_that.fromShift,_that.toShift,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateShiftSwapRequest implements CreateShiftSwapRequest {
  const _CreateShiftSwapRequest({required this.toEmployeeId, required this.shiftDate, required this.fromShift, required this.toShift, required this.reason});
  factory _CreateShiftSwapRequest.fromJson(Map<String, dynamic> json) => _$CreateShiftSwapRequestFromJson(json);

@override final  String toEmployeeId;
@override final  String shiftDate;
@override final  String fromShift;
@override final  String toShift;
@override final  String reason;

/// Create a copy of CreateShiftSwapRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateShiftSwapRequestCopyWith<_CreateShiftSwapRequest> get copyWith => __$CreateShiftSwapRequestCopyWithImpl<_CreateShiftSwapRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateShiftSwapRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateShiftSwapRequest&&(identical(other.toEmployeeId, toEmployeeId) || other.toEmployeeId == toEmployeeId)&&(identical(other.shiftDate, shiftDate) || other.shiftDate == shiftDate)&&(identical(other.fromShift, fromShift) || other.fromShift == fromShift)&&(identical(other.toShift, toShift) || other.toShift == toShift)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,toEmployeeId,shiftDate,fromShift,toShift,reason);
}

@override
String toString() {
    return 'CreateShiftSwapRequest(toEmployeeId: $toEmployeeId, shiftDate: $shiftDate, fromShift: $fromShift, toShift: $toShift, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$CreateShiftSwapRequestCopyWith<$Res> implements $CreateShiftSwapRequestCopyWith<$Res> {
  factory _$CreateShiftSwapRequestCopyWith(_CreateShiftSwapRequest value, $Res Function(_CreateShiftSwapRequest) _then) = __$CreateShiftSwapRequestCopyWithImpl;
@override @useResult
$Res call({
 String toEmployeeId, String shiftDate, String fromShift, String toShift, String reason
});




}
/// @nodoc
class __$CreateShiftSwapRequestCopyWithImpl<$Res>
    implements _$CreateShiftSwapRequestCopyWith<$Res> {
  __$CreateShiftSwapRequestCopyWithImpl(this._self, this._then);

  final _CreateShiftSwapRequest _self;
  final $Res Function(_CreateShiftSwapRequest) _then;

/// Create a copy of CreateShiftSwapRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? toEmployeeId = null,Object? shiftDate = null,Object? fromShift = null,Object? toShift = null,Object? reason = null,}) {
  return _then(_CreateShiftSwapRequest(
toEmployeeId: null == toEmployeeId ? _self.toEmployeeId : toEmployeeId // ignore: cast_nullable_to_non_nullable
as String,shiftDate: null == shiftDate ? _self.shiftDate : shiftDate // ignore: cast_nullable_to_non_nullable
as String,fromShift: null == fromShift ? _self.fromShift : fromShift // ignore: cast_nullable_to_non_nullable
as String,toShift: null == toShift ? _self.toShift : toShift // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BalanceSimulation {

 String get employeeId; int get overtimeBalanceMinutes; int get timeOffBalanceMinutes; int get projectedOvertimeMinutes; int get projectedTimeOffMinutes; bool get canTakeAdditionalShift;
/// Create a copy of BalanceSimulation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BalanceSimulationCopyWith<BalanceSimulation> get copyWith => _$BalanceSimulationCopyWithImpl<BalanceSimulation>(this as BalanceSimulation, _$identity);

  /// Serializes this BalanceSimulation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BalanceSimulation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BalanceSimulation&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.overtimeBalanceMinutes, _this.overtimeBalanceMinutes) || other.overtimeBalanceMinutes == _this.overtimeBalanceMinutes)&&(identical(other.timeOffBalanceMinutes, _this.timeOffBalanceMinutes) || other.timeOffBalanceMinutes == _this.timeOffBalanceMinutes)&&(identical(other.projectedOvertimeMinutes, _this.projectedOvertimeMinutes) || other.projectedOvertimeMinutes == _this.projectedOvertimeMinutes)&&(identical(other.projectedTimeOffMinutes, _this.projectedTimeOffMinutes) || other.projectedTimeOffMinutes == _this.projectedTimeOffMinutes)&&(identical(other.canTakeAdditionalShift, _this.canTakeAdditionalShift) || other.canTakeAdditionalShift == _this.canTakeAdditionalShift));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BalanceSimulation;
  return Object.hash(runtimeType,_this.employeeId,_this.overtimeBalanceMinutes,_this.timeOffBalanceMinutes,_this.projectedOvertimeMinutes,_this.projectedTimeOffMinutes,_this.canTakeAdditionalShift);
}

@override
String toString() {
  final _this = this as BalanceSimulation;
  return 'BalanceSimulation(employeeId: ${_this.employeeId}, overtimeBalanceMinutes: ${_this.overtimeBalanceMinutes}, timeOffBalanceMinutes: ${_this.timeOffBalanceMinutes}, projectedOvertimeMinutes: ${_this.projectedOvertimeMinutes}, projectedTimeOffMinutes: ${_this.projectedTimeOffMinutes}, canTakeAdditionalShift: ${_this.canTakeAdditionalShift})';
}


}

/// @nodoc
abstract mixin class $BalanceSimulationCopyWith<$Res>  {
  factory $BalanceSimulationCopyWith(BalanceSimulation value, $Res Function(BalanceSimulation) _then) = _$BalanceSimulationCopyWithImpl;
@useResult
$Res call({
 String employeeId, int overtimeBalanceMinutes, int timeOffBalanceMinutes, int projectedOvertimeMinutes, int projectedTimeOffMinutes, bool canTakeAdditionalShift
});




}
/// @nodoc
class _$BalanceSimulationCopyWithImpl<$Res>
    implements $BalanceSimulationCopyWith<$Res> {
  _$BalanceSimulationCopyWithImpl(this._self, this._then);

  final BalanceSimulation _self;
  final $Res Function(BalanceSimulation) _then;

/// Create a copy of BalanceSimulation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = null,Object? overtimeBalanceMinutes = null,Object? timeOffBalanceMinutes = null,Object? projectedOvertimeMinutes = null,Object? projectedTimeOffMinutes = null,Object? canTakeAdditionalShift = null,}) {
  return _then(BalanceSimulation(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,overtimeBalanceMinutes: null == overtimeBalanceMinutes ? _self.overtimeBalanceMinutes : overtimeBalanceMinutes // ignore: cast_nullable_to_non_nullable
as int,timeOffBalanceMinutes: null == timeOffBalanceMinutes ? _self.timeOffBalanceMinutes : timeOffBalanceMinutes // ignore: cast_nullable_to_non_nullable
as int,projectedOvertimeMinutes: null == projectedOvertimeMinutes ? _self.projectedOvertimeMinutes : projectedOvertimeMinutes // ignore: cast_nullable_to_non_nullable
as int,projectedTimeOffMinutes: null == projectedTimeOffMinutes ? _self.projectedTimeOffMinutes : projectedTimeOffMinutes // ignore: cast_nullable_to_non_nullable
as int,canTakeAdditionalShift: null == canTakeAdditionalShift ? _self.canTakeAdditionalShift : canTakeAdditionalShift // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [BalanceSimulation].
extension BalanceSimulationPatterns on BalanceSimulation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BalanceSimulation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BalanceSimulation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BalanceSimulation value)  $default,){
final _that = this;
switch (_that) {
case _BalanceSimulation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BalanceSimulation value)?  $default,){
final _that = this;
switch (_that) {
case _BalanceSimulation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String employeeId,  int overtimeBalanceMinutes,  int timeOffBalanceMinutes,  int projectedOvertimeMinutes,  int projectedTimeOffMinutes,  bool canTakeAdditionalShift)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BalanceSimulation() when $default != null:
return $default(_that.employeeId,_that.overtimeBalanceMinutes,_that.timeOffBalanceMinutes,_that.projectedOvertimeMinutes,_that.projectedTimeOffMinutes,_that.canTakeAdditionalShift);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String employeeId,  int overtimeBalanceMinutes,  int timeOffBalanceMinutes,  int projectedOvertimeMinutes,  int projectedTimeOffMinutes,  bool canTakeAdditionalShift)  $default,) {final _that = this;
switch (_that) {
case _BalanceSimulation():
return $default(_that.employeeId,_that.overtimeBalanceMinutes,_that.timeOffBalanceMinutes,_that.projectedOvertimeMinutes,_that.projectedTimeOffMinutes,_that.canTakeAdditionalShift);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String employeeId,  int overtimeBalanceMinutes,  int timeOffBalanceMinutes,  int projectedOvertimeMinutes,  int projectedTimeOffMinutes,  bool canTakeAdditionalShift)?  $default,) {final _that = this;
switch (_that) {
case _BalanceSimulation() when $default != null:
return $default(_that.employeeId,_that.overtimeBalanceMinutes,_that.timeOffBalanceMinutes,_that.projectedOvertimeMinutes,_that.projectedTimeOffMinutes,_that.canTakeAdditionalShift);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BalanceSimulation implements BalanceSimulation {
  const _BalanceSimulation({required this.employeeId, required this.overtimeBalanceMinutes, required this.timeOffBalanceMinutes, required this.projectedOvertimeMinutes, required this.projectedTimeOffMinutes, required this.canTakeAdditionalShift});
  factory _BalanceSimulation.fromJson(Map<String, dynamic> json) => _$BalanceSimulationFromJson(json);

@override final  String employeeId;
@override final  int overtimeBalanceMinutes;
@override final  int timeOffBalanceMinutes;
@override final  int projectedOvertimeMinutes;
@override final  int projectedTimeOffMinutes;
@override final  bool canTakeAdditionalShift;

/// Create a copy of BalanceSimulation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BalanceSimulationCopyWith<_BalanceSimulation> get copyWith => __$BalanceSimulationCopyWithImpl<_BalanceSimulation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BalanceSimulationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BalanceSimulation&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.overtimeBalanceMinutes, overtimeBalanceMinutes) || other.overtimeBalanceMinutes == overtimeBalanceMinutes)&&(identical(other.timeOffBalanceMinutes, timeOffBalanceMinutes) || other.timeOffBalanceMinutes == timeOffBalanceMinutes)&&(identical(other.projectedOvertimeMinutes, projectedOvertimeMinutes) || other.projectedOvertimeMinutes == projectedOvertimeMinutes)&&(identical(other.projectedTimeOffMinutes, projectedTimeOffMinutes) || other.projectedTimeOffMinutes == projectedTimeOffMinutes)&&(identical(other.canTakeAdditionalShift, canTakeAdditionalShift) || other.canTakeAdditionalShift == canTakeAdditionalShift));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,employeeId,overtimeBalanceMinutes,timeOffBalanceMinutes,projectedOvertimeMinutes,projectedTimeOffMinutes,canTakeAdditionalShift);
}

@override
String toString() {
    return 'BalanceSimulation(employeeId: $employeeId, overtimeBalanceMinutes: $overtimeBalanceMinutes, timeOffBalanceMinutes: $timeOffBalanceMinutes, projectedOvertimeMinutes: $projectedOvertimeMinutes, projectedTimeOffMinutes: $projectedTimeOffMinutes, canTakeAdditionalShift: $canTakeAdditionalShift)';
}


}

/// @nodoc
abstract mixin class _$BalanceSimulationCopyWith<$Res> implements $BalanceSimulationCopyWith<$Res> {
  factory _$BalanceSimulationCopyWith(_BalanceSimulation value, $Res Function(_BalanceSimulation) _then) = __$BalanceSimulationCopyWithImpl;
@override @useResult
$Res call({
 String employeeId, int overtimeBalanceMinutes, int timeOffBalanceMinutes, int projectedOvertimeMinutes, int projectedTimeOffMinutes, bool canTakeAdditionalShift
});




}
/// @nodoc
class __$BalanceSimulationCopyWithImpl<$Res>
    implements _$BalanceSimulationCopyWith<$Res> {
  __$BalanceSimulationCopyWithImpl(this._self, this._then);

  final _BalanceSimulation _self;
  final $Res Function(_BalanceSimulation) _then;

/// Create a copy of BalanceSimulation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = null,Object? overtimeBalanceMinutes = null,Object? timeOffBalanceMinutes = null,Object? projectedOvertimeMinutes = null,Object? projectedTimeOffMinutes = null,Object? canTakeAdditionalShift = null,}) {
  return _then(_BalanceSimulation(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,overtimeBalanceMinutes: null == overtimeBalanceMinutes ? _self.overtimeBalanceMinutes : overtimeBalanceMinutes // ignore: cast_nullable_to_non_nullable
as int,timeOffBalanceMinutes: null == timeOffBalanceMinutes ? _self.timeOffBalanceMinutes : timeOffBalanceMinutes // ignore: cast_nullable_to_non_nullable
as int,projectedOvertimeMinutes: null == projectedOvertimeMinutes ? _self.projectedOvertimeMinutes : projectedOvertimeMinutes // ignore: cast_nullable_to_non_nullable
as int,projectedTimeOffMinutes: null == projectedTimeOffMinutes ? _self.projectedTimeOffMinutes : projectedTimeOffMinutes // ignore: cast_nullable_to_non_nullable
as int,canTakeAdditionalShift: null == canTakeAdditionalShift ? _self.canTakeAdditionalShift : canTakeAdditionalShift // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$CognitiveLoadWarning {

 String get id; String get employeeId; DateTime get detectedAt; String get level; int get meetingDensityScore; int get cognitiveLoadScore; List<String> get recommendations;
/// Create a copy of CognitiveLoadWarning
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CognitiveLoadWarningCopyWith<CognitiveLoadWarning> get copyWith => _$CognitiveLoadWarningCopyWithImpl<CognitiveLoadWarning>(this as CognitiveLoadWarning, _$identity);

  /// Serializes this CognitiveLoadWarning to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CognitiveLoadWarning;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CognitiveLoadWarning&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.detectedAt, _this.detectedAt) || other.detectedAt == _this.detectedAt)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.meetingDensityScore, _this.meetingDensityScore) || other.meetingDensityScore == _this.meetingDensityScore)&&(identical(other.cognitiveLoadScore, _this.cognitiveLoadScore) || other.cognitiveLoadScore == _this.cognitiveLoadScore)&&const DeepCollectionEquality().equals(other.recommendations, _this.recommendations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CognitiveLoadWarning;
  return Object.hash(runtimeType,_this.id,_this.employeeId,_this.detectedAt,_this.level,_this.meetingDensityScore,_this.cognitiveLoadScore,const DeepCollectionEquality().hash(_this.recommendations));
}

@override
String toString() {
  final _this = this as CognitiveLoadWarning;
  return 'CognitiveLoadWarning(id: ${_this.id}, employeeId: ${_this.employeeId}, detectedAt: ${_this.detectedAt}, level: ${_this.level}, meetingDensityScore: ${_this.meetingDensityScore}, cognitiveLoadScore: ${_this.cognitiveLoadScore}, recommendations: ${_this.recommendations})';
}


}

/// @nodoc
abstract mixin class $CognitiveLoadWarningCopyWith<$Res>  {
  factory $CognitiveLoadWarningCopyWith(CognitiveLoadWarning value, $Res Function(CognitiveLoadWarning) _then) = _$CognitiveLoadWarningCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, DateTime detectedAt, String level, int meetingDensityScore, int cognitiveLoadScore, List<String> recommendations
});




}
/// @nodoc
class _$CognitiveLoadWarningCopyWithImpl<$Res>
    implements $CognitiveLoadWarningCopyWith<$Res> {
  _$CognitiveLoadWarningCopyWithImpl(this._self, this._then);

  final CognitiveLoadWarning _self;
  final $Res Function(CognitiveLoadWarning) _then;

/// Create a copy of CognitiveLoadWarning
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? detectedAt = null,Object? level = null,Object? meetingDensityScore = null,Object? cognitiveLoadScore = null,Object? recommendations = null,}) {
  return _then(CognitiveLoadWarning(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,detectedAt: null == detectedAt ? _self.detectedAt : detectedAt // ignore: cast_nullable_to_non_nullable
as DateTime,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,meetingDensityScore: null == meetingDensityScore ? _self.meetingDensityScore : meetingDensityScore // ignore: cast_nullable_to_non_nullable
as int,cognitiveLoadScore: null == cognitiveLoadScore ? _self.cognitiveLoadScore : cognitiveLoadScore // ignore: cast_nullable_to_non_nullable
as int,recommendations: null == recommendations ? _self.recommendations : recommendations // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CognitiveLoadWarning].
extension CognitiveLoadWarningPatterns on CognitiveLoadWarning {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CognitiveLoadWarning value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CognitiveLoadWarning() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CognitiveLoadWarning value)  $default,){
final _that = this;
switch (_that) {
case _CognitiveLoadWarning():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CognitiveLoadWarning value)?  $default,){
final _that = this;
switch (_that) {
case _CognitiveLoadWarning() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime detectedAt,  String level,  int meetingDensityScore,  int cognitiveLoadScore,  List<String> recommendations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CognitiveLoadWarning() when $default != null:
return $default(_that.id,_that.employeeId,_that.detectedAt,_that.level,_that.meetingDensityScore,_that.cognitiveLoadScore,_that.recommendations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime detectedAt,  String level,  int meetingDensityScore,  int cognitiveLoadScore,  List<String> recommendations)  $default,) {final _that = this;
switch (_that) {
case _CognitiveLoadWarning():
return $default(_that.id,_that.employeeId,_that.detectedAt,_that.level,_that.meetingDensityScore,_that.cognitiveLoadScore,_that.recommendations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  DateTime detectedAt,  String level,  int meetingDensityScore,  int cognitiveLoadScore,  List<String> recommendations)?  $default,) {final _that = this;
switch (_that) {
case _CognitiveLoadWarning() when $default != null:
return $default(_that.id,_that.employeeId,_that.detectedAt,_that.level,_that.meetingDensityScore,_that.cognitiveLoadScore,_that.recommendations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CognitiveLoadWarning implements CognitiveLoadWarning {
  const _CognitiveLoadWarning({required this.id, required this.employeeId, required this.detectedAt, required this.level, required this.meetingDensityScore, required this.cognitiveLoadScore, required  List<String> recommendations}): _recommendations = recommendations;
  factory _CognitiveLoadWarning.fromJson(Map<String, dynamic> json) => _$CognitiveLoadWarningFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  DateTime detectedAt;
@override final  String level;
@override final  int meetingDensityScore;
@override final  int cognitiveLoadScore;
 final  List<String> _recommendations;
@override List<String> get recommendations {
  if (_recommendations is EqualUnmodifiableListView) return _recommendations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recommendations);
}


/// Create a copy of CognitiveLoadWarning
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CognitiveLoadWarningCopyWith<_CognitiveLoadWarning> get copyWith => __$CognitiveLoadWarningCopyWithImpl<_CognitiveLoadWarning>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CognitiveLoadWarningToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CognitiveLoadWarning&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.detectedAt, detectedAt) || other.detectedAt == detectedAt)&&(identical(other.level, level) || other.level == level)&&(identical(other.meetingDensityScore, meetingDensityScore) || other.meetingDensityScore == meetingDensityScore)&&(identical(other.cognitiveLoadScore, cognitiveLoadScore) || other.cognitiveLoadScore == cognitiveLoadScore)&&const DeepCollectionEquality().equals(other.recommendations, _recommendations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,employeeId,detectedAt,level,meetingDensityScore,cognitiveLoadScore,const DeepCollectionEquality().hash(_recommendations));
}

@override
String toString() {
    return 'CognitiveLoadWarning(id: $id, employeeId: $employeeId, detectedAt: $detectedAt, level: $level, meetingDensityScore: $meetingDensityScore, cognitiveLoadScore: $cognitiveLoadScore, recommendations: $recommendations)';
}


}

/// @nodoc
abstract mixin class _$CognitiveLoadWarningCopyWith<$Res> implements $CognitiveLoadWarningCopyWith<$Res> {
  factory _$CognitiveLoadWarningCopyWith(_CognitiveLoadWarning value, $Res Function(_CognitiveLoadWarning) _then) = __$CognitiveLoadWarningCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, DateTime detectedAt, String level, int meetingDensityScore, int cognitiveLoadScore, List<String> recommendations
});




}
/// @nodoc
class __$CognitiveLoadWarningCopyWithImpl<$Res>
    implements _$CognitiveLoadWarningCopyWith<$Res> {
  __$CognitiveLoadWarningCopyWithImpl(this._self, this._then);

  final _CognitiveLoadWarning _self;
  final $Res Function(_CognitiveLoadWarning) _then;

/// Create a copy of CognitiveLoadWarning
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? detectedAt = null,Object? level = null,Object? meetingDensityScore = null,Object? cognitiveLoadScore = null,Object? recommendations = null,}) {
  return _then(_CognitiveLoadWarning(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,detectedAt: null == detectedAt ? _self.detectedAt : detectedAt // ignore: cast_nullable_to_non_nullable
as DateTime,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,meetingDensityScore: null == meetingDensityScore ? _self.meetingDensityScore : meetingDensityScore // ignore: cast_nullable_to_non_nullable
as int,cognitiveLoadScore: null == cognitiveLoadScore ? _self.cognitiveLoadScore : cognitiveLoadScore // ignore: cast_nullable_to_non_nullable
as int,recommendations: null == recommendations ? _self._recommendations : recommendations // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
