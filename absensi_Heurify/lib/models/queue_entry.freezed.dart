// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'queue_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueueEntry {

 String get id; String get type; Map<String, dynamic> get data; DateTime get createdAt; String get status; bool get isEncrypted;
/// Create a copy of QueueEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QueueEntryCopyWith<QueueEntry> get copyWith => _$QueueEntryCopyWithImpl<QueueEntry>(this as QueueEntry, _$identity);

  /// Serializes this QueueEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QueueEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QueueEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.data, _this.data)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.isEncrypted, _this.isEncrypted) || other.isEncrypted == _this.isEncrypted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QueueEntry;
  return Object.hash(runtimeType,_this.id,_this.type,const DeepCollectionEquality().hash(_this.data),_this.createdAt,_this.status,_this.isEncrypted);
}

@override
String toString() {
  final _this = this as QueueEntry;
  return 'QueueEntry(id: ${_this.id}, type: ${_this.type}, data: ${_this.data}, createdAt: ${_this.createdAt}, status: ${_this.status}, isEncrypted: ${_this.isEncrypted})';
}


}

/// @nodoc
abstract mixin class $QueueEntryCopyWith<$Res>  {
  factory $QueueEntryCopyWith(QueueEntry value, $Res Function(QueueEntry) _then) = _$QueueEntryCopyWithImpl;
@useResult
$Res call({
 String id, String type, Map<String, dynamic> data, DateTime createdAt, String status, bool isEncrypted
});




}
/// @nodoc
class _$QueueEntryCopyWithImpl<$Res>
    implements $QueueEntryCopyWith<$Res> {
  _$QueueEntryCopyWithImpl(this._self, this._then);

  final QueueEntry _self;
  final $Res Function(QueueEntry) _then;

/// Create a copy of QueueEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? data = null,Object? createdAt = null,Object? status = null,Object? isEncrypted = null,}) {
  return _then(QueueEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,isEncrypted: null == isEncrypted ? _self.isEncrypted : isEncrypted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [QueueEntry].
extension QueueEntryPatterns on QueueEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QueueEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QueueEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QueueEntry value)  $default,){
final _that = this;
switch (_that) {
case _QueueEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QueueEntry value)?  $default,){
final _that = this;
switch (_that) {
case _QueueEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String type,  Map<String, dynamic> data,  DateTime createdAt,  String status,  bool isEncrypted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QueueEntry() when $default != null:
return $default(_that.id,_that.type,_that.data,_that.createdAt,_that.status,_that.isEncrypted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String type,  Map<String, dynamic> data,  DateTime createdAt,  String status,  bool isEncrypted)  $default,) {final _that = this;
switch (_that) {
case _QueueEntry():
return $default(_that.id,_that.type,_that.data,_that.createdAt,_that.status,_that.isEncrypted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String type,  Map<String, dynamic> data,  DateTime createdAt,  String status,  bool isEncrypted)?  $default,) {final _that = this;
switch (_that) {
case _QueueEntry() when $default != null:
return $default(_that.id,_that.type,_that.data,_that.createdAt,_that.status,_that.isEncrypted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QueueEntry implements QueueEntry {
  const _QueueEntry({required this.id, required this.type, required  Map<String, dynamic> data, required this.createdAt, this.status = 'pending', this.isEncrypted = false}): _data = data;
  factory _QueueEntry.fromJson(Map<String, dynamic> json) => _$QueueEntryFromJson(json);

@override final  String id;
@override final  String type;
 final  Map<String, dynamic> _data;
@override Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}

@override final  DateTime createdAt;
@override@JsonKey() final  String status;
@override@JsonKey() final  bool isEncrypted;

/// Create a copy of QueueEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QueueEntryCopyWith<_QueueEntry> get copyWith => __$QueueEntryCopyWithImpl<_QueueEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QueueEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QueueEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.data, _data)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.isEncrypted, isEncrypted) || other.isEncrypted == isEncrypted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,const DeepCollectionEquality().hash(_data),createdAt,status,isEncrypted);
}

@override
String toString() {
    return 'QueueEntry(id: $id, type: $type, data: $data, createdAt: $createdAt, status: $status, isEncrypted: $isEncrypted)';
}


}

/// @nodoc
abstract mixin class _$QueueEntryCopyWith<$Res> implements $QueueEntryCopyWith<$Res> {
  factory _$QueueEntryCopyWith(_QueueEntry value, $Res Function(_QueueEntry) _then) = __$QueueEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String type, Map<String, dynamic> data, DateTime createdAt, String status, bool isEncrypted
});




}
/// @nodoc
class __$QueueEntryCopyWithImpl<$Res>
    implements _$QueueEntryCopyWith<$Res> {
  __$QueueEntryCopyWithImpl(this._self, this._then);

  final _QueueEntry _self;
  final $Res Function(_QueueEntry) _then;

/// Create a copy of QueueEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? data = null,Object? createdAt = null,Object? status = null,Object? isEncrypted = null,}) {
  return _then(_QueueEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,isEncrypted: null == isEncrypted ? _self.isEncrypted : isEncrypted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
