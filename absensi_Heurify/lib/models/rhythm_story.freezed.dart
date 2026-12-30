// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rhythm_story.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RhythmStory {

 String get id; DateTime get date; int get totalWorkHours; int get breakMinutes; int get focusSessions; int get quietCheckIns; String get rhythmLevel; bool get streakProtected;
/// Create a copy of RhythmStory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RhythmStoryCopyWith<RhythmStory> get copyWith => _$RhythmStoryCopyWithImpl<RhythmStory>(this as RhythmStory, _$identity);

  /// Serializes this RhythmStory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RhythmStory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RhythmStory&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.totalWorkHours, _this.totalWorkHours) || other.totalWorkHours == _this.totalWorkHours)&&(identical(other.breakMinutes, _this.breakMinutes) || other.breakMinutes == _this.breakMinutes)&&(identical(other.focusSessions, _this.focusSessions) || other.focusSessions == _this.focusSessions)&&(identical(other.quietCheckIns, _this.quietCheckIns) || other.quietCheckIns == _this.quietCheckIns)&&(identical(other.rhythmLevel, _this.rhythmLevel) || other.rhythmLevel == _this.rhythmLevel)&&(identical(other.streakProtected, _this.streakProtected) || other.streakProtected == _this.streakProtected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RhythmStory;
  return Object.hash(runtimeType,_this.id,_this.date,_this.totalWorkHours,_this.breakMinutes,_this.focusSessions,_this.quietCheckIns,_this.rhythmLevel,_this.streakProtected);
}

@override
String toString() {
  final _this = this as RhythmStory;
  return 'RhythmStory(id: ${_this.id}, date: ${_this.date}, totalWorkHours: ${_this.totalWorkHours}, breakMinutes: ${_this.breakMinutes}, focusSessions: ${_this.focusSessions}, quietCheckIns: ${_this.quietCheckIns}, rhythmLevel: ${_this.rhythmLevel}, streakProtected: ${_this.streakProtected})';
}


}

/// @nodoc
abstract mixin class $RhythmStoryCopyWith<$Res>  {
  factory $RhythmStoryCopyWith(RhythmStory value, $Res Function(RhythmStory) _then) = _$RhythmStoryCopyWithImpl;
@useResult
$Res call({
 String id, DateTime date, int totalWorkHours, int breakMinutes, int focusSessions, int quietCheckIns, String rhythmLevel, bool streakProtected
});




}
/// @nodoc
class _$RhythmStoryCopyWithImpl<$Res>
    implements $RhythmStoryCopyWith<$Res> {
  _$RhythmStoryCopyWithImpl(this._self, this._then);

  final RhythmStory _self;
  final $Res Function(RhythmStory) _then;

/// Create a copy of RhythmStory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = null,Object? totalWorkHours = null,Object? breakMinutes = null,Object? focusSessions = null,Object? quietCheckIns = null,Object? rhythmLevel = null,Object? streakProtected = null,}) {
  return _then(RhythmStory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,totalWorkHours: null == totalWorkHours ? _self.totalWorkHours : totalWorkHours // ignore: cast_nullable_to_non_nullable
as int,breakMinutes: null == breakMinutes ? _self.breakMinutes : breakMinutes // ignore: cast_nullable_to_non_nullable
as int,focusSessions: null == focusSessions ? _self.focusSessions : focusSessions // ignore: cast_nullable_to_non_nullable
as int,quietCheckIns: null == quietCheckIns ? _self.quietCheckIns : quietCheckIns // ignore: cast_nullable_to_non_nullable
as int,rhythmLevel: null == rhythmLevel ? _self.rhythmLevel : rhythmLevel // ignore: cast_nullable_to_non_nullable
as String,streakProtected: null == streakProtected ? _self.streakProtected : streakProtected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [RhythmStory].
extension RhythmStoryPatterns on RhythmStory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RhythmStory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RhythmStory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RhythmStory value)  $default,){
final _that = this;
switch (_that) {
case _RhythmStory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RhythmStory value)?  $default,){
final _that = this;
switch (_that) {
case _RhythmStory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime date,  int totalWorkHours,  int breakMinutes,  int focusSessions,  int quietCheckIns,  String rhythmLevel,  bool streakProtected)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RhythmStory() when $default != null:
return $default(_that.id,_that.date,_that.totalWorkHours,_that.breakMinutes,_that.focusSessions,_that.quietCheckIns,_that.rhythmLevel,_that.streakProtected);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime date,  int totalWorkHours,  int breakMinutes,  int focusSessions,  int quietCheckIns,  String rhythmLevel,  bool streakProtected)  $default,) {final _that = this;
switch (_that) {
case _RhythmStory():
return $default(_that.id,_that.date,_that.totalWorkHours,_that.breakMinutes,_that.focusSessions,_that.quietCheckIns,_that.rhythmLevel,_that.streakProtected);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime date,  int totalWorkHours,  int breakMinutes,  int focusSessions,  int quietCheckIns,  String rhythmLevel,  bool streakProtected)?  $default,) {final _that = this;
switch (_that) {
case _RhythmStory() when $default != null:
return $default(_that.id,_that.date,_that.totalWorkHours,_that.breakMinutes,_that.focusSessions,_that.quietCheckIns,_that.rhythmLevel,_that.streakProtected);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RhythmStory implements RhythmStory {
  const _RhythmStory({required this.id, required this.date, required this.totalWorkHours, required this.breakMinutes, required this.focusSessions, required this.quietCheckIns, required this.rhythmLevel, this.streakProtected = false});
  factory _RhythmStory.fromJson(Map<String, dynamic> json) => _$RhythmStoryFromJson(json);

@override final  String id;
@override final  DateTime date;
@override final  int totalWorkHours;
@override final  int breakMinutes;
@override final  int focusSessions;
@override final  int quietCheckIns;
@override final  String rhythmLevel;
@override@JsonKey() final  bool streakProtected;

/// Create a copy of RhythmStory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RhythmStoryCopyWith<_RhythmStory> get copyWith => __$RhythmStoryCopyWithImpl<_RhythmStory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RhythmStoryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RhythmStory&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.totalWorkHours, totalWorkHours) || other.totalWorkHours == totalWorkHours)&&(identical(other.breakMinutes, breakMinutes) || other.breakMinutes == breakMinutes)&&(identical(other.focusSessions, focusSessions) || other.focusSessions == focusSessions)&&(identical(other.quietCheckIns, quietCheckIns) || other.quietCheckIns == quietCheckIns)&&(identical(other.rhythmLevel, rhythmLevel) || other.rhythmLevel == rhythmLevel)&&(identical(other.streakProtected, streakProtected) || other.streakProtected == streakProtected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,date,totalWorkHours,breakMinutes,focusSessions,quietCheckIns,rhythmLevel,streakProtected);
}

@override
String toString() {
    return 'RhythmStory(id: $id, date: $date, totalWorkHours: $totalWorkHours, breakMinutes: $breakMinutes, focusSessions: $focusSessions, quietCheckIns: $quietCheckIns, rhythmLevel: $rhythmLevel, streakProtected: $streakProtected)';
}


}

/// @nodoc
abstract mixin class _$RhythmStoryCopyWith<$Res> implements $RhythmStoryCopyWith<$Res> {
  factory _$RhythmStoryCopyWith(_RhythmStory value, $Res Function(_RhythmStory) _then) = __$RhythmStoryCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime date, int totalWorkHours, int breakMinutes, int focusSessions, int quietCheckIns, String rhythmLevel, bool streakProtected
});




}
/// @nodoc
class __$RhythmStoryCopyWithImpl<$Res>
    implements _$RhythmStoryCopyWith<$Res> {
  __$RhythmStoryCopyWithImpl(this._self, this._then);

  final _RhythmStory _self;
  final $Res Function(_RhythmStory) _then;

/// Create a copy of RhythmStory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = null,Object? totalWorkHours = null,Object? breakMinutes = null,Object? focusSessions = null,Object? quietCheckIns = null,Object? rhythmLevel = null,Object? streakProtected = null,}) {
  return _then(_RhythmStory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,totalWorkHours: null == totalWorkHours ? _self.totalWorkHours : totalWorkHours // ignore: cast_nullable_to_non_nullable
as int,breakMinutes: null == breakMinutes ? _self.breakMinutes : breakMinutes // ignore: cast_nullable_to_non_nullable
as int,focusSessions: null == focusSessions ? _self.focusSessions : focusSessions // ignore: cast_nullable_to_non_nullable
as int,quietCheckIns: null == quietCheckIns ? _self.quietCheckIns : quietCheckIns // ignore: cast_nullable_to_non_nullable
as int,rhythmLevel: null == rhythmLevel ? _self.rhythmLevel : rhythmLevel // ignore: cast_nullable_to_non_nullable
as String,streakProtected: null == streakProtected ? _self.streakProtected : streakProtected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
