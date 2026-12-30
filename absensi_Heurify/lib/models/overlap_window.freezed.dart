// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'overlap_window.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OverlapWindow {

 String get id; List<String> get memberIds; DateTime get startTime; DateTime get endTime; double get overlapScore;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverlapWindow&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.memberIds, _this.memberIds)&&(identical(other.startTime, _this.startTime) || other.startTime == _this.startTime)&&(identical(other.endTime, _this.endTime) || other.endTime == _this.endTime)&&(identical(other.overlapScore, _this.overlapScore) || other.overlapScore == _this.overlapScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OverlapWindow;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.memberIds),_this.startTime,_this.endTime,_this.overlapScore);
}

@override
String toString() {
  final _this = this as OverlapWindow;
  return 'OverlapWindow(id: ${_this.id}, memberIds: ${_this.memberIds}, startTime: ${_this.startTime}, endTime: ${_this.endTime}, overlapScore: ${_this.overlapScore})';
}


}

/// @nodoc
abstract mixin class $OverlapWindowCopyWith<$Res>  {
  factory $OverlapWindowCopyWith(OverlapWindow value, $Res Function(OverlapWindow) _then) = _$OverlapWindowCopyWithImpl;
@useResult
$Res call({
 String id, List<String> memberIds, DateTime startTime, DateTime endTime, double overlapScore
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? memberIds = null,Object? startTime = null,Object? endTime = null,Object? overlapScore = null,}) {
  return _then(OverlapWindow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,memberIds: null == memberIds ? _self.memberIds : memberIds // ignore: cast_nullable_to_non_nullable
as List<String>,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime,overlapScore: null == overlapScore ? _self.overlapScore : overlapScore // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  List<String> memberIds,  DateTime startTime,  DateTime endTime,  double overlapScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverlapWindow() when $default != null:
return $default(_that.id,_that.memberIds,_that.startTime,_that.endTime,_that.overlapScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  List<String> memberIds,  DateTime startTime,  DateTime endTime,  double overlapScore)  $default,) {final _that = this;
switch (_that) {
case _OverlapWindow():
return $default(_that.id,_that.memberIds,_that.startTime,_that.endTime,_that.overlapScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  List<String> memberIds,  DateTime startTime,  DateTime endTime,  double overlapScore)?  $default,) {final _that = this;
switch (_that) {
case _OverlapWindow() when $default != null:
return $default(_that.id,_that.memberIds,_that.startTime,_that.endTime,_that.overlapScore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OverlapWindow implements OverlapWindow {
  const _OverlapWindow({required this.id, required  List<String> memberIds, required this.startTime, required this.endTime, required this.overlapScore}): _memberIds = memberIds;
  factory _OverlapWindow.fromJson(Map<String, dynamic> json) => _$OverlapWindowFromJson(json);

@override final  String id;
 final  List<String> _memberIds;
@override List<String> get memberIds {
  if (_memberIds is EqualUnmodifiableListView) return _memberIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_memberIds);
}

@override final  DateTime startTime;
@override final  DateTime endTime;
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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverlapWindow&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.memberIds, _memberIds)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.overlapScore, overlapScore) || other.overlapScore == overlapScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_memberIds),startTime,endTime,overlapScore);
}

@override
String toString() {
    return 'OverlapWindow(id: $id, memberIds: $memberIds, startTime: $startTime, endTime: $endTime, overlapScore: $overlapScore)';
}


}

/// @nodoc
abstract mixin class _$OverlapWindowCopyWith<$Res> implements $OverlapWindowCopyWith<$Res> {
  factory _$OverlapWindowCopyWith(_OverlapWindow value, $Res Function(_OverlapWindow) _then) = __$OverlapWindowCopyWithImpl;
@override @useResult
$Res call({
 String id, List<String> memberIds, DateTime startTime, DateTime endTime, double overlapScore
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? memberIds = null,Object? startTime = null,Object? endTime = null,Object? overlapScore = null,}) {
  return _then(_OverlapWindow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,memberIds: null == memberIds ? _self._memberIds : memberIds // ignore: cast_nullable_to_non_nullable
as List<String>,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime,overlapScore: null == overlapScore ? _self.overlapScore : overlapScore // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
