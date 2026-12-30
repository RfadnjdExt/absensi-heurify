// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'team_hub_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OverlapWindow {

 String get id; String get teamId; DateTime get startTime; DateTime get endTime; int get durationMinutes; List<String> get memberIds; double get overlapScore;
/// Create a copy of OverlapWindow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverlapWindowCopyWith<OverlapWindow> get copyWith => _$OverlapWindowCopyWithImpl<OverlapWindow>(this as OverlapWindow, _$identity);

  /// Serializes this OverlapWindow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OverlapWindow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverlapWindow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.teamId, _this.teamId) || other.teamId == _this.teamId)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes)&&const DeepCollectionEquality().equals(other.memberIds, _this.memberIds)&&(identical(other.overlapScore, _this.overlapScore) || other.overlapScore == _this.overlapScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OverlapWindow;
  return Object.hash(runtimeType,_this.id,_this.teamId,_this.startTime,_this.endTime,_this.durationMinutes,const DeepCollectionEquality().hash(_this.memberIds),_this.overlapScore);
}

@override
String toString() {
  final _this = this as OverlapWindow;
  return 'OverlapWindow(id: ${_this.id}, teamId: ${_this.teamId}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, durationMinutes: ${_this.durationMinutes}, memberIds: ${_this.memberIds}, overlapScore: ${_this.overlapScore})';
}


}

/// @nodoc
abstract mixin class $OverlapWindowCopyWith<$Res>  {
  factory $OverlapWindowCopyWith(OverlapWindow value, $Res Function(OverlapWindow) _then) = _$OverlapWindowCopyWithImpl;
@useResult
$Res call({
 String id, String teamId, DateTime startTime, DateTime endTime, int durationMinutes, List<String> memberIds, double overlapScore
});




}
/// @nodoc
class _$OverlapWindowCopyWithImpl<$Res>
    implements $OverlapWindowCopyWith<$Res> {
  _$OverlapWindowCopyWithImpl(this._self, this._then);

  final OverlapWindow _self;
  final $Res Function(OverlapWindow) _then;

/// Create a copy of OverlapWindow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? teamId = null,Object? startTime = null,Object? endTime = null,Object? durationMinutes = null,Object? memberIds = null,Object? overlapScore = null,}) {
  return _then(OverlapWindow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,teamId: null == teamId ? _self.teamId : teamId // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,memberIds: null == memberIds ? _self.memberIds : memberIds // ignore: cast_nullable_to_non_nullable
as List<String>,overlapScore: null == overlapScore ? _self.overlapScore : overlapScore // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [OverlapWindow].
extension OverlapWindowPatterns on OverlapWindow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverlapWindow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverlapWindow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverlapWindow value)  $default,){
final _that = this;
switch (_that) {
case _OverlapWindow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverlapWindow value)?  $default,){
final _that = this;
switch (_that) {
case _OverlapWindow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String teamId,  DateTime startTime,  DateTime endTime,  int durationMinutes,  List<String> memberIds,  double overlapScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverlapWindow() when $default != null:
return $default(_that.id,_that.teamId,_that.startTime,_that.endTime,_that.durationMinutes,_that.memberIds,_that.overlapScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String teamId,  DateTime startTime,  DateTime endTime,  int durationMinutes,  List<String> memberIds,  double overlapScore)  $default,) {final _that = this;
switch (_that) {
case _OverlapWindow():
return $default(_that.id,_that.teamId,_that.startTime,_that.endTime,_that.durationMinutes,_that.memberIds,_that.overlapScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String teamId,  DateTime startTime,  DateTime endTime,  int durationMinutes,  List<String> memberIds,  double overlapScore)?  $default,) {final _that = this;
switch (_that) {
case _OverlapWindow() when $default != null:
return $default(_that.id,_that.teamId,_that.startTime,_that.endTime,_that.durationMinutes,_that.memberIds,_that.overlapScore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OverlapWindow implements OverlapWindow {
  const _OverlapWindow({required this.id, required this.teamId, required this.startTime, required this.endTime, required this.durationMinutes, required  List<String> memberIds, required this.overlapScore}): _memberIds = memberIds;
  factory _OverlapWindow.fromJson(Map<String, dynamic> json) => _$OverlapWindowFromJson(json);

@override final  String id;
@override final  String teamId;
@override final  DateTime startTime;
@override final  DateTime endTime;
@override final  int durationMinutes;
 final  List<String> _memberIds;
@override List<String> get memberIds {
  if (_memberIds is EqualUnmodifiableListView) return _memberIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_memberIds);
}

@override final  double overlapScore;

/// Create a copy of OverlapWindow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverlapWindowCopyWith<_OverlapWindow> get copyWith => __$OverlapWindowCopyWithImpl<_OverlapWindow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OverlapWindowToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverlapWindow&&(identical(other.id, id) || other.id == id)&&(identical(other.teamId, teamId) || other.teamId == teamId)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&const DeepCollectionEquality().equals(other.memberIds, _memberIds)&&(identical(other.overlapScore, overlapScore) || other.overlapScore == overlapScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,teamId,startTime,endTime,durationMinutes,const DeepCollectionEquality().hash(_memberIds),overlapScore);
}

@override
String toString() {
    return 'OverlapWindow(id: $id, teamId: $teamId, startTime: $startTime, endTime: $endTime, durationMinutes: $durationMinutes, memberIds: $memberIds, overlapScore: $overlapScore)';
}


}

/// @nodoc
abstract mixin class _$OverlapWindowCopyWith<$Res> implements $OverlapWindowCopyWith<$Res> {
  factory _$OverlapWindowCopyWith(_OverlapWindow value, $Res Function(_OverlapWindow) _then) = __$OverlapWindowCopyWithImpl;
@override @useResult
$Res call({
 String id, String teamId, DateTime startTime, DateTime endTime, int durationMinutes, List<String> memberIds, double overlapScore
});




}
/// @nodoc
class __$OverlapWindowCopyWithImpl<$Res>
    implements _$OverlapWindowCopyWith<$Res> {
  __$OverlapWindowCopyWithImpl(this._self, this._then);

  final _OverlapWindow _self;
  final $Res Function(_OverlapWindow) _then;

/// Create a copy of OverlapWindow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? teamId = null,Object? startTime = null,Object? endTime = null,Object? durationMinutes = null,Object? memberIds = null,Object? overlapScore = null,}) {
  return _then(_OverlapWindow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,teamId: null == teamId ? _self.teamId : teamId // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,memberIds: null == memberIds ? _self._memberIds : memberIds // ignore: cast_nullable_to_non_nullable
as List<String>,overlapScore: null == overlapScore ? _self.overlapScore : overlapScore // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$RhythmDrift {

 String get id; String get employeeId; DateTime get detectedAt; String get driftType; double get severity; String get description; List<String> get suggestedActions;
/// Create a copy of RhythmDrift
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RhythmDriftCopyWith<RhythmDrift> get copyWith => _$RhythmDriftCopyWithImpl<RhythmDrift>(this as RhythmDrift, _$identity);

  /// Serializes this RhythmDrift to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RhythmDrift;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RhythmDrift&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.detectedAt, _this.detectedAt) || other.detectedAt == _this.detectedAt)&&(identical(other.driftType, _this.driftType) || other.driftType == _this.driftType)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.suggestedActions, _this.suggestedActions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RhythmDrift;
  return Object.hash(runtimeType,_this.id,_this.employeeId,_this.detectedAt,_this.driftType,_this.severity,_this.description,const DeepCollectionEquality().hash(_this.suggestedActions));
}

@override
String toString() {
  final _this = this as RhythmDrift;
  return 'RhythmDrift(id: ${_this.id}, employeeId: ${_this.employeeId}, detectedAt: ${_this.detectedAt}, driftType: ${_this.driftType}, severity: ${_this.severity}, description: ${_this.description}, suggestedActions: ${_this.suggestedActions})';
}


}

/// @nodoc
abstract mixin class $RhythmDriftCopyWith<$Res>  {
  factory $RhythmDriftCopyWith(RhythmDrift value, $Res Function(RhythmDrift) _then) = _$RhythmDriftCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, DateTime detectedAt, String driftType, double severity, String description, List<String> suggestedActions
});




}
/// @nodoc
class _$RhythmDriftCopyWithImpl<$Res>
    implements $RhythmDriftCopyWith<$Res> {
  _$RhythmDriftCopyWithImpl(this._self, this._then);

  final RhythmDrift _self;
  final $Res Function(RhythmDrift) _then;

/// Create a copy of RhythmDrift
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? detectedAt = null,Object? driftType = null,Object? severity = null,Object? description = null,Object? suggestedActions = null,}) {
  return _then(RhythmDrift(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,detectedAt: null == detectedAt ? _self.detectedAt : detectedAt // ignore: cast_nullable_to_non_nullable
as DateTime,driftType: null == driftType ? _self.driftType : driftType // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as double,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,suggestedActions: null == suggestedActions ? _self.suggestedActions : suggestedActions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [RhythmDrift].
extension RhythmDriftPatterns on RhythmDrift {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RhythmDrift value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RhythmDrift() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RhythmDrift value)  $default,){
final _that = this;
switch (_that) {
case _RhythmDrift():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RhythmDrift value)?  $default,){
final _that = this;
switch (_that) {
case _RhythmDrift() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime detectedAt,  String driftType,  double severity,  String description,  List<String> suggestedActions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RhythmDrift() when $default != null:
return $default(_that.id,_that.employeeId,_that.detectedAt,_that.driftType,_that.severity,_that.description,_that.suggestedActions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime detectedAt,  String driftType,  double severity,  String description,  List<String> suggestedActions)  $default,) {final _that = this;
switch (_that) {
case _RhythmDrift():
return $default(_that.id,_that.employeeId,_that.detectedAt,_that.driftType,_that.severity,_that.description,_that.suggestedActions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  DateTime detectedAt,  String driftType,  double severity,  String description,  List<String> suggestedActions)?  $default,) {final _that = this;
switch (_that) {
case _RhythmDrift() when $default != null:
return $default(_that.id,_that.employeeId,_that.detectedAt,_that.driftType,_that.severity,_that.description,_that.suggestedActions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RhythmDrift implements RhythmDrift {
  const _RhythmDrift({required this.id, required this.employeeId, required this.detectedAt, required this.driftType, required this.severity, required this.description, required  List<String> suggestedActions}): _suggestedActions = suggestedActions;
  factory _RhythmDrift.fromJson(Map<String, dynamic> json) => _$RhythmDriftFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  DateTime detectedAt;
@override final  String driftType;
@override final  double severity;
@override final  String description;
 final  List<String> _suggestedActions;
@override List<String> get suggestedActions {
  if (_suggestedActions is EqualUnmodifiableListView) return _suggestedActions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_suggestedActions);
}


/// Create a copy of RhythmDrift
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RhythmDriftCopyWith<_RhythmDrift> get copyWith => __$RhythmDriftCopyWithImpl<_RhythmDrift>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RhythmDriftToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RhythmDrift&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.detectedAt, detectedAt) || other.detectedAt == detectedAt)&&(identical(other.driftType, driftType) || other.driftType == driftType)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.suggestedActions, _suggestedActions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,employeeId,detectedAt,driftType,severity,description,const DeepCollectionEquality().hash(_suggestedActions));
}

@override
String toString() {
    return 'RhythmDrift(id: $id, employeeId: $employeeId, detectedAt: $detectedAt, driftType: $driftType, severity: $severity, description: $description, suggestedActions: $suggestedActions)';
}


}

/// @nodoc
abstract mixin class _$RhythmDriftCopyWith<$Res> implements $RhythmDriftCopyWith<$Res> {
  factory _$RhythmDriftCopyWith(_RhythmDrift value, $Res Function(_RhythmDrift) _then) = __$RhythmDriftCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, DateTime detectedAt, String driftType, double severity, String description, List<String> suggestedActions
});




}
/// @nodoc
class __$RhythmDriftCopyWithImpl<$Res>
    implements _$RhythmDriftCopyWith<$Res> {
  __$RhythmDriftCopyWithImpl(this._self, this._then);

  final _RhythmDrift _self;
  final $Res Function(_RhythmDrift) _then;

/// Create a copy of RhythmDrift
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? detectedAt = null,Object? driftType = null,Object? severity = null,Object? description = null,Object? suggestedActions = null,}) {
  return _then(_RhythmDrift(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,detectedAt: null == detectedAt ? _self.detectedAt : detectedAt // ignore: cast_nullable_to_non_nullable
as DateTime,driftType: null == driftType ? _self.driftType : driftType // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as double,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,suggestedActions: null == suggestedActions ? _self._suggestedActions : suggestedActions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$QuietCheckIn {

 String get id; String get fromEmployeeId; String get toEmployeeId; DateTime get sentAt; String get mood; String? get message; bool get isRead;
/// Create a copy of QuietCheckIn
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuietCheckInCopyWith<QuietCheckIn> get copyWith => _$QuietCheckInCopyWithImpl<QuietCheckIn>(this as QuietCheckIn, _$identity);

  /// Serializes this QuietCheckIn to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuietCheckIn;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuietCheckIn&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fromEmployeeId, _this.fromEmployeeId) || other.fromEmployeeId == _this.fromEmployeeId)&&(identical(other.toEmployeeId, _this.toEmployeeId) || other.toEmployeeId == _this.toEmployeeId)&&(identical(other.sentAt, _this.sentAt) || other.sentAt == _this.sentAt)&&(identical(other.mood, _this.mood) || other.mood == _this.mood)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.isRead, _this.isRead) || other.isRead == _this.isRead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuietCheckIn;
  return Object.hash(runtimeType,_this.id,_this.fromEmployeeId,_this.toEmployeeId,_this.sentAt,_this.mood,_this.message,_this.isRead);
}

@override
String toString() {
  final _this = this as QuietCheckIn;
  return 'QuietCheckIn(id: ${_this.id}, fromEmployeeId: ${_this.fromEmployeeId}, toEmployeeId: ${_this.toEmployeeId}, sentAt: ${_this.sentAt}, mood: ${_this.mood}, message: ${_this.message}, isRead: ${_this.isRead})';
}


}

/// @nodoc
abstract mixin class $QuietCheckInCopyWith<$Res>  {
  factory $QuietCheckInCopyWith(QuietCheckIn value, $Res Function(QuietCheckIn) _then) = _$QuietCheckInCopyWithImpl;
@useResult
$Res call({
 String id, String fromEmployeeId, String toEmployeeId, DateTime sentAt, String mood, String? message, bool isRead
});




}
/// @nodoc
class _$QuietCheckInCopyWithImpl<$Res>
    implements $QuietCheckInCopyWith<$Res> {
  _$QuietCheckInCopyWithImpl(this._self, this._then);

  final QuietCheckIn _self;
  final $Res Function(QuietCheckIn) _then;

/// Create a copy of QuietCheckIn
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fromEmployeeId = null,Object? toEmployeeId = null,Object? sentAt = null,Object? mood = null,Object? message = freezed,Object? isRead = null,}) {
  return _then(QuietCheckIn(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fromEmployeeId: null == fromEmployeeId ? _self.fromEmployeeId : fromEmployeeId // ignore: cast_nullable_to_non_nullable
as String,toEmployeeId: null == toEmployeeId ? _self.toEmployeeId : toEmployeeId // ignore: cast_nullable_to_non_nullable
as String,sentAt: null == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as DateTime,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [QuietCheckIn].
extension QuietCheckInPatterns on QuietCheckIn {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuietCheckIn value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuietCheckIn() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuietCheckIn value)  $default,){
final _that = this;
switch (_that) {
case _QuietCheckIn():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuietCheckIn value)?  $default,){
final _that = this;
switch (_that) {
case _QuietCheckIn() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String fromEmployeeId,  String toEmployeeId,  DateTime sentAt,  String mood,  String? message,  bool isRead)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuietCheckIn() when $default != null:
return $default(_that.id,_that.fromEmployeeId,_that.toEmployeeId,_that.sentAt,_that.mood,_that.message,_that.isRead);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String fromEmployeeId,  String toEmployeeId,  DateTime sentAt,  String mood,  String? message,  bool isRead)  $default,) {final _that = this;
switch (_that) {
case _QuietCheckIn():
return $default(_that.id,_that.fromEmployeeId,_that.toEmployeeId,_that.sentAt,_that.mood,_that.message,_that.isRead);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String fromEmployeeId,  String toEmployeeId,  DateTime sentAt,  String mood,  String? message,  bool isRead)?  $default,) {final _that = this;
switch (_that) {
case _QuietCheckIn() when $default != null:
return $default(_that.id,_that.fromEmployeeId,_that.toEmployeeId,_that.sentAt,_that.mood,_that.message,_that.isRead);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuietCheckIn implements QuietCheckIn {
  const _QuietCheckIn({required this.id, required this.fromEmployeeId, required this.toEmployeeId, required this.sentAt, required this.mood, required this.message, required this.isRead});
  factory _QuietCheckIn.fromJson(Map<String, dynamic> json) => _$QuietCheckInFromJson(json);

@override final  String id;
@override final  String fromEmployeeId;
@override final  String toEmployeeId;
@override final  DateTime sentAt;
@override final  String mood;
@override final  String? message;
@override final  bool isRead;

/// Create a copy of QuietCheckIn
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuietCheckInCopyWith<_QuietCheckIn> get copyWith => __$QuietCheckInCopyWithImpl<_QuietCheckIn>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuietCheckInToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuietCheckIn&&(identical(other.id, id) || other.id == id)&&(identical(other.fromEmployeeId, fromEmployeeId) || other.fromEmployeeId == fromEmployeeId)&&(identical(other.toEmployeeId, toEmployeeId) || other.toEmployeeId == toEmployeeId)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.message, message) || other.message == message)&&(identical(other.isRead, isRead) || other.isRead == isRead));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,fromEmployeeId,toEmployeeId,sentAt,mood,message,isRead);
}

@override
String toString() {
    return 'QuietCheckIn(id: $id, fromEmployeeId: $fromEmployeeId, toEmployeeId: $toEmployeeId, sentAt: $sentAt, mood: $mood, message: $message, isRead: $isRead)';
}


}

/// @nodoc
abstract mixin class _$QuietCheckInCopyWith<$Res> implements $QuietCheckInCopyWith<$Res> {
  factory _$QuietCheckInCopyWith(_QuietCheckIn value, $Res Function(_QuietCheckIn) _then) = __$QuietCheckInCopyWithImpl;
@override @useResult
$Res call({
 String id, String fromEmployeeId, String toEmployeeId, DateTime sentAt, String mood, String? message, bool isRead
});




}
/// @nodoc
class __$QuietCheckInCopyWithImpl<$Res>
    implements _$QuietCheckInCopyWith<$Res> {
  __$QuietCheckInCopyWithImpl(this._self, this._then);

  final _QuietCheckIn _self;
  final $Res Function(_QuietCheckIn) _then;

/// Create a copy of QuietCheckIn
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fromEmployeeId = null,Object? toEmployeeId = null,Object? sentAt = null,Object? mood = null,Object? message = freezed,Object? isRead = null,}) {
  return _then(_QuietCheckIn(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,fromEmployeeId: null == fromEmployeeId ? _self.fromEmployeeId : fromEmployeeId // ignore: cast_nullable_to_non_nullable
as String,toEmployeeId: null == toEmployeeId ? _self.toEmployeeId : toEmployeeId // ignore: cast_nullable_to_non_nullable
as String,sentAt: null == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as DateTime,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SendQuietCheckInRequest {

 String get toEmployeeId; String get mood; String? get message;
/// Create a copy of SendQuietCheckInRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SendQuietCheckInRequestCopyWith<SendQuietCheckInRequest> get copyWith => _$SendQuietCheckInRequestCopyWithImpl<SendQuietCheckInRequest>(this as SendQuietCheckInRequest, _$identity);

  /// Serializes this SendQuietCheckInRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SendQuietCheckInRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SendQuietCheckInRequest&&(identical(other.toEmployeeId, _this.toEmployeeId) || other.toEmployeeId == _this.toEmployeeId)&&(identical(other.mood, _this.mood) || other.mood == _this.mood)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SendQuietCheckInRequest;
  return Object.hash(runtimeType,_this.toEmployeeId,_this.mood,_this.message);
}

@override
String toString() {
  final _this = this as SendQuietCheckInRequest;
  return 'SendQuietCheckInRequest(toEmployeeId: ${_this.toEmployeeId}, mood: ${_this.mood}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $SendQuietCheckInRequestCopyWith<$Res>  {
  factory $SendQuietCheckInRequestCopyWith(SendQuietCheckInRequest value, $Res Function(SendQuietCheckInRequest) _then) = _$SendQuietCheckInRequestCopyWithImpl;
@useResult
$Res call({
 String toEmployeeId, String mood, String? message
});




}
/// @nodoc
class _$SendQuietCheckInRequestCopyWithImpl<$Res>
    implements $SendQuietCheckInRequestCopyWith<$Res> {
  _$SendQuietCheckInRequestCopyWithImpl(this._self, this._then);

  final SendQuietCheckInRequest _self;
  final $Res Function(SendQuietCheckInRequest) _then;

/// Create a copy of SendQuietCheckInRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? toEmployeeId = null,Object? mood = null,Object? message = freezed,}) {
  return _then(SendQuietCheckInRequest(
toEmployeeId: null == toEmployeeId ? _self.toEmployeeId : toEmployeeId // ignore: cast_nullable_to_non_nullable
as String,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SendQuietCheckInRequest].
extension SendQuietCheckInRequestPatterns on SendQuietCheckInRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SendQuietCheckInRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SendQuietCheckInRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SendQuietCheckInRequest value)  $default,){
final _that = this;
switch (_that) {
case _SendQuietCheckInRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SendQuietCheckInRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SendQuietCheckInRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String toEmployeeId,  String mood,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SendQuietCheckInRequest() when $default != null:
return $default(_that.toEmployeeId,_that.mood,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String toEmployeeId,  String mood,  String? message)  $default,) {final _that = this;
switch (_that) {
case _SendQuietCheckInRequest():
return $default(_that.toEmployeeId,_that.mood,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String toEmployeeId,  String mood,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _SendQuietCheckInRequest() when $default != null:
return $default(_that.toEmployeeId,_that.mood,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SendQuietCheckInRequest implements SendQuietCheckInRequest {
  const _SendQuietCheckInRequest({required this.toEmployeeId, required this.mood, required this.message});
  factory _SendQuietCheckInRequest.fromJson(Map<String, dynamic> json) => _$SendQuietCheckInRequestFromJson(json);

@override final  String toEmployeeId;
@override final  String mood;
@override final  String? message;

/// Create a copy of SendQuietCheckInRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendQuietCheckInRequestCopyWith<_SendQuietCheckInRequest> get copyWith => __$SendQuietCheckInRequestCopyWithImpl<_SendQuietCheckInRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SendQuietCheckInRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendQuietCheckInRequest&&(identical(other.toEmployeeId, toEmployeeId) || other.toEmployeeId == toEmployeeId)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,toEmployeeId,mood,message);
}

@override
String toString() {
    return 'SendQuietCheckInRequest(toEmployeeId: $toEmployeeId, mood: $mood, message: $message)';
}


}

/// @nodoc
abstract mixin class _$SendQuietCheckInRequestCopyWith<$Res> implements $SendQuietCheckInRequestCopyWith<$Res> {
  factory _$SendQuietCheckInRequestCopyWith(_SendQuietCheckInRequest value, $Res Function(_SendQuietCheckInRequest) _then) = __$SendQuietCheckInRequestCopyWithImpl;
@override @useResult
$Res call({
 String toEmployeeId, String mood, String? message
});




}
/// @nodoc
class __$SendQuietCheckInRequestCopyWithImpl<$Res>
    implements _$SendQuietCheckInRequestCopyWith<$Res> {
  __$SendQuietCheckInRequestCopyWithImpl(this._self, this._then);

  final _SendQuietCheckInRequest _self;
  final $Res Function(_SendQuietCheckInRequest) _then;

/// Create a copy of SendQuietCheckInRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? toEmployeeId = null,Object? mood = null,Object? message = freezed,}) {
  return _then(_SendQuietCheckInRequest(
toEmployeeId: null == toEmployeeId ? _self.toEmployeeId : toEmployeeId // ignore: cast_nullable_to_non_nullable
as String,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TeamMember {

 String get id; String get employeeId; String get fullName; String get role; String get status; DateTime get lastSeen; String? get avatarUrl; bool get isInOverlapWindow;
/// Create a copy of TeamMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamMemberCopyWith<TeamMember> get copyWith => _$TeamMemberCopyWithImpl<TeamMember>(this as TeamMember, _$identity);

  /// Serializes this TeamMember to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TeamMember;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamMember&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.lastSeen, _this.lastSeen) || other.lastSeen == _this.lastSeen)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl)&&(identical(other.isInOverlapWindow, _this.isInOverlapWindow) || other.isInOverlapWindow == _this.isInOverlapWindow));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TeamMember;
  return Object.hash(runtimeType,_this.id,_this.employeeId,_this.fullName,_this.role,_this.status,_this.lastSeen,_this.avatarUrl,_this.isInOverlapWindow);
}

@override
String toString() {
  final _this = this as TeamMember;
  return 'TeamMember(id: ${_this.id}, employeeId: ${_this.employeeId}, fullName: ${_this.fullName}, role: ${_this.role}, status: ${_this.status}, lastSeen: ${_this.lastSeen}, avatarUrl: ${_this.avatarUrl}, isInOverlapWindow: ${_this.isInOverlapWindow})';
}


}

/// @nodoc
abstract mixin class $TeamMemberCopyWith<$Res>  {
  factory $TeamMemberCopyWith(TeamMember value, $Res Function(TeamMember) _then) = _$TeamMemberCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, String fullName, String role, String status, DateTime lastSeen, String? avatarUrl, bool isInOverlapWindow
});




}
/// @nodoc
class _$TeamMemberCopyWithImpl<$Res>
    implements $TeamMemberCopyWith<$Res> {
  _$TeamMemberCopyWithImpl(this._self, this._then);

  final TeamMember _self;
  final $Res Function(TeamMember) _then;

/// Create a copy of TeamMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? fullName = null,Object? role = null,Object? status = null,Object? lastSeen = null,Object? avatarUrl = freezed,Object? isInOverlapWindow = null,}) {
  return _then(TeamMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,lastSeen: null == lastSeen ? _self.lastSeen : lastSeen // ignore: cast_nullable_to_non_nullable
as DateTime,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,isInOverlapWindow: null == isInOverlapWindow ? _self.isInOverlapWindow : isInOverlapWindow // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TeamMember].
extension TeamMemberPatterns on TeamMember {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamMember() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamMember value)  $default,){
final _that = this;
switch (_that) {
case _TeamMember():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamMember value)?  $default,){
final _that = this;
switch (_that) {
case _TeamMember() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  String fullName,  String role,  String status,  DateTime lastSeen,  String? avatarUrl,  bool isInOverlapWindow)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamMember() when $default != null:
return $default(_that.id,_that.employeeId,_that.fullName,_that.role,_that.status,_that.lastSeen,_that.avatarUrl,_that.isInOverlapWindow);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  String fullName,  String role,  String status,  DateTime lastSeen,  String? avatarUrl,  bool isInOverlapWindow)  $default,) {final _that = this;
switch (_that) {
case _TeamMember():
return $default(_that.id,_that.employeeId,_that.fullName,_that.role,_that.status,_that.lastSeen,_that.avatarUrl,_that.isInOverlapWindow);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  String fullName,  String role,  String status,  DateTime lastSeen,  String? avatarUrl,  bool isInOverlapWindow)?  $default,) {final _that = this;
switch (_that) {
case _TeamMember() when $default != null:
return $default(_that.id,_that.employeeId,_that.fullName,_that.role,_that.status,_that.lastSeen,_that.avatarUrl,_that.isInOverlapWindow);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeamMember implements TeamMember {
  const _TeamMember({required this.id, required this.employeeId, required this.fullName, required this.role, required this.status, required this.lastSeen, required this.avatarUrl, required this.isInOverlapWindow});
  factory _TeamMember.fromJson(Map<String, dynamic> json) => _$TeamMemberFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  String fullName;
@override final  String role;
@override final  String status;
@override final  DateTime lastSeen;
@override final  String? avatarUrl;
@override final  bool isInOverlapWindow;

/// Create a copy of TeamMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamMemberCopyWith<_TeamMember> get copyWith => __$TeamMemberCopyWithImpl<_TeamMember>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeamMemberToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamMember&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.role, role) || other.role == role)&&(identical(other.status, status) || other.status == status)&&(identical(other.lastSeen, lastSeen) || other.lastSeen == lastSeen)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.isInOverlapWindow, isInOverlapWindow) || other.isInOverlapWindow == isInOverlapWindow));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,employeeId,fullName,role,status,lastSeen,avatarUrl,isInOverlapWindow);
}

@override
String toString() {
    return 'TeamMember(id: $id, employeeId: $employeeId, fullName: $fullName, role: $role, status: $status, lastSeen: $lastSeen, avatarUrl: $avatarUrl, isInOverlapWindow: $isInOverlapWindow)';
}


}

/// @nodoc
abstract mixin class _$TeamMemberCopyWith<$Res> implements $TeamMemberCopyWith<$Res> {
  factory _$TeamMemberCopyWith(_TeamMember value, $Res Function(_TeamMember) _then) = __$TeamMemberCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, String fullName, String role, String status, DateTime lastSeen, String? avatarUrl, bool isInOverlapWindow
});




}
/// @nodoc
class __$TeamMemberCopyWithImpl<$Res>
    implements _$TeamMemberCopyWith<$Res> {
  __$TeamMemberCopyWithImpl(this._self, this._then);

  final _TeamMember _self;
  final $Res Function(_TeamMember) _then;

/// Create a copy of TeamMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? fullName = null,Object? role = null,Object? status = null,Object? lastSeen = null,Object? avatarUrl = freezed,Object? isInOverlapWindow = null,}) {
  return _then(_TeamMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,lastSeen: null == lastSeen ? _self.lastSeen : lastSeen // ignore: cast_nullable_to_non_nullable
as DateTime,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,isInOverlapWindow: null == isInOverlapWindow ? _self.isInOverlapWindow : isInOverlapWindow // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
