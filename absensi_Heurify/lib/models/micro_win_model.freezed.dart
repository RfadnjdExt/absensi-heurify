// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'micro_win_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MicroWin {

 String get id; String get employeeId; DateTime get date; String get title; String get description; String get category; int get moodScore; bool get isCelebrated; DateTime get createdAt;
/// Create a copy of MicroWin
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MicroWinCopyWith<MicroWin> get copyWith => _$MicroWinCopyWithImpl<MicroWin>(this as MicroWin, _$identity);

  /// Serializes this MicroWin to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MicroWin;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MicroWin&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.moodScore, _this.moodScore) || other.moodScore == _this.moodScore)&&(identical(other.isCelebrated, _this.isCelebrated) || other.isCelebrated == _this.isCelebrated)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MicroWin;
  return Object.hash(runtimeType,_this.id,_this.employeeId,_this.date,_this.title,_this.description,_this.category,_this.moodScore,_this.isCelebrated,_this.createdAt);
}

@override
String toString() {
  final _this = this as MicroWin;
  return 'MicroWin(id: ${_this.id}, employeeId: ${_this.employeeId}, date: ${_this.date}, title: ${_this.title}, description: ${_this.description}, category: ${_this.category}, moodScore: ${_this.moodScore}, isCelebrated: ${_this.isCelebrated}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $MicroWinCopyWith<$Res>  {
  factory $MicroWinCopyWith(MicroWin value, $Res Function(MicroWin) _then) = _$MicroWinCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, DateTime date, String title, String description, String category, int moodScore, bool isCelebrated, DateTime createdAt
});




}
/// @nodoc
class _$MicroWinCopyWithImpl<$Res>
    implements $MicroWinCopyWith<$Res> {
  _$MicroWinCopyWithImpl(this._self, this._then);

  final MicroWin _self;
  final $Res Function(MicroWin) _then;

/// Create a copy of MicroWin
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? date = null,Object? title = null,Object? description = null,Object? category = null,Object? moodScore = null,Object? isCelebrated = null,Object? createdAt = null,}) {
  return _then(MicroWin(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,moodScore: null == moodScore ? _self.moodScore : moodScore // ignore: cast_nullable_to_non_nullable
as int,isCelebrated: null == isCelebrated ? _self.isCelebrated : isCelebrated // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [MicroWin].
extension MicroWinPatterns on MicroWin {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MicroWin value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MicroWin() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MicroWin value)  $default,){
final _that = this;
switch (_that) {
case _MicroWin():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MicroWin value)?  $default,){
final _that = this;
switch (_that) {
case _MicroWin() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime date,  String title,  String description,  String category,  int moodScore,  bool isCelebrated,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MicroWin() when $default != null:
return $default(_that.id,_that.employeeId,_that.date,_that.title,_that.description,_that.category,_that.moodScore,_that.isCelebrated,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime date,  String title,  String description,  String category,  int moodScore,  bool isCelebrated,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _MicroWin():
return $default(_that.id,_that.employeeId,_that.date,_that.title,_that.description,_that.category,_that.moodScore,_that.isCelebrated,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  DateTime date,  String title,  String description,  String category,  int moodScore,  bool isCelebrated,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _MicroWin() when $default != null:
return $default(_that.id,_that.employeeId,_that.date,_that.title,_that.description,_that.category,_that.moodScore,_that.isCelebrated,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MicroWin implements MicroWin {
  const _MicroWin({required this.id, required this.employeeId, required this.date, required this.title, required this.description, required this.category, required this.moodScore, required this.isCelebrated, required this.createdAt});
  factory _MicroWin.fromJson(Map<String, dynamic> json) => _$MicroWinFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  DateTime date;
@override final  String title;
@override final  String description;
@override final  String category;
@override final  int moodScore;
@override final  bool isCelebrated;
@override final  DateTime createdAt;

/// Create a copy of MicroWin
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MicroWinCopyWith<_MicroWin> get copyWith => __$MicroWinCopyWithImpl<_MicroWin>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MicroWinToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MicroWin&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.date, date) || other.date == date)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.category, category) || other.category == category)&&(identical(other.moodScore, moodScore) || other.moodScore == moodScore)&&(identical(other.isCelebrated, isCelebrated) || other.isCelebrated == isCelebrated)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,employeeId,date,title,description,category,moodScore,isCelebrated,createdAt);
}

@override
String toString() {
    return 'MicroWin(id: $id, employeeId: $employeeId, date: $date, title: $title, description: $description, category: $category, moodScore: $moodScore, isCelebrated: $isCelebrated, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$MicroWinCopyWith<$Res> implements $MicroWinCopyWith<$Res> {
  factory _$MicroWinCopyWith(_MicroWin value, $Res Function(_MicroWin) _then) = __$MicroWinCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, DateTime date, String title, String description, String category, int moodScore, bool isCelebrated, DateTime createdAt
});




}
/// @nodoc
class __$MicroWinCopyWithImpl<$Res>
    implements _$MicroWinCopyWith<$Res> {
  __$MicroWinCopyWithImpl(this._self, this._then);

  final _MicroWin _self;
  final $Res Function(_MicroWin) _then;

/// Create a copy of MicroWin
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? date = null,Object? title = null,Object? description = null,Object? category = null,Object? moodScore = null,Object? isCelebrated = null,Object? createdAt = null,}) {
  return _then(_MicroWin(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,moodScore: null == moodScore ? _self.moodScore : moodScore // ignore: cast_nullable_to_non_nullable
as int,isCelebrated: null == isCelebrated ? _self.isCelebrated : isCelebrated // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$CreateMicroWinRequest {

 String get employeeId; DateTime get date; String get title; String get description; String get category; int get moodScore;
/// Create a copy of CreateMicroWinRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateMicroWinRequestCopyWith<CreateMicroWinRequest> get copyWith => _$CreateMicroWinRequestCopyWithImpl<CreateMicroWinRequest>(this as CreateMicroWinRequest, _$identity);

  /// Serializes this CreateMicroWinRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateMicroWinRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateMicroWinRequest&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.moodScore, _this.moodScore) || other.moodScore == _this.moodScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateMicroWinRequest;
  return Object.hash(runtimeType,_this.employeeId,_this.date,_this.title,_this.description,_this.category,_this.moodScore);
}

@override
String toString() {
  final _this = this as CreateMicroWinRequest;
  return 'CreateMicroWinRequest(employeeId: ${_this.employeeId}, date: ${_this.date}, title: ${_this.title}, description: ${_this.description}, category: ${_this.category}, moodScore: ${_this.moodScore})';
}


}

/// @nodoc
abstract mixin class $CreateMicroWinRequestCopyWith<$Res>  {
  factory $CreateMicroWinRequestCopyWith(CreateMicroWinRequest value, $Res Function(CreateMicroWinRequest) _then) = _$CreateMicroWinRequestCopyWithImpl;
@useResult
$Res call({
 String employeeId, DateTime date, String title, String description, String category, int moodScore
});




}
/// @nodoc
class _$CreateMicroWinRequestCopyWithImpl<$Res>
    implements $CreateMicroWinRequestCopyWith<$Res> {
  _$CreateMicroWinRequestCopyWithImpl(this._self, this._then);

  final CreateMicroWinRequest _self;
  final $Res Function(CreateMicroWinRequest) _then;

/// Create a copy of CreateMicroWinRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = null,Object? date = null,Object? title = null,Object? description = null,Object? category = null,Object? moodScore = null,}) {
  return _then(CreateMicroWinRequest(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,moodScore: null == moodScore ? _self.moodScore : moodScore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateMicroWinRequest].
extension CreateMicroWinRequestPatterns on CreateMicroWinRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateMicroWinRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateMicroWinRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateMicroWinRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreateMicroWinRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateMicroWinRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreateMicroWinRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String employeeId,  DateTime date,  String title,  String description,  String category,  int moodScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateMicroWinRequest() when $default != null:
return $default(_that.employeeId,_that.date,_that.title,_that.description,_that.category,_that.moodScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String employeeId,  DateTime date,  String title,  String description,  String category,  int moodScore)  $default,) {final _that = this;
switch (_that) {
case _CreateMicroWinRequest():
return $default(_that.employeeId,_that.date,_that.title,_that.description,_that.category,_that.moodScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String employeeId,  DateTime date,  String title,  String description,  String category,  int moodScore)?  $default,) {final _that = this;
switch (_that) {
case _CreateMicroWinRequest() when $default != null:
return $default(_that.employeeId,_that.date,_that.title,_that.description,_that.category,_that.moodScore);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateMicroWinRequest implements CreateMicroWinRequest {
  const _CreateMicroWinRequest({required this.employeeId, required this.date, required this.title, required this.description, required this.category, required this.moodScore});
  factory _CreateMicroWinRequest.fromJson(Map<String, dynamic> json) => _$CreateMicroWinRequestFromJson(json);

@override final  String employeeId;
@override final  DateTime date;
@override final  String title;
@override final  String description;
@override final  String category;
@override final  int moodScore;

/// Create a copy of CreateMicroWinRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateMicroWinRequestCopyWith<_CreateMicroWinRequest> get copyWith => __$CreateMicroWinRequestCopyWithImpl<_CreateMicroWinRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateMicroWinRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateMicroWinRequest&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.date, date) || other.date == date)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.category, category) || other.category == category)&&(identical(other.moodScore, moodScore) || other.moodScore == moodScore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,employeeId,date,title,description,category,moodScore);
}

@override
String toString() {
    return 'CreateMicroWinRequest(employeeId: $employeeId, date: $date, title: $title, description: $description, category: $category, moodScore: $moodScore)';
}


}

/// @nodoc
abstract mixin class _$CreateMicroWinRequestCopyWith<$Res> implements $CreateMicroWinRequestCopyWith<$Res> {
  factory _$CreateMicroWinRequestCopyWith(_CreateMicroWinRequest value, $Res Function(_CreateMicroWinRequest) _then) = __$CreateMicroWinRequestCopyWithImpl;
@override @useResult
$Res call({
 String employeeId, DateTime date, String title, String description, String category, int moodScore
});




}
/// @nodoc
class __$CreateMicroWinRequestCopyWithImpl<$Res>
    implements _$CreateMicroWinRequestCopyWith<$Res> {
  __$CreateMicroWinRequestCopyWithImpl(this._self, this._then);

  final _CreateMicroWinRequest _self;
  final $Res Function(_CreateMicroWinRequest) _then;

/// Create a copy of CreateMicroWinRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = null,Object? date = null,Object? title = null,Object? description = null,Object? category = null,Object? moodScore = null,}) {
  return _then(_CreateMicroWinRequest(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,moodScore: null == moodScore ? _self.moodScore : moodScore // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$MicroWinSummary {

 String get employeeId; DateTime get periodStart; DateTime get periodEnd; int get totalWins; int get averageMoodScore; List<String> get topCategories; List<String> get insights;
/// Create a copy of MicroWinSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MicroWinSummaryCopyWith<MicroWinSummary> get copyWith => _$MicroWinSummaryCopyWithImpl<MicroWinSummary>(this as MicroWinSummary, _$identity);

  /// Serializes this MicroWinSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MicroWinSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MicroWinSummary&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.periodStart, _this.periodStart) || other.periodStart == _this.periodStart)&&(identical(other.periodEnd, _this.periodEnd) || other.periodEnd == _this.periodEnd)&&(identical(other.totalWins, _this.totalWins) || other.totalWins == _this.totalWins)&&(identical(other.averageMoodScore, _this.averageMoodScore) || other.averageMoodScore == _this.averageMoodScore)&&const DeepCollectionEquality().equals(other.topCategories, _this.topCategories)&&const DeepCollectionEquality().equals(other.insights, _this.insights));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MicroWinSummary;
  return Object.hash(runtimeType,_this.employeeId,_this.periodStart,_this.periodEnd,_this.totalWins,_this.averageMoodScore,const DeepCollectionEquality().hash(_this.topCategories),const DeepCollectionEquality().hash(_this.insights));
}

@override
String toString() {
  final _this = this as MicroWinSummary;
  return 'MicroWinSummary(employeeId: ${_this.employeeId}, periodStart: ${_this.periodStart}, periodEnd: ${_this.periodEnd}, totalWins: ${_this.totalWins}, averageMoodScore: ${_this.averageMoodScore}, topCategories: ${_this.topCategories}, insights: ${_this.insights})';
}


}

/// @nodoc
abstract mixin class $MicroWinSummaryCopyWith<$Res>  {
  factory $MicroWinSummaryCopyWith(MicroWinSummary value, $Res Function(MicroWinSummary) _then) = _$MicroWinSummaryCopyWithImpl;
@useResult
$Res call({
 String employeeId, DateTime periodStart, DateTime periodEnd, int totalWins, int averageMoodScore, List<String> topCategories, List<String> insights
});




}
/// @nodoc
class _$MicroWinSummaryCopyWithImpl<$Res>
    implements $MicroWinSummaryCopyWith<$Res> {
  _$MicroWinSummaryCopyWithImpl(this._self, this._then);

  final MicroWinSummary _self;
  final $Res Function(MicroWinSummary) _then;

/// Create a copy of MicroWinSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = null,Object? periodStart = null,Object? periodEnd = null,Object? totalWins = null,Object? averageMoodScore = null,Object? topCategories = null,Object? insights = null,}) {
  return _then(MicroWinSummary(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as DateTime,totalWins: null == totalWins ? _self.totalWins : totalWins // ignore: cast_nullable_to_non_nullable
as int,averageMoodScore: null == averageMoodScore ? _self.averageMoodScore : averageMoodScore // ignore: cast_nullable_to_non_nullable
as int,topCategories: null == topCategories ? _self.topCategories : topCategories // ignore: cast_nullable_to_non_nullable
as List<String>,insights: null == insights ? _self.insights : insights // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MicroWinSummary].
extension MicroWinSummaryPatterns on MicroWinSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MicroWinSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MicroWinSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MicroWinSummary value)  $default,){
final _that = this;
switch (_that) {
case _MicroWinSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MicroWinSummary value)?  $default,){
final _that = this;
switch (_that) {
case _MicroWinSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String employeeId,  DateTime periodStart,  DateTime periodEnd,  int totalWins,  int averageMoodScore,  List<String> topCategories,  List<String> insights)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MicroWinSummary() when $default != null:
return $default(_that.employeeId,_that.periodStart,_that.periodEnd,_that.totalWins,_that.averageMoodScore,_that.topCategories,_that.insights);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String employeeId,  DateTime periodStart,  DateTime periodEnd,  int totalWins,  int averageMoodScore,  List<String> topCategories,  List<String> insights)  $default,) {final _that = this;
switch (_that) {
case _MicroWinSummary():
return $default(_that.employeeId,_that.periodStart,_that.periodEnd,_that.totalWins,_that.averageMoodScore,_that.topCategories,_that.insights);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String employeeId,  DateTime periodStart,  DateTime periodEnd,  int totalWins,  int averageMoodScore,  List<String> topCategories,  List<String> insights)?  $default,) {final _that = this;
switch (_that) {
case _MicroWinSummary() when $default != null:
return $default(_that.employeeId,_that.periodStart,_that.periodEnd,_that.totalWins,_that.averageMoodScore,_that.topCategories,_that.insights);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MicroWinSummary implements MicroWinSummary {
  const _MicroWinSummary({required this.employeeId, required this.periodStart, required this.periodEnd, required this.totalWins, required this.averageMoodScore, required  List<String> topCategories, required  List<String> insights}): _topCategories = topCategories,_insights = insights;
  factory _MicroWinSummary.fromJson(Map<String, dynamic> json) => _$MicroWinSummaryFromJson(json);

@override final  String employeeId;
@override final  DateTime periodStart;
@override final  DateTime periodEnd;
@override final  int totalWins;
@override final  int averageMoodScore;
 final  List<String> _topCategories;
@override List<String> get topCategories {
  if (_topCategories is EqualUnmodifiableListView) return _topCategories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_topCategories);
}

 final  List<String> _insights;
@override List<String> get insights {
  if (_insights is EqualUnmodifiableListView) return _insights;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_insights);
}


/// Create a copy of MicroWinSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MicroWinSummaryCopyWith<_MicroWinSummary> get copyWith => __$MicroWinSummaryCopyWithImpl<_MicroWinSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MicroWinSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MicroWinSummary&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.periodStart, periodStart) || other.periodStart == periodStart)&&(identical(other.periodEnd, periodEnd) || other.periodEnd == periodEnd)&&(identical(other.totalWins, totalWins) || other.totalWins == totalWins)&&(identical(other.averageMoodScore, averageMoodScore) || other.averageMoodScore == averageMoodScore)&&const DeepCollectionEquality().equals(other.topCategories, _topCategories)&&const DeepCollectionEquality().equals(other.insights, _insights));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,employeeId,periodStart,periodEnd,totalWins,averageMoodScore,const DeepCollectionEquality().hash(_topCategories),const DeepCollectionEquality().hash(_insights));
}

@override
String toString() {
    return 'MicroWinSummary(employeeId: $employeeId, periodStart: $periodStart, periodEnd: $periodEnd, totalWins: $totalWins, averageMoodScore: $averageMoodScore, topCategories: $topCategories, insights: $insights)';
}


}

/// @nodoc
abstract mixin class _$MicroWinSummaryCopyWith<$Res> implements $MicroWinSummaryCopyWith<$Res> {
  factory _$MicroWinSummaryCopyWith(_MicroWinSummary value, $Res Function(_MicroWinSummary) _then) = __$MicroWinSummaryCopyWithImpl;
@override @useResult
$Res call({
 String employeeId, DateTime periodStart, DateTime periodEnd, int totalWins, int averageMoodScore, List<String> topCategories, List<String> insights
});




}
/// @nodoc
class __$MicroWinSummaryCopyWithImpl<$Res>
    implements _$MicroWinSummaryCopyWith<$Res> {
  __$MicroWinSummaryCopyWithImpl(this._self, this._then);

  final _MicroWinSummary _self;
  final $Res Function(_MicroWinSummary) _then;

/// Create a copy of MicroWinSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = null,Object? periodStart = null,Object? periodEnd = null,Object? totalWins = null,Object? averageMoodScore = null,Object? topCategories = null,Object? insights = null,}) {
  return _then(_MicroWinSummary(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,periodStart: null == periodStart ? _self.periodStart : periodStart // ignore: cast_nullable_to_non_nullable
as DateTime,periodEnd: null == periodEnd ? _self.periodEnd : periodEnd // ignore: cast_nullable_to_non_nullable
as DateTime,totalWins: null == totalWins ? _self.totalWins : totalWins // ignore: cast_nullable_to_non_nullable
as int,averageMoodScore: null == averageMoodScore ? _self.averageMoodScore : averageMoodScore // ignore: cast_nullable_to_non_nullable
as int,topCategories: null == topCategories ? _self._topCategories : topCategories // ignore: cast_nullable_to_non_nullable
as List<String>,insights: null == insights ? _self._insights : insights // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
