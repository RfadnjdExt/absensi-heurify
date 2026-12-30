// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dead_zone_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeadZoneProfile {

 String get id; String get employeeId; double get latitude; double get longitude; String get zoneName; String get signalStatus; int get signalStrengthPercent; bool get isDeadZone; DateTime get lastChecked; List<String> get recommendedActions;
/// Create a copy of DeadZoneProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeadZoneProfileCopyWith<DeadZoneProfile> get copyWith => _$DeadZoneProfileCopyWithImpl<DeadZoneProfile>(this as DeadZoneProfile, _$identity);

  /// Serializes this DeadZoneProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DeadZoneProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeadZoneProfile&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.zoneName, _this.zoneName) || other.zoneName == _this.zoneName)&&(identical(other.signalStatus, _this.signalStatus) || other.signalStatus == _this.signalStatus)&&(identical(other.signalStrengthPercent, _this.signalStrengthPercent) || other.signalStrengthPercent == _this.signalStrengthPercent)&&(identical(other.isDeadZone, _this.isDeadZone) || other.isDeadZone == _this.isDeadZone)&&(identical(other.lastChecked, _this.lastChecked) || other.lastChecked == _this.lastChecked)&&const DeepCollectionEquality().equals(other.recommendedActions, _this.recommendedActions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DeadZoneProfile;
  return Object.hash(runtimeType,_this.id,_this.employeeId,_this.latitude,_this.longitude,_this.zoneName,_this.signalStatus,_this.signalStrengthPercent,_this.isDeadZone,_this.lastChecked,const DeepCollectionEquality().hash(_this.recommendedActions));
}

@override
String toString() {
  final _this = this as DeadZoneProfile;
  return 'DeadZoneProfile(id: ${_this.id}, employeeId: ${_this.employeeId}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, zoneName: ${_this.zoneName}, signalStatus: ${_this.signalStatus}, signalStrengthPercent: ${_this.signalStrengthPercent}, isDeadZone: ${_this.isDeadZone}, lastChecked: ${_this.lastChecked}, recommendedActions: ${_this.recommendedActions})';
}


}

/// @nodoc
abstract mixin class $DeadZoneProfileCopyWith<$Res>  {
  factory $DeadZoneProfileCopyWith(DeadZoneProfile value, $Res Function(DeadZoneProfile) _then) = _$DeadZoneProfileCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, double latitude, double longitude, String zoneName, String signalStatus, int signalStrengthPercent, bool isDeadZone, DateTime lastChecked, List<String> recommendedActions
});




}
/// @nodoc
class _$DeadZoneProfileCopyWithImpl<$Res>
    implements $DeadZoneProfileCopyWith<$Res> {
  _$DeadZoneProfileCopyWithImpl(this._self, this._then);

  final DeadZoneProfile _self;
  final $Res Function(DeadZoneProfile) _then;

/// Create a copy of DeadZoneProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? latitude = null,Object? longitude = null,Object? zoneName = null,Object? signalStatus = null,Object? signalStrengthPercent = null,Object? isDeadZone = null,Object? lastChecked = null,Object? recommendedActions = null,}) {
  return _then(DeadZoneProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,zoneName: null == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String,signalStatus: null == signalStatus ? _self.signalStatus : signalStatus // ignore: cast_nullable_to_non_nullable
as String,signalStrengthPercent: null == signalStrengthPercent ? _self.signalStrengthPercent : signalStrengthPercent // ignore: cast_nullable_to_non_nullable
as int,isDeadZone: null == isDeadZone ? _self.isDeadZone : isDeadZone // ignore: cast_nullable_to_non_nullable
as bool,lastChecked: null == lastChecked ? _self.lastChecked : lastChecked // ignore: cast_nullable_to_non_nullable
as DateTime,recommendedActions: null == recommendedActions ? _self.recommendedActions : recommendedActions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [DeadZoneProfile].
extension DeadZoneProfilePatterns on DeadZoneProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeadZoneProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeadZoneProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeadZoneProfile value)  $default,){
final _that = this;
switch (_that) {
case _DeadZoneProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeadZoneProfile value)?  $default,){
final _that = this;
switch (_that) {
case _DeadZoneProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  double latitude,  double longitude,  String zoneName,  String signalStatus,  int signalStrengthPercent,  bool isDeadZone,  DateTime lastChecked,  List<String> recommendedActions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeadZoneProfile() when $default != null:
return $default(_that.id,_that.employeeId,_that.latitude,_that.longitude,_that.zoneName,_that.signalStatus,_that.signalStrengthPercent,_that.isDeadZone,_that.lastChecked,_that.recommendedActions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  double latitude,  double longitude,  String zoneName,  String signalStatus,  int signalStrengthPercent,  bool isDeadZone,  DateTime lastChecked,  List<String> recommendedActions)  $default,) {final _that = this;
switch (_that) {
case _DeadZoneProfile():
return $default(_that.id,_that.employeeId,_that.latitude,_that.longitude,_that.zoneName,_that.signalStatus,_that.signalStrengthPercent,_that.isDeadZone,_that.lastChecked,_that.recommendedActions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  double latitude,  double longitude,  String zoneName,  String signalStatus,  int signalStrengthPercent,  bool isDeadZone,  DateTime lastChecked,  List<String> recommendedActions)?  $default,) {final _that = this;
switch (_that) {
case _DeadZoneProfile() when $default != null:
return $default(_that.id,_that.employeeId,_that.latitude,_that.longitude,_that.zoneName,_that.signalStatus,_that.signalStrengthPercent,_that.isDeadZone,_that.lastChecked,_that.recommendedActions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeadZoneProfile implements DeadZoneProfile {
  const _DeadZoneProfile({required this.id, required this.employeeId, required this.latitude, required this.longitude, required this.zoneName, required this.signalStatus, required this.signalStrengthPercent, required this.isDeadZone, required this.lastChecked, required  List<String> recommendedActions}): _recommendedActions = recommendedActions;
  factory _DeadZoneProfile.fromJson(Map<String, dynamic> json) => _$DeadZoneProfileFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  double latitude;
@override final  double longitude;
@override final  String zoneName;
@override final  String signalStatus;
@override final  int signalStrengthPercent;
@override final  bool isDeadZone;
@override final  DateTime lastChecked;
 final  List<String> _recommendedActions;
@override List<String> get recommendedActions {
  if (_recommendedActions is EqualUnmodifiableListView) return _recommendedActions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recommendedActions);
}


/// Create a copy of DeadZoneProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeadZoneProfileCopyWith<_DeadZoneProfile> get copyWith => __$DeadZoneProfileCopyWithImpl<_DeadZoneProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeadZoneProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeadZoneProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.zoneName, zoneName) || other.zoneName == zoneName)&&(identical(other.signalStatus, signalStatus) || other.signalStatus == signalStatus)&&(identical(other.signalStrengthPercent, signalStrengthPercent) || other.signalStrengthPercent == signalStrengthPercent)&&(identical(other.isDeadZone, isDeadZone) || other.isDeadZone == isDeadZone)&&(identical(other.lastChecked, lastChecked) || other.lastChecked == lastChecked)&&const DeepCollectionEquality().equals(other.recommendedActions, _recommendedActions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,employeeId,latitude,longitude,zoneName,signalStatus,signalStrengthPercent,isDeadZone,lastChecked,const DeepCollectionEquality().hash(_recommendedActions));
}

@override
String toString() {
    return 'DeadZoneProfile(id: $id, employeeId: $employeeId, latitude: $latitude, longitude: $longitude, zoneName: $zoneName, signalStatus: $signalStatus, signalStrengthPercent: $signalStrengthPercent, isDeadZone: $isDeadZone, lastChecked: $lastChecked, recommendedActions: $recommendedActions)';
}


}

/// @nodoc
abstract mixin class _$DeadZoneProfileCopyWith<$Res> implements $DeadZoneProfileCopyWith<$Res> {
  factory _$DeadZoneProfileCopyWith(_DeadZoneProfile value, $Res Function(_DeadZoneProfile) _then) = __$DeadZoneProfileCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, double latitude, double longitude, String zoneName, String signalStatus, int signalStrengthPercent, bool isDeadZone, DateTime lastChecked, List<String> recommendedActions
});




}
/// @nodoc
class __$DeadZoneProfileCopyWithImpl<$Res>
    implements _$DeadZoneProfileCopyWith<$Res> {
  __$DeadZoneProfileCopyWithImpl(this._self, this._then);

  final _DeadZoneProfile _self;
  final $Res Function(_DeadZoneProfile) _then;

/// Create a copy of DeadZoneProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? latitude = null,Object? longitude = null,Object? zoneName = null,Object? signalStatus = null,Object? signalStrengthPercent = null,Object? isDeadZone = null,Object? lastChecked = null,Object? recommendedActions = null,}) {
  return _then(_DeadZoneProfile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,zoneName: null == zoneName ? _self.zoneName : zoneName // ignore: cast_nullable_to_non_nullable
as String,signalStatus: null == signalStatus ? _self.signalStatus : signalStatus // ignore: cast_nullable_to_non_nullable
as String,signalStrengthPercent: null == signalStrengthPercent ? _self.signalStrengthPercent : signalStrengthPercent // ignore: cast_nullable_to_non_nullable
as int,isDeadZone: null == isDeadZone ? _self.isDeadZone : isDeadZone // ignore: cast_nullable_to_non_nullable
as bool,lastChecked: null == lastChecked ? _self.lastChecked : lastChecked // ignore: cast_nullable_to_non_nullable
as DateTime,recommendedActions: null == recommendedActions ? _self._recommendedActions : recommendedActions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$CheckSignalRequest {

 double get latitude; double get longitude;
/// Create a copy of CheckSignalRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckSignalRequestCopyWith<CheckSignalRequest> get copyWith => _$CheckSignalRequestCopyWithImpl<CheckSignalRequest>(this as CheckSignalRequest, _$identity);

  /// Serializes this CheckSignalRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CheckSignalRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckSignalRequest&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CheckSignalRequest;
  return Object.hash(runtimeType,_this.latitude,_this.longitude);
}

@override
String toString() {
  final _this = this as CheckSignalRequest;
  return 'CheckSignalRequest(latitude: ${_this.latitude}, longitude: ${_this.longitude})';
}


}

/// @nodoc
abstract mixin class $CheckSignalRequestCopyWith<$Res>  {
  factory $CheckSignalRequestCopyWith(CheckSignalRequest value, $Res Function(CheckSignalRequest) _then) = _$CheckSignalRequestCopyWithImpl;
@useResult
$Res call({
 double latitude, double longitude
});




}
/// @nodoc
class _$CheckSignalRequestCopyWithImpl<$Res>
    implements $CheckSignalRequestCopyWith<$Res> {
  _$CheckSignalRequestCopyWithImpl(this._self, this._then);

  final CheckSignalRequest _self;
  final $Res Function(CheckSignalRequest) _then;

/// Create a copy of CheckSignalRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? latitude = null,Object? longitude = null,}) {
  return _then(CheckSignalRequest(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [CheckSignalRequest].
extension CheckSignalRequestPatterns on CheckSignalRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckSignalRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckSignalRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckSignalRequest value)  $default,){
final _that = this;
switch (_that) {
case _CheckSignalRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckSignalRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CheckSignalRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double latitude,  double longitude)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckSignalRequest() when $default != null:
return $default(_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double latitude,  double longitude)  $default,) {final _that = this;
switch (_that) {
case _CheckSignalRequest():
return $default(_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double latitude,  double longitude)?  $default,) {final _that = this;
switch (_that) {
case _CheckSignalRequest() when $default != null:
return $default(_that.latitude,_that.longitude);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CheckSignalRequest implements CheckSignalRequest {
  const _CheckSignalRequest({required this.latitude, required this.longitude});
  factory _CheckSignalRequest.fromJson(Map<String, dynamic> json) => _$CheckSignalRequestFromJson(json);

@override final  double latitude;
@override final  double longitude;

/// Create a copy of CheckSignalRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckSignalRequestCopyWith<_CheckSignalRequest> get copyWith => __$CheckSignalRequestCopyWithImpl<_CheckSignalRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CheckSignalRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckSignalRequest&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,latitude,longitude);
}

@override
String toString() {
    return 'CheckSignalRequest(latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class _$CheckSignalRequestCopyWith<$Res> implements $CheckSignalRequestCopyWith<$Res> {
  factory _$CheckSignalRequestCopyWith(_CheckSignalRequest value, $Res Function(_CheckSignalRequest) _then) = __$CheckSignalRequestCopyWithImpl;
@override @useResult
$Res call({
 double latitude, double longitude
});




}
/// @nodoc
class __$CheckSignalRequestCopyWithImpl<$Res>
    implements _$CheckSignalRequestCopyWith<$Res> {
  __$CheckSignalRequestCopyWithImpl(this._self, this._then);

  final _CheckSignalRequest _self;
  final $Res Function(_CheckSignalRequest) _then;

/// Create a copy of CheckSignalRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? latitude = null,Object? longitude = null,}) {
  return _then(_CheckSignalRequest(
latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$SignalHistory {

 String get employeeId; DateTime get checkedAt; double get latitude; double get longitude; String get signalStatus; int get signalStrengthPercent;
/// Create a copy of SignalHistory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignalHistoryCopyWith<SignalHistory> get copyWith => _$SignalHistoryCopyWithImpl<SignalHistory>(this as SignalHistory, _$identity);

  /// Serializes this SignalHistory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SignalHistory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignalHistory&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.checkedAt, _this.checkedAt) || other.checkedAt == _this.checkedAt)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.signalStatus, _this.signalStatus) || other.signalStatus == _this.signalStatus)&&(identical(other.signalStrengthPercent, _this.signalStrengthPercent) || other.signalStrengthPercent == _this.signalStrengthPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SignalHistory;
  return Object.hash(runtimeType,_this.employeeId,_this.checkedAt,_this.latitude,_this.longitude,_this.signalStatus,_this.signalStrengthPercent);
}

@override
String toString() {
  final _this = this as SignalHistory;
  return 'SignalHistory(employeeId: ${_this.employeeId}, checkedAt: ${_this.checkedAt}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, signalStatus: ${_this.signalStatus}, signalStrengthPercent: ${_this.signalStrengthPercent})';
}


}

/// @nodoc
abstract mixin class $SignalHistoryCopyWith<$Res>  {
  factory $SignalHistoryCopyWith(SignalHistory value, $Res Function(SignalHistory) _then) = _$SignalHistoryCopyWithImpl;
@useResult
$Res call({
 String employeeId, DateTime checkedAt, double latitude, double longitude, String signalStatus, int signalStrengthPercent
});




}
/// @nodoc
class _$SignalHistoryCopyWithImpl<$Res>
    implements $SignalHistoryCopyWith<$Res> {
  _$SignalHistoryCopyWithImpl(this._self, this._then);

  final SignalHistory _self;
  final $Res Function(SignalHistory) _then;

/// Create a copy of SignalHistory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = null,Object? checkedAt = null,Object? latitude = null,Object? longitude = null,Object? signalStatus = null,Object? signalStrengthPercent = null,}) {
  return _then(SignalHistory(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,checkedAt: null == checkedAt ? _self.checkedAt : checkedAt // ignore: cast_nullable_to_non_nullable
as DateTime,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,signalStatus: null == signalStatus ? _self.signalStatus : signalStatus // ignore: cast_nullable_to_non_nullable
as String,signalStrengthPercent: null == signalStrengthPercent ? _self.signalStrengthPercent : signalStrengthPercent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SignalHistory].
extension SignalHistoryPatterns on SignalHistory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignalHistory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignalHistory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignalHistory value)  $default,){
final _that = this;
switch (_that) {
case _SignalHistory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignalHistory value)?  $default,){
final _that = this;
switch (_that) {
case _SignalHistory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String employeeId,  DateTime checkedAt,  double latitude,  double longitude,  String signalStatus,  int signalStrengthPercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignalHistory() when $default != null:
return $default(_that.employeeId,_that.checkedAt,_that.latitude,_that.longitude,_that.signalStatus,_that.signalStrengthPercent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String employeeId,  DateTime checkedAt,  double latitude,  double longitude,  String signalStatus,  int signalStrengthPercent)  $default,) {final _that = this;
switch (_that) {
case _SignalHistory():
return $default(_that.employeeId,_that.checkedAt,_that.latitude,_that.longitude,_that.signalStatus,_that.signalStrengthPercent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String employeeId,  DateTime checkedAt,  double latitude,  double longitude,  String signalStatus,  int signalStrengthPercent)?  $default,) {final _that = this;
switch (_that) {
case _SignalHistory() when $default != null:
return $default(_that.employeeId,_that.checkedAt,_that.latitude,_that.longitude,_that.signalStatus,_that.signalStrengthPercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SignalHistory implements SignalHistory {
  const _SignalHistory({required this.employeeId, required this.checkedAt, required this.latitude, required this.longitude, required this.signalStatus, required this.signalStrengthPercent});
  factory _SignalHistory.fromJson(Map<String, dynamic> json) => _$SignalHistoryFromJson(json);

@override final  String employeeId;
@override final  DateTime checkedAt;
@override final  double latitude;
@override final  double longitude;
@override final  String signalStatus;
@override final  int signalStrengthPercent;

/// Create a copy of SignalHistory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignalHistoryCopyWith<_SignalHistory> get copyWith => __$SignalHistoryCopyWithImpl<_SignalHistory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SignalHistoryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignalHistory&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.checkedAt, checkedAt) || other.checkedAt == checkedAt)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.signalStatus, signalStatus) || other.signalStatus == signalStatus)&&(identical(other.signalStrengthPercent, signalStrengthPercent) || other.signalStrengthPercent == signalStrengthPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,employeeId,checkedAt,latitude,longitude,signalStatus,signalStrengthPercent);
}

@override
String toString() {
    return 'SignalHistory(employeeId: $employeeId, checkedAt: $checkedAt, latitude: $latitude, longitude: $longitude, signalStatus: $signalStatus, signalStrengthPercent: $signalStrengthPercent)';
}


}

/// @nodoc
abstract mixin class _$SignalHistoryCopyWith<$Res> implements $SignalHistoryCopyWith<$Res> {
  factory _$SignalHistoryCopyWith(_SignalHistory value, $Res Function(_SignalHistory) _then) = __$SignalHistoryCopyWithImpl;
@override @useResult
$Res call({
 String employeeId, DateTime checkedAt, double latitude, double longitude, String signalStatus, int signalStrengthPercent
});




}
/// @nodoc
class __$SignalHistoryCopyWithImpl<$Res>
    implements _$SignalHistoryCopyWith<$Res> {
  __$SignalHistoryCopyWithImpl(this._self, this._then);

  final _SignalHistory _self;
  final $Res Function(_SignalHistory) _then;

/// Create a copy of SignalHistory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = null,Object? checkedAt = null,Object? latitude = null,Object? longitude = null,Object? signalStatus = null,Object? signalStrengthPercent = null,}) {
  return _then(_SignalHistory(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,checkedAt: null == checkedAt ? _self.checkedAt : checkedAt // ignore: cast_nullable_to_non_nullable
as DateTime,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,signalStatus: null == signalStatus ? _self.signalStatus : signalStatus // ignore: cast_nullable_to_non_nullable
as String,signalStrengthPercent: null == signalStrengthPercent ? _self.signalStrengthPercent : signalStrengthPercent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
