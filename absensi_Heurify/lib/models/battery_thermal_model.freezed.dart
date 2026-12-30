// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'battery_thermal_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BatteryThermalStatus {

 String get id; String get employeeId; int get batteryLevelPercent; bool get isCharging; double get temperatureCelsius; String get thermalState; bool get isPowerSaveMode; DateTime get checkedAt; List<String> get recommendations;
/// Create a copy of BatteryThermalStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatteryThermalStatusCopyWith<BatteryThermalStatus> get copyWith => _$BatteryThermalStatusCopyWithImpl<BatteryThermalStatus>(this as BatteryThermalStatus, _$identity);

  /// Serializes this BatteryThermalStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BatteryThermalStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatteryThermalStatus&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.batteryLevelPercent, _this.batteryLevelPercent) || other.batteryLevelPercent == _this.batteryLevelPercent)&&(identical(other.isCharging, _this.isCharging) || other.isCharging == _this.isCharging)&&(identical(other.temperatureCelsius, _this.temperatureCelsius) || other.temperatureCelsius == _this.temperatureCelsius)&&(identical(other.thermalState, _this.thermalState) || other.thermalState == _this.thermalState)&&(identical(other.isPowerSaveMode, _this.isPowerSaveMode) || other.isPowerSaveMode == _this.isPowerSaveMode)&&(identical(other.checkedAt, _this.checkedAt) || other.checkedAt == _this.checkedAt)&&const DeepCollectionEquality().equals(other.recommendations, _this.recommendations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BatteryThermalStatus;
  return Object.hash(runtimeType,_this.id,_this.employeeId,_this.batteryLevelPercent,_this.isCharging,_this.temperatureCelsius,_this.thermalState,_this.isPowerSaveMode,_this.checkedAt,const DeepCollectionEquality().hash(_this.recommendations));
}

@override
String toString() {
  final _this = this as BatteryThermalStatus;
  return 'BatteryThermalStatus(id: ${_this.id}, employeeId: ${_this.employeeId}, batteryLevelPercent: ${_this.batteryLevelPercent}, isCharging: ${_this.isCharging}, temperatureCelsius: ${_this.temperatureCelsius}, thermalState: ${_this.thermalState}, isPowerSaveMode: ${_this.isPowerSaveMode}, checkedAt: ${_this.checkedAt}, recommendations: ${_this.recommendations})';
}


}

/// @nodoc
abstract mixin class $BatteryThermalStatusCopyWith<$Res>  {
  factory $BatteryThermalStatusCopyWith(BatteryThermalStatus value, $Res Function(BatteryThermalStatus) _then) = _$BatteryThermalStatusCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, int batteryLevelPercent, bool isCharging, double temperatureCelsius, String thermalState, bool isPowerSaveMode, DateTime checkedAt, List<String> recommendations
});




}
/// @nodoc
class _$BatteryThermalStatusCopyWithImpl<$Res>
    implements $BatteryThermalStatusCopyWith<$Res> {
  _$BatteryThermalStatusCopyWithImpl(this._self, this._then);

  final BatteryThermalStatus _self;
  final $Res Function(BatteryThermalStatus) _then;

/// Create a copy of BatteryThermalStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? batteryLevelPercent = null,Object? isCharging = null,Object? temperatureCelsius = null,Object? thermalState = null,Object? isPowerSaveMode = null,Object? checkedAt = null,Object? recommendations = null,}) {
  return _then(BatteryThermalStatus(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,batteryLevelPercent: null == batteryLevelPercent ? _self.batteryLevelPercent : batteryLevelPercent // ignore: cast_nullable_to_non_nullable
as int,isCharging: null == isCharging ? _self.isCharging : isCharging // ignore: cast_nullable_to_non_nullable
as bool,temperatureCelsius: null == temperatureCelsius ? _self.temperatureCelsius : temperatureCelsius // ignore: cast_nullable_to_non_nullable
as double,thermalState: null == thermalState ? _self.thermalState : thermalState // ignore: cast_nullable_to_non_nullable
as String,isPowerSaveMode: null == isPowerSaveMode ? _self.isPowerSaveMode : isPowerSaveMode // ignore: cast_nullable_to_non_nullable
as bool,checkedAt: null == checkedAt ? _self.checkedAt : checkedAt // ignore: cast_nullable_to_non_nullable
as DateTime,recommendations: null == recommendations ? _self.recommendations : recommendations // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BatteryThermalStatus].
extension BatteryThermalStatusPatterns on BatteryThermalStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatteryThermalStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatteryThermalStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatteryThermalStatus value)  $default,){
final _that = this;
switch (_that) {
case _BatteryThermalStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatteryThermalStatus value)?  $default,){
final _that = this;
switch (_that) {
case _BatteryThermalStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  int batteryLevelPercent,  bool isCharging,  double temperatureCelsius,  String thermalState,  bool isPowerSaveMode,  DateTime checkedAt,  List<String> recommendations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BatteryThermalStatus() when $default != null:
return $default(_that.id,_that.employeeId,_that.batteryLevelPercent,_that.isCharging,_that.temperatureCelsius,_that.thermalState,_that.isPowerSaveMode,_that.checkedAt,_that.recommendations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  int batteryLevelPercent,  bool isCharging,  double temperatureCelsius,  String thermalState,  bool isPowerSaveMode,  DateTime checkedAt,  List<String> recommendations)  $default,) {final _that = this;
switch (_that) {
case _BatteryThermalStatus():
return $default(_that.id,_that.employeeId,_that.batteryLevelPercent,_that.isCharging,_that.temperatureCelsius,_that.thermalState,_that.isPowerSaveMode,_that.checkedAt,_that.recommendations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  int batteryLevelPercent,  bool isCharging,  double temperatureCelsius,  String thermalState,  bool isPowerSaveMode,  DateTime checkedAt,  List<String> recommendations)?  $default,) {final _that = this;
switch (_that) {
case _BatteryThermalStatus() when $default != null:
return $default(_that.id,_that.employeeId,_that.batteryLevelPercent,_that.isCharging,_that.temperatureCelsius,_that.thermalState,_that.isPowerSaveMode,_that.checkedAt,_that.recommendations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BatteryThermalStatus implements BatteryThermalStatus {
  const _BatteryThermalStatus({required this.id, required this.employeeId, required this.batteryLevelPercent, required this.isCharging, required this.temperatureCelsius, required this.thermalState, required this.isPowerSaveMode, required this.checkedAt, required  List<String> recommendations}): _recommendations = recommendations;
  factory _BatteryThermalStatus.fromJson(Map<String, dynamic> json) => _$BatteryThermalStatusFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  int batteryLevelPercent;
@override final  bool isCharging;
@override final  double temperatureCelsius;
@override final  String thermalState;
@override final  bool isPowerSaveMode;
@override final  DateTime checkedAt;
 final  List<String> _recommendations;
@override List<String> get recommendations {
  if (_recommendations is EqualUnmodifiableListView) return _recommendations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recommendations);
}


/// Create a copy of BatteryThermalStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatteryThermalStatusCopyWith<_BatteryThermalStatus> get copyWith => __$BatteryThermalStatusCopyWithImpl<_BatteryThermalStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BatteryThermalStatusToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatteryThermalStatus&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.batteryLevelPercent, batteryLevelPercent) || other.batteryLevelPercent == batteryLevelPercent)&&(identical(other.isCharging, isCharging) || other.isCharging == isCharging)&&(identical(other.temperatureCelsius, temperatureCelsius) || other.temperatureCelsius == temperatureCelsius)&&(identical(other.thermalState, thermalState) || other.thermalState == thermalState)&&(identical(other.isPowerSaveMode, isPowerSaveMode) || other.isPowerSaveMode == isPowerSaveMode)&&(identical(other.checkedAt, checkedAt) || other.checkedAt == checkedAt)&&const DeepCollectionEquality().equals(other.recommendations, _recommendations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,employeeId,batteryLevelPercent,isCharging,temperatureCelsius,thermalState,isPowerSaveMode,checkedAt,const DeepCollectionEquality().hash(_recommendations));
}

@override
String toString() {
    return 'BatteryThermalStatus(id: $id, employeeId: $employeeId, batteryLevelPercent: $batteryLevelPercent, isCharging: $isCharging, temperatureCelsius: $temperatureCelsius, thermalState: $thermalState, isPowerSaveMode: $isPowerSaveMode, checkedAt: $checkedAt, recommendations: $recommendations)';
}


}

/// @nodoc
abstract mixin class _$BatteryThermalStatusCopyWith<$Res> implements $BatteryThermalStatusCopyWith<$Res> {
  factory _$BatteryThermalStatusCopyWith(_BatteryThermalStatus value, $Res Function(_BatteryThermalStatus) _then) = __$BatteryThermalStatusCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, int batteryLevelPercent, bool isCharging, double temperatureCelsius, String thermalState, bool isPowerSaveMode, DateTime checkedAt, List<String> recommendations
});




}
/// @nodoc
class __$BatteryThermalStatusCopyWithImpl<$Res>
    implements _$BatteryThermalStatusCopyWith<$Res> {
  __$BatteryThermalStatusCopyWithImpl(this._self, this._then);

  final _BatteryThermalStatus _self;
  final $Res Function(_BatteryThermalStatus) _then;

/// Create a copy of BatteryThermalStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? batteryLevelPercent = null,Object? isCharging = null,Object? temperatureCelsius = null,Object? thermalState = null,Object? isPowerSaveMode = null,Object? checkedAt = null,Object? recommendations = null,}) {
  return _then(_BatteryThermalStatus(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,batteryLevelPercent: null == batteryLevelPercent ? _self.batteryLevelPercent : batteryLevelPercent // ignore: cast_nullable_to_non_nullable
as int,isCharging: null == isCharging ? _self.isCharging : isCharging // ignore: cast_nullable_to_non_nullable
as bool,temperatureCelsius: null == temperatureCelsius ? _self.temperatureCelsius : temperatureCelsius // ignore: cast_nullable_to_non_nullable
as double,thermalState: null == thermalState ? _self.thermalState : thermalState // ignore: cast_nullable_to_non_nullable
as String,isPowerSaveMode: null == isPowerSaveMode ? _self.isPowerSaveMode : isPowerSaveMode // ignore: cast_nullable_to_non_nullable
as bool,checkedAt: null == checkedAt ? _self.checkedAt : checkedAt // ignore: cast_nullable_to_non_nullable
as DateTime,recommendations: null == recommendations ? _self._recommendations : recommendations // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$BatteryThermalRequest {

 String get employeeId;
/// Create a copy of BatteryThermalRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatteryThermalRequestCopyWith<BatteryThermalRequest> get copyWith => _$BatteryThermalRequestCopyWithImpl<BatteryThermalRequest>(this as BatteryThermalRequest, _$identity);

  /// Serializes this BatteryThermalRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BatteryThermalRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatteryThermalRequest&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BatteryThermalRequest;
  return Object.hash(runtimeType,_this.employeeId);
}

@override
String toString() {
  final _this = this as BatteryThermalRequest;
  return 'BatteryThermalRequest(employeeId: ${_this.employeeId})';
}


}

/// @nodoc
abstract mixin class $BatteryThermalRequestCopyWith<$Res>  {
  factory $BatteryThermalRequestCopyWith(BatteryThermalRequest value, $Res Function(BatteryThermalRequest) _then) = _$BatteryThermalRequestCopyWithImpl;
@useResult
$Res call({
 String employeeId
});




}
/// @nodoc
class _$BatteryThermalRequestCopyWithImpl<$Res>
    implements $BatteryThermalRequestCopyWith<$Res> {
  _$BatteryThermalRequestCopyWithImpl(this._self, this._then);

  final BatteryThermalRequest _self;
  final $Res Function(BatteryThermalRequest) _then;

/// Create a copy of BatteryThermalRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = null,}) {
  return _then(BatteryThermalRequest(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BatteryThermalRequest].
extension BatteryThermalRequestPatterns on BatteryThermalRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatteryThermalRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatteryThermalRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatteryThermalRequest value)  $default,){
final _that = this;
switch (_that) {
case _BatteryThermalRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatteryThermalRequest value)?  $default,){
final _that = this;
switch (_that) {
case _BatteryThermalRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String employeeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BatteryThermalRequest() when $default != null:
return $default(_that.employeeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String employeeId)  $default,) {final _that = this;
switch (_that) {
case _BatteryThermalRequest():
return $default(_that.employeeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String employeeId)?  $default,) {final _that = this;
switch (_that) {
case _BatteryThermalRequest() when $default != null:
return $default(_that.employeeId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BatteryThermalRequest implements BatteryThermalRequest {
  const _BatteryThermalRequest({required this.employeeId});
  factory _BatteryThermalRequest.fromJson(Map<String, dynamic> json) => _$BatteryThermalRequestFromJson(json);

@override final  String employeeId;

/// Create a copy of BatteryThermalRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatteryThermalRequestCopyWith<_BatteryThermalRequest> get copyWith => __$BatteryThermalRequestCopyWithImpl<_BatteryThermalRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BatteryThermalRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatteryThermalRequest&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,employeeId);
}

@override
String toString() {
    return 'BatteryThermalRequest(employeeId: $employeeId)';
}


}

/// @nodoc
abstract mixin class _$BatteryThermalRequestCopyWith<$Res> implements $BatteryThermalRequestCopyWith<$Res> {
  factory _$BatteryThermalRequestCopyWith(_BatteryThermalRequest value, $Res Function(_BatteryThermalRequest) _then) = __$BatteryThermalRequestCopyWithImpl;
@override @useResult
$Res call({
 String employeeId
});




}
/// @nodoc
class __$BatteryThermalRequestCopyWithImpl<$Res>
    implements _$BatteryThermalRequestCopyWith<$Res> {
  __$BatteryThermalRequestCopyWithImpl(this._self, this._then);

  final _BatteryThermalRequest _self;
  final $Res Function(_BatteryThermalRequest) _then;

/// Create a copy of BatteryThermalRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = null,}) {
  return _then(_BatteryThermalRequest(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BatteryThermalHistory {

 String get employeeId; DateTime get periodStart; DateTime get periodEnd; int get averageBatteryLevel; int get criticalTemperatureEvents; int get powerSaveActivations;
/// Create a copy of BatteryThermalHistory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatteryThermalHistoryCopyWith<BatteryThermalHistory> get copyWith => _$BatteryThermalHistoryCopyWithImpl<BatteryThermalHistory>(this as BatteryThermalHistory, _$identity);

  /// Serializes this BatteryThermalHistory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BatteryThermalHistory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BatteryThermalHistory&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.periodStart, _this.periodStart) || other.periodStart == _this.periodStart)&&(identical(other.periodEnd, _this.periodEnd) || other.periodEnd == _this.periodEnd)&&(identical(other.averageBatteryLevel, _this.averageBatteryLevel) || other.averageBatteryLevel == _this.averageBatteryLevel)&&(identical(other.criticalTemperatureEvents, _this.criticalTemperatureEvents) || other.criticalTemperatureEvents == _this.criticalTemperatureEvents)&&(identical(other.powerSaveActivations, _this.powerSaveActivations) || other.powerSaveActivations == _this.powerSaveActivations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BatteryThermalHistory;
  return Object.hash(runtimeType,_this.employeeId,_this.periodStart,_this.periodEnd,_this.averageBatteryLevel,_this.criticalTemperatureEvents,_this.powerSaveActivations);
}

@override
String toString() {
  final _this = this as BatteryThermalHistory;
  return 'BatteryThermalHistory(employeeId: ${_this.employeeId}, periodStart: ${_this.periodStart}, periodEnd: ${_this.periodEnd}, averageBatteryLevel: ${_this.averageBatteryLevel}, criticalTemperatureEvents: ${_this.criticalTemperatureEvents}, powerSaveActivations: ${_this.powerSaveActivations})';
}


}

/// @nodoc
abstract mixin class $BatteryThermalHistoryCopyWith<$Res>  {
  factory $BatteryThermalHistoryCopyWith(BatteryThermalHistory value, $Res Function(BatteryThermalHistory) _then) = _$BatteryThermalHistoryCopyWithImpl;
@useResult
$Res call({
 String employeeId, DateTime periodStart, DateTime periodEnd, int averageBatteryLevel, int criticalTemperatureEvents, int powerSaveActivations
});




}
/// @nodoc
class _$BatteryThermalHistoryCopyWithImpl<$Res>
    implements $BatteryThermalHistoryCopyWith<$Res> {
  _$BatteryThermalHistoryCopyWithImpl(this._self, this._then);

  final BatteryThermalHistory _self;
  final $Res Function(BatteryThermalHistory) _then;

/// Create a copy of BatteryThermalHistory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = null,Object? periodStart = null,Object? periodEnd = null,Object? averageBatteryLevel = null,Object? criticalTemperatureEvents = null,Object? powerSaveActivations = null,}) {
  return _then(BatteryThermalHistory(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as DateTime,averageBatteryLevel: null == averageBatteryLevel ? _self.averageBatteryLevel : averageBatteryLevel // ignore: cast_nullable_to_non_nullable
as int,criticalTemperatureEvents: null == criticalTemperatureEvents ? _self.criticalTemperatureEvents : criticalTemperatureEvents // ignore: cast_nullable_to_non_nullable
as int,powerSaveActivations: null == powerSaveActivations ? _self.powerSaveActivations : powerSaveActivations // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BatteryThermalHistory].
extension BatteryThermalHistoryPatterns on BatteryThermalHistory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BatteryThermalHistory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BatteryThermalHistory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BatteryThermalHistory value)  $default,){
final _that = this;
switch (_that) {
case _BatteryThermalHistory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BatteryThermalHistory value)?  $default,){
final _that = this;
switch (_that) {
case _BatteryThermalHistory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String employeeId,  DateTime periodStart,  DateTime periodEnd,  int averageBatteryLevel,  int criticalTemperatureEvents,  int powerSaveActivations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BatteryThermalHistory() when $default != null:
return $default(_that.employeeId,_that.periodStart,_that.periodEnd,_that.averageBatteryLevel,_that.criticalTemperatureEvents,_that.powerSaveActivations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String employeeId,  DateTime periodStart,  DateTime periodEnd,  int averageBatteryLevel,  int criticalTemperatureEvents,  int powerSaveActivations)  $default,) {final _that = this;
switch (_that) {
case _BatteryThermalHistory():
return $default(_that.employeeId,_that.periodStart,_that.periodEnd,_that.averageBatteryLevel,_that.criticalTemperatureEvents,_that.powerSaveActivations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String employeeId,  DateTime periodStart,  DateTime periodEnd,  int averageBatteryLevel,  int criticalTemperatureEvents,  int powerSaveActivations)?  $default,) {final _that = this;
switch (_that) {
case _BatteryThermalHistory() when $default != null:
return $default(_that.employeeId,_that.periodStart,_that.periodEnd,_that.averageBatteryLevel,_that.criticalTemperatureEvents,_that.powerSaveActivations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BatteryThermalHistory implements BatteryThermalHistory {
  const _BatteryThermalHistory({required this.employeeId, required this.periodStart, required this.periodEnd, required this.averageBatteryLevel, required this.criticalTemperatureEvents, required this.powerSaveActivations});
  factory _BatteryThermalHistory.fromJson(Map<String, dynamic> json) => _$BatteryThermalHistoryFromJson(json);

@override final  String employeeId;
@override final  DateTime periodStart;
@override final  DateTime periodEnd;
@override final  int averageBatteryLevel;
@override final  int criticalTemperatureEvents;
@override final  int powerSaveActivations;

/// Create a copy of BatteryThermalHistory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BatteryThermalHistoryCopyWith<_BatteryThermalHistory> get copyWith => __$BatteryThermalHistoryCopyWithImpl<_BatteryThermalHistory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BatteryThermalHistoryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BatteryThermalHistory&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.periodEnd, periodEnd) || other.periodEnd == periodEnd)&&(identical(other.averageBatteryLevel, averageBatteryLevel) || other.averageBatteryLevel == averageBatteryLevel)&&(identical(other.criticalTemperatureEvents, criticalTemperatureEvents) || other.criticalTemperatureEvents == criticalTemperatureEvents)&&(identical(other.powerSaveActivations, powerSaveActivations) || other.powerSaveActivations == powerSaveActivations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,employeeId,periodStart,periodEnd,averageBatteryLevel,criticalTemperatureEvents,powerSaveActivations);
}

@override
String toString() {
    return 'BatteryThermalHistory(employeeId: $employeeId, periodStart: $periodStart, periodEnd: $periodEnd, averageBatteryLevel: $averageBatteryLevel, criticalTemperatureEvents: $criticalTemperatureEvents, powerSaveActivations: $powerSaveActivations)';
}


}

/// @nodoc
abstract mixin class _$BatteryThermalHistoryCopyWith<$Res> implements $BatteryThermalHistoryCopyWith<$Res> {
  factory _$BatteryThermalHistoryCopyWith(_BatteryThermalHistory value, $Res Function(_BatteryThermalHistory) _then) = __$BatteryThermalHistoryCopyWithImpl;
@override @useResult
$Res call({
 String employeeId, DateTime periodStart, DateTime periodEnd, int averageBatteryLevel, int criticalTemperatureEvents, int powerSaveActivations
});




}
/// @nodoc
class __$BatteryThermalHistoryCopyWithImpl<$Res>
    implements _$BatteryThermalHistoryCopyWith<$Res> {
  __$BatteryThermalHistoryCopyWithImpl(this._self, this._then);

  final _BatteryThermalHistory _self;
  final $Res Function(_BatteryThermalHistory) _then;

/// Create a copy of BatteryThermalHistory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = null,Object? periodStart = null,Object? periodEnd = null,Object? averageBatteryLevel = null,Object? criticalTemperatureEvents = null,Object? powerSaveActivations = null,}) {
  return _then(_BatteryThermalHistory(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as DateTime,averageBatteryLevel: null == averageBatteryLevel ? _self.averageBatteryLevel : averageBatteryLevel // ignore: cast_nullable_to_non_nullable
as int,criticalTemperatureEvents: null == criticalTemperatureEvents ? _self.criticalTemperatureEvents : criticalTemperatureEvents // ignore: cast_nullable_to_non_nullable
as int,powerSaveActivations: null == powerSaveActivations ? _self.powerSaveActivations : powerSaveActivations // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
