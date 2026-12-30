// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progressive_trust_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProgressiveTrust {

 String get id; String get employeeId; int get trustScore; String get trustLevel; int get graceQueueEntries; int get syncedEntries; int get pendingEntries; DateTime get lastSyncAt; List<String> get trustFactors; List<String> get improvementSuggestions;
/// Create a copy of ProgressiveTrust
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressiveTrustCopyWith<ProgressiveTrust> get copyWith => _$ProgressiveTrustCopyWithImpl<ProgressiveTrust>(this as ProgressiveTrust, _$identity);

  /// Serializes this ProgressiveTrust to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ProgressiveTrust;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgressiveTrust&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.trustScore, _this.trustScore) || other.trustScore == _this.trustScore)&&(identical(other.trustLevel, _this.trustLevel) || other.trustLevel == _this.trustLevel)&&(identical(other.graceQueueEntries, _this.graceQueueEntries) || other.graceQueueEntries == _this.graceQueueEntries)&&(identical(other.syncedEntries, _this.syncedEntries) || other.syncedEntries == _this.syncedEntries)&&(identical(other.pendingEntries, _this.pendingEntries) || other.pendingEntries == _this.pendingEntries)&&(identical(other.lastSyncAt, _this.lastSyncAt) || other.lastSyncAt == _this.lastSyncAt)&&const DeepCollectionEquality().equals(other.trustFactors, _this.trustFactors)&&const DeepCollectionEquality().equals(other.improvementSuggestions, _this.improvementSuggestions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ProgressiveTrust;
  return Object.hash(runtimeType,_this.id,_this.employeeId,_this.trustScore,_this.trustLevel,_this.graceQueueEntries,_this.syncedEntries,_this.pendingEntries,_this.lastSyncAt,const DeepCollectionEquality().hash(_this.trustFactors),const DeepCollectionEquality().hash(_this.improvementSuggestions));
}

@override
String toString() {
  final _this = this as ProgressiveTrust;
  return 'ProgressiveTrust(id: ${_this.id}, employeeId: ${_this.employeeId}, trustScore: ${_this.trustScore}, trustLevel: ${_this.trustLevel}, graceQueueEntries: ${_this.graceQueueEntries}, syncedEntries: ${_this.syncedEntries}, pendingEntries: ${_this.pendingEntries}, lastSyncAt: ${_this.lastSyncAt}, trustFactors: ${_this.trustFactors}, improvementSuggestions: ${_this.improvementSuggestions})';
}


}

/// @nodoc
abstract mixin class $ProgressiveTrustCopyWith<$Res>  {
  factory $ProgressiveTrustCopyWith(ProgressiveTrust value, $Res Function(ProgressiveTrust) _then) = _$ProgressiveTrustCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, int trustScore, String trustLevel, int graceQueueEntries, int syncedEntries, int pendingEntries, DateTime lastSyncAt, List<String> trustFactors, List<String> improvementSuggestions
});




}
/// @nodoc
class _$ProgressiveTrustCopyWithImpl<$Res>
    implements $ProgressiveTrustCopyWith<$Res> {
  _$ProgressiveTrustCopyWithImpl(this._self, this._then);

  final ProgressiveTrust _self;
  final $Res Function(ProgressiveTrust) _then;

/// Create a copy of ProgressiveTrust
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? trustScore = null,Object? trustLevel = null,Object? graceQueueEntries = null,Object? syncedEntries = null,Object? pendingEntries = null,Object? lastSyncAt = null,Object? trustFactors = null,Object? improvementSuggestions = null,}) {
  return _then(ProgressiveTrust(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,trustScore: null == trustScore ? _self.trustScore : trustScore // ignore: cast_nullable_to_non_nullable
as int,trustLevel: null == trustLevel ? _self.trustLevel : trustLevel // ignore: cast_nullable_to_non_nullable
as String,graceQueueEntries: null == graceQueueEntries ? _self.graceQueueEntries : graceQueueEntries // ignore: cast_nullable_to_non_nullable
as int,syncedEntries: null == syncedEntries ? _self.syncedEntries : syncedEntries // ignore: cast_nullable_to_non_nullable
as int,pendingEntries: null == pendingEntries ? _self.pendingEntries : pendingEntries // ignore: cast_nullable_to_non_nullable
as int,lastSyncAt: null == lastSyncAt ? _self.lastSyncAt : lastSyncAt // ignore: cast_nullable_to_non_nullable
as DateTime,trustFactors: null == trustFactors ? _self.trustFactors : trustFactors // ignore: cast_nullable_to_non_nullable
as List<String>,improvementSuggestions: null == improvementSuggestions ? _self.improvementSuggestions : improvementSuggestions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProgressiveTrust].
extension ProgressiveTrustPatterns on ProgressiveTrust {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgressiveTrust value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgressiveTrust() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgressiveTrust value)  $default,){
final _that = this;
switch (_that) {
case _ProgressiveTrust():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgressiveTrust value)?  $default,){
final _that = this;
switch (_that) {
case _ProgressiveTrust() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  int trustScore,  String trustLevel,  int graceQueueEntries,  int syncedEntries,  int pendingEntries,  DateTime lastSyncAt,  List<String> trustFactors,  List<String> improvementSuggestions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgressiveTrust() when $default != null:
return $default(_that.id,_that.employeeId,_that.trustScore,_that.trustLevel,_that.graceQueueEntries,_that.syncedEntries,_that.pendingEntries,_that.lastSyncAt,_that.trustFactors,_that.improvementSuggestions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  int trustScore,  String trustLevel,  int graceQueueEntries,  int syncedEntries,  int pendingEntries,  DateTime lastSyncAt,  List<String> trustFactors,  List<String> improvementSuggestions)  $default,) {final _that = this;
switch (_that) {
case _ProgressiveTrust():
return $default(_that.id,_that.employeeId,_that.trustScore,_that.trustLevel,_that.graceQueueEntries,_that.syncedEntries,_that.pendingEntries,_that.lastSyncAt,_that.trustFactors,_that.improvementSuggestions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  int trustScore,  String trustLevel,  int graceQueueEntries,  int syncedEntries,  int pendingEntries,  DateTime lastSyncAt,  List<String> trustFactors,  List<String> improvementSuggestions)?  $default,) {final _that = this;
switch (_that) {
case _ProgressiveTrust() when $default != null:
return $default(_that.id,_that.employeeId,_that.trustScore,_that.trustLevel,_that.graceQueueEntries,_that.syncedEntries,_that.pendingEntries,_that.lastSyncAt,_that.trustFactors,_that.improvementSuggestions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProgressiveTrust implements ProgressiveTrust {
  const _ProgressiveTrust({required this.id, required this.employeeId, required this.trustScore, required this.trustLevel, required this.graceQueueEntries, required this.syncedEntries, required this.pendingEntries, required this.lastSyncAt, required  List<String> trustFactors, required  List<String> improvementSuggestions}): _trustFactors = trustFactors,_improvementSuggestions = improvementSuggestions;
  factory _ProgressiveTrust.fromJson(Map<String, dynamic> json) => _$ProgressiveTrustFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  int trustScore;
@override final  String trustLevel;
@override final  int graceQueueEntries;
@override final  int syncedEntries;
@override final  int pendingEntries;
@override final  DateTime lastSyncAt;
 final  List<String> _trustFactors;
@override List<String> get trustFactors {
  if (_trustFactors is EqualUnmodifiableListView) return _trustFactors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trustFactors);
}

 final  List<String> _improvementSuggestions;
@override List<String> get improvementSuggestions {
  if (_improvementSuggestions is EqualUnmodifiableListView) return _improvementSuggestions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_improvementSuggestions);
}


/// Create a copy of ProgressiveTrust
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgressiveTrustCopyWith<_ProgressiveTrust> get copyWith => __$ProgressiveTrustCopyWithImpl<_ProgressiveTrust>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProgressiveTrustToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgressiveTrust&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.trustScore, trustScore) || other.trustScore == trustScore)&&(identical(other.trustLevel, trustLevel) || other.trustLevel == trustLevel)&&(identical(other.graceQueueEntries, graceQueueEntries) || other.graceQueueEntries == graceQueueEntries)&&(identical(other.syncedEntries, syncedEntries) || other.syncedEntries == syncedEntries)&&(identical(other.pendingEntries, pendingEntries) || other.pendingEntries == pendingEntries)&&(identical(other.lastSyncAt, lastSyncAt) || other.lastSyncAt == lastSyncAt)&&const DeepCollectionEquality().equals(other.trustFactors, _trustFactors)&&const DeepCollectionEquality().equals(other.improvementSuggestions, _improvementSuggestions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,employeeId,trustScore,trustLevel,graceQueueEntries,syncedEntries,pendingEntries,lastSyncAt,const DeepCollectionEquality().hash(_trustFactors),const DeepCollectionEquality().hash(_improvementSuggestions));
}

@override
String toString() {
    return 'ProgressiveTrust(id: $id, employeeId: $employeeId, trustScore: $trustScore, trustLevel: $trustLevel, graceQueueEntries: $graceQueueEntries, syncedEntries: $syncedEntries, pendingEntries: $pendingEntries, lastSyncAt: $lastSyncAt, trustFactors: $trustFactors, improvementSuggestions: $improvementSuggestions)';
}


}

/// @nodoc
abstract mixin class _$ProgressiveTrustCopyWith<$Res> implements $ProgressiveTrustCopyWith<$Res> {
  factory _$ProgressiveTrustCopyWith(_ProgressiveTrust value, $Res Function(_ProgressiveTrust) _then) = __$ProgressiveTrustCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, int trustScore, String trustLevel, int graceQueueEntries, int syncedEntries, int pendingEntries, DateTime lastSyncAt, List<String> trustFactors, List<String> improvementSuggestions
});




}
/// @nodoc
class __$ProgressiveTrustCopyWithImpl<$Res>
    implements _$ProgressiveTrustCopyWith<$Res> {
  __$ProgressiveTrustCopyWithImpl(this._self, this._then);

  final _ProgressiveTrust _self;
  final $Res Function(_ProgressiveTrust) _then;

/// Create a copy of ProgressiveTrust
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? trustScore = null,Object? trustLevel = null,Object? graceQueueEntries = null,Object? syncedEntries = null,Object? pendingEntries = null,Object? lastSyncAt = null,Object? trustFactors = null,Object? improvementSuggestions = null,}) {
  return _then(_ProgressiveTrust(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,trustScore: null == trustScore ? _self.trustScore : trustScore // ignore: cast_nullable_to_non_nullable
as int,trustLevel: null == trustLevel ? _self.trustLevel : trustLevel // ignore: cast_nullable_to_non_nullable
as String,graceQueueEntries: null == graceQueueEntries ? _self.graceQueueEntries : graceQueueEntries // ignore: cast_nullable_to_non_nullable
as int,syncedEntries: null == syncedEntries ? _self.syncedEntries : syncedEntries // ignore: cast_nullable_to_non_nullable
as int,pendingEntries: null == pendingEntries ? _self.pendingEntries : pendingEntries // ignore: cast_nullable_to_non_nullable
as int,lastSyncAt: null == lastSyncAt ? _self.lastSyncAt : lastSyncAt // ignore: cast_nullable_to_non_nullable
as DateTime,trustFactors: null == trustFactors ? _self._trustFactors : trustFactors // ignore: cast_nullable_to_non_nullable
as List<String>,improvementSuggestions: null == improvementSuggestions ? _self._improvementSuggestions : improvementSuggestions // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$GraceQueueEntry {

 String get id; String get employeeId; String get eventType; DateTime get eventTime; String get localData; String? get serverData; String get syncStatus; DateTime get createdAt; DateTime? get syncedAt; String? get conflictReason;
/// Create a copy of GraceQueueEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GraceQueueEntryCopyWith<GraceQueueEntry> get copyWith => _$GraceQueueEntryCopyWithImpl<GraceQueueEntry>(this as GraceQueueEntry, _$identity);

  /// Serializes this GraceQueueEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GraceQueueEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GraceQueueEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.eventType, _this.eventType) || other.eventType == _this.eventType)&&(identical(other.eventTime, _this.eventTime) || other.eventTime == _this.eventTime)&&(identical(other.localData, _this.localData) || other.localData == _this.localData)&&(identical(other.serverData, _this.serverData) || other.serverData == _this.serverData)&&(identical(other.syncStatus, _this.syncStatus) || other.syncStatus == _this.syncStatus)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.syncedAt, _this.syncedAt) || other.syncedAt == _this.syncedAt)&&(identical(other.conflictReason, _this.conflictReason) || other.conflictReason == _this.conflictReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GraceQueueEntry;
  return Object.hash(runtimeType,_this.id,_this.employeeId,_this.eventType,_this.eventTime,_this.localData,_this.serverData,_this.syncStatus,_this.createdAt,_this.syncedAt,_this.conflictReason);
}

@override
String toString() {
  final _this = this as GraceQueueEntry;
  return 'GraceQueueEntry(id: ${_this.id}, employeeId: ${_this.employeeId}, eventType: ${_this.eventType}, eventTime: ${_this.eventTime}, localData: ${_this.localData}, serverData: ${_this.serverData}, syncStatus: ${_this.syncStatus}, createdAt: ${_this.createdAt}, syncedAt: ${_this.syncedAt}, conflictReason: ${_this.conflictReason})';
}


}

/// @nodoc
abstract mixin class $GraceQueueEntryCopyWith<$Res>  {
  factory $GraceQueueEntryCopyWith(GraceQueueEntry value, $Res Function(GraceQueueEntry) _then) = _$GraceQueueEntryCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, String eventType, DateTime eventTime, String localData, String? serverData, String syncStatus, DateTime createdAt, DateTime? syncedAt, String? conflictReason
});




}
/// @nodoc
class _$GraceQueueEntryCopyWithImpl<$Res>
    implements $GraceQueueEntryCopyWith<$Res> {
  _$GraceQueueEntryCopyWithImpl(this._self, this._then);

  final GraceQueueEntry _self;
  final $Res Function(GraceQueueEntry) _then;

/// Create a copy of GraceQueueEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? eventType = null,Object? eventTime = null,Object? localData = null,Object? serverData = freezed,Object? syncStatus = null,Object? createdAt = null,Object? syncedAt = freezed,Object? conflictReason = freezed,}) {
  return _then(GraceQueueEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as String,eventTime: null == eventTime ? _self.eventTime : eventTime // ignore: cast_nullable_to_non_nullable
as DateTime,localData: null == localData ? _self.localData : localData // ignore: cast_nullable_to_non_nullable
as String,serverData: freezed == serverData ? _self.serverData : serverData // ignore: cast_nullable_to_non_nullable
as String?,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncedAt: freezed == syncedAt ? _self.syncedAt : syncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,conflictReason: freezed == conflictReason ? _self.conflictReason : conflictReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GraceQueueEntry].
extension GraceQueueEntryPatterns on GraceQueueEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GraceQueueEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GraceQueueEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GraceQueueEntry value)  $default,){
final _that = this;
switch (_that) {
case _GraceQueueEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GraceQueueEntry value)?  $default,){
final _that = this;
switch (_that) {
case _GraceQueueEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  String eventType,  DateTime eventTime,  String localData,  String? serverData,  String syncStatus,  DateTime createdAt,  DateTime? syncedAt,  String? conflictReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GraceQueueEntry() when $default != null:
return $default(_that.id,_that.employeeId,_that.eventType,_that.eventTime,_that.localData,_that.serverData,_that.syncStatus,_that.createdAt,_that.syncedAt,_that.conflictReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  String eventType,  DateTime eventTime,  String localData,  String? serverData,  String syncStatus,  DateTime createdAt,  DateTime? syncedAt,  String? conflictReason)  $default,) {final _that = this;
switch (_that) {
case _GraceQueueEntry():
return $default(_that.id,_that.employeeId,_that.eventType,_that.eventTime,_that.localData,_that.serverData,_that.syncStatus,_that.createdAt,_that.syncedAt,_that.conflictReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  String eventType,  DateTime eventTime,  String localData,  String? serverData,  String syncStatus,  DateTime createdAt,  DateTime? syncedAt,  String? conflictReason)?  $default,) {final _that = this;
switch (_that) {
case _GraceQueueEntry() when $default != null:
return $default(_that.id,_that.employeeId,_that.eventType,_that.eventTime,_that.localData,_that.serverData,_that.syncStatus,_that.createdAt,_that.syncedAt,_that.conflictReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GraceQueueEntry implements GraceQueueEntry {
  const _GraceQueueEntry({required this.id, required this.employeeId, required this.eventType, required this.eventTime, required this.localData, required this.serverData, required this.syncStatus, required this.createdAt, required this.syncedAt, required this.conflictReason});
  factory _GraceQueueEntry.fromJson(Map<String, dynamic> json) => _$GraceQueueEntryFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  String eventType;
@override final  DateTime eventTime;
@override final  String localData;
@override final  String? serverData;
@override final  String syncStatus;
@override final  DateTime createdAt;
@override final  DateTime? syncedAt;
@override final  String? conflictReason;

/// Create a copy of GraceQueueEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GraceQueueEntryCopyWith<_GraceQueueEntry> get copyWith => __$GraceQueueEntryCopyWithImpl<_GraceQueueEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GraceQueueEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GraceQueueEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.eventType, eventType) || other.eventType == eventType)&&(identical(other.eventTime, eventTime) || other.eventTime == eventTime)&&(identical(other.localData, localData) || other.localData == localData)&&(identical(other.serverData, serverData) || other.serverData == serverData)&&(identical(other.syncStatus, syncStatus) || other.syncStatus == syncStatus)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.syncedAt, syncedAt) || other.syncedAt == syncedAt)&&(identical(other.conflictReason, conflictReason) || other.conflictReason == conflictReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,employeeId,eventType,eventTime,localData,serverData,syncStatus,createdAt,syncedAt,conflictReason);
}

@override
String toString() {
    return 'GraceQueueEntry(id: $id, employeeId: $employeeId, eventType: $eventType, eventTime: $eventTime, localData: $localData, serverData: $serverData, syncStatus: $syncStatus, createdAt: $createdAt, syncedAt: $syncedAt, conflictReason: $conflictReason)';
}


}

/// @nodoc
abstract mixin class _$GraceQueueEntryCopyWith<$Res> implements $GraceQueueEntryCopyWith<$Res> {
  factory _$GraceQueueEntryCopyWith(_GraceQueueEntry value, $Res Function(_GraceQueueEntry) _then) = __$GraceQueueEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, String eventType, DateTime eventTime, String localData, String? serverData, String syncStatus, DateTime createdAt, DateTime? syncedAt, String? conflictReason
});




}
/// @nodoc
class __$GraceQueueEntryCopyWithImpl<$Res>
    implements _$GraceQueueEntryCopyWith<$Res> {
  __$GraceQueueEntryCopyWithImpl(this._self, this._then);

  final _GraceQueueEntry _self;
  final $Res Function(_GraceQueueEntry) _then;

/// Create a copy of GraceQueueEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? eventType = null,Object? eventTime = null,Object? localData = null,Object? serverData = freezed,Object? syncStatus = null,Object? createdAt = null,Object? syncedAt = freezed,Object? conflictReason = freezed,}) {
  return _then(_GraceQueueEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as String,eventTime: null == eventTime ? _self.eventTime : eventTime // ignore: cast_nullable_to_non_nullable
as DateTime,localData: null == localData ? _self.localData : localData // ignore: cast_nullable_to_non_nullable
as String,serverData: freezed == serverData ? _self.serverData : serverData // ignore: cast_nullable_to_non_nullable
as String?,syncStatus: null == syncStatus ? _self.syncStatus : syncStatus // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,syncedAt: freezed == syncedAt ? _self.syncedAt : syncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,conflictReason: freezed == conflictReason ? _self.conflictReason : conflictReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SyncGraceQueueRequest {

 String get employeeId; DateTime get lastSyncAt; List<String> get pendingEntryIds;
/// Create a copy of SyncGraceQueueRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncGraceQueueRequestCopyWith<SyncGraceQueueRequest> get copyWith => _$SyncGraceQueueRequestCopyWithImpl<SyncGraceQueueRequest>(this as SyncGraceQueueRequest, _$identity);

  /// Serializes this SyncGraceQueueRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SyncGraceQueueRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncGraceQueueRequest&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.lastSyncAt, _this.lastSyncAt) || other.lastSyncAt == _this.lastSyncAt)&&const DeepCollectionEquality().equals(other.pendingEntryIds, _this.pendingEntryIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SyncGraceQueueRequest;
  return Object.hash(runtimeType,_this.employeeId,_this.lastSyncAt,const DeepCollectionEquality().hash(_this.pendingEntryIds));
}

@override
String toString() {
  final _this = this as SyncGraceQueueRequest;
  return 'SyncGraceQueueRequest(employeeId: ${_this.employeeId}, lastSyncAt: ${_this.lastSyncAt}, pendingEntryIds: ${_this.pendingEntryIds})';
}


}

/// @nodoc
abstract mixin class $SyncGraceQueueRequestCopyWith<$Res>  {
  factory $SyncGraceQueueRequestCopyWith(SyncGraceQueueRequest value, $Res Function(SyncGraceQueueRequest) _then) = _$SyncGraceQueueRequestCopyWithImpl;
@useResult
$Res call({
 String employeeId, DateTime lastSyncAt, List<String> pendingEntryIds
});




}
/// @nodoc
class _$SyncGraceQueueRequestCopyWithImpl<$Res>
    implements $SyncGraceQueueRequestCopyWith<$Res> {
  _$SyncGraceQueueRequestCopyWithImpl(this._self, this._then);

  final SyncGraceQueueRequest _self;
  final $Res Function(SyncGraceQueueRequest) _then;

/// Create a copy of SyncGraceQueueRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = null,Object? lastSyncAt = null,Object? pendingEntryIds = null,}) {
  return _then(SyncGraceQueueRequest(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,lastSyncAt: null == lastSyncAt ? _self.lastSyncAt : lastSyncAt // ignore: cast_nullable_to_non_nullable
as DateTime,pendingEntryIds: null == pendingEntryIds ? _self.pendingEntryIds : pendingEntryIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [SyncGraceQueueRequest].
extension SyncGraceQueueRequestPatterns on SyncGraceQueueRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SyncGraceQueueRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SyncGraceQueueRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SyncGraceQueueRequest value)  $default,){
final _that = this;
switch (_that) {
case _SyncGraceQueueRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SyncGraceQueueRequest value)?  $default,){
final _that = this;
switch (_that) {
case _SyncGraceQueueRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String employeeId,  DateTime lastSyncAt,  List<String> pendingEntryIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SyncGraceQueueRequest() when $default != null:
return $default(_that.employeeId,_that.lastSyncAt,_that.pendingEntryIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String employeeId,  DateTime lastSyncAt,  List<String> pendingEntryIds)  $default,) {final _that = this;
switch (_that) {
case _SyncGraceQueueRequest():
return $default(_that.employeeId,_that.lastSyncAt,_that.pendingEntryIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String employeeId,  DateTime lastSyncAt,  List<String> pendingEntryIds)?  $default,) {final _that = this;
switch (_that) {
case _SyncGraceQueueRequest() when $default != null:
return $default(_that.employeeId,_that.lastSyncAt,_that.pendingEntryIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SyncGraceQueueRequest implements SyncGraceQueueRequest {
  const _SyncGraceQueueRequest({required this.employeeId, required this.lastSyncAt, required  List<String> pendingEntryIds}): _pendingEntryIds = pendingEntryIds;
  factory _SyncGraceQueueRequest.fromJson(Map<String, dynamic> json) => _$SyncGraceQueueRequestFromJson(json);

@override final  String employeeId;
@override final  DateTime lastSyncAt;
 final  List<String> _pendingEntryIds;
@override List<String> get pendingEntryIds {
  if (_pendingEntryIds is EqualUnmodifiableListView) return _pendingEntryIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pendingEntryIds);
}


/// Create a copy of SyncGraceQueueRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SyncGraceQueueRequestCopyWith<_SyncGraceQueueRequest> get copyWith => __$SyncGraceQueueRequestCopyWithImpl<_SyncGraceQueueRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SyncGraceQueueRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SyncGraceQueueRequest&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.lastSyncAt, lastSyncAt) || other.lastSyncAt == lastSyncAt)&&const DeepCollectionEquality().equals(other.pendingEntryIds, _pendingEntryIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,employeeId,lastSyncAt,const DeepCollectionEquality().hash(_pendingEntryIds));
}

@override
String toString() {
    return 'SyncGraceQueueRequest(employeeId: $employeeId, lastSyncAt: $lastSyncAt, pendingEntryIds: $pendingEntryIds)';
}


}

/// @nodoc
abstract mixin class _$SyncGraceQueueRequestCopyWith<$Res> implements $SyncGraceQueueRequestCopyWith<$Res> {
  factory _$SyncGraceQueueRequestCopyWith(_SyncGraceQueueRequest value, $Res Function(_SyncGraceQueueRequest) _then) = __$SyncGraceQueueRequestCopyWithImpl;
@override @useResult
$Res call({
 String employeeId, DateTime lastSyncAt, List<String> pendingEntryIds
});




}
/// @nodoc
class __$SyncGraceQueueRequestCopyWithImpl<$Res>
    implements _$SyncGraceQueueRequestCopyWith<$Res> {
  __$SyncGraceQueueRequestCopyWithImpl(this._self, this._then);

  final _SyncGraceQueueRequest _self;
  final $Res Function(_SyncGraceQueueRequest) _then;

/// Create a copy of SyncGraceQueueRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = null,Object? lastSyncAt = null,Object? pendingEntryIds = null,}) {
  return _then(_SyncGraceQueueRequest(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,lastSyncAt: null == lastSyncAt ? _self.lastSyncAt : lastSyncAt // ignore: cast_nullable_to_non_nullable
as DateTime,pendingEntryIds: null == pendingEntryIds ? _self._pendingEntryIds : pendingEntryIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
