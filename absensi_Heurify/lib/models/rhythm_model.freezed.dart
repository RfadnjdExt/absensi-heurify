// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rhythm_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RhythmStory {

 String get id; String get employeeId; DateTime get cycleStartDate; DateTime get cycleEndDate; int get totalWorkDays; int get totalWorkHours; int get totalOvertimeHours; int get totalBreakMinutes; int get totalFocusMinutes; double get rhythmConsistencyScore; double get recoveryScore; List<DailyRhythmEntry> get dailyEntries; List<String> get insights; List<String> get recommendations;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RhythmStory&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.cycleStartDate, _this.cycleStartDate) || other.cycleStartDate == _this.cycleStartDate)&&(identical(other.cycleEndDate, _this.cycleEndDate) || other.cycleEndDate == _this.cycleEndDate)&&(identical(other.totalWorkDays, _this.totalWorkDays) || other.totalWorkDays == _this.totalWorkDays)&&(identical(other.totalWorkHours, _this.totalWorkHours) || other.totalWorkHours == _this.totalWorkHours)&&(identical(other.totalOvertimeHours, _this.totalOvertimeHours) || other.totalOvertimeHours == _this.totalOvertimeHours)&&(identical(other.totalBreakMinutes, _this.totalBreakMinutes) || other.totalBreakMinutes == _this.totalBreakMinutes)&&(identical(other.totalFocusMinutes, _this.totalFocusMinutes) || other.totalFocusMinutes == _this.totalFocusMinutes)&&(identical(other.rhythmConsistencyScore, _this.rhythmConsistencyScore) || other.rhythmConsistencyScore == _this.rhythmConsistencyScore)&&(identical(other.recoveryScore, _this.recoveryScore) || other.recoveryScore == _this.recoveryScore)&&const DeepCollectionEquality().equals(other.dailyEntries, _this.dailyEntries)&&const DeepCollectionEquality().equals(other.insights, _this.insights)&&const DeepCollectionEquality().equals(other.recommendations, _this.recommendations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RhythmStory;
  return Object.hash(runtimeType,_this.id,_this.employeeId,_this.cycleStartDate,_this.cycleEndDate,_this.totalWorkDays,_this.totalWorkHours,_this.totalOvertimeHours,_this.totalBreakMinutes,_this.totalFocusMinutes,_this.rhythmConsistencyScore,_this.recoveryScore,const DeepCollectionEquality().hash(_this.dailyEntries),const DeepCollectionEquality().hash(_this.insights),const DeepCollectionEquality().hash(_this.recommendations));
}

@override
String toString() {
  final _this = this as RhythmStory;
  return 'RhythmStory(id: ${_this.id}, employeeId: ${_this.employeeId}, cycleStartDate: ${_this.cycleStartDate}, cycleEndDate: ${_this.cycleEndDate}, totalWorkDays: ${_this.totalWorkDays}, totalWorkHours: ${_this.totalWorkHours}, totalOvertimeHours: ${_this.totalOvertimeHours}, totalBreakMinutes: ${_this.totalBreakMinutes}, totalFocusMinutes: ${_this.totalFocusMinutes}, rhythmConsistencyScore: ${_this.rhythmConsistencyScore}, recoveryScore: ${_this.recoveryScore}, dailyEntries: ${_this.dailyEntries}, insights: ${_this.insights}, recommendations: ${_this.recommendations})';
}


}

/// @nodoc
abstract mixin class $RhythmStoryCopyWith<$Res>  {
  factory $RhythmStoryCopyWith(RhythmStory value, $Res Function(RhythmStory) _then) = _$RhythmStoryCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, DateTime cycleStartDate, DateTime cycleEndDate, int totalWorkDays, int totalWorkHours, int totalOvertimeHours, int totalBreakMinutes, int totalFocusMinutes, double rhythmConsistencyScore, double recoveryScore, List<DailyRhythmEntry> dailyEntries, List<String> insights, List<String> recommendations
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? cycleStartDate = null,Object? cycleEndDate = null,Object? totalWorkDays = null,Object? totalWorkHours = null,Object? totalOvertimeHours = null,Object? totalBreakMinutes = null,Object? totalFocusMinutes = null,Object? rhythmConsistencyScore = null,Object? recoveryScore = null,Object? dailyEntries = null,Object? insights = null,Object? recommendations = null,}) {
  return _then(RhythmStory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,cycleStartDate: null == cycleStartDate ? _self.cycleStartDate : cycleStartDate // ignore: cast_nullable_to_non_nullable
as DateTime,cycleEndDate: null == cycleEndDate ? _self.cycleEndDate : cycleEndDate // ignore: cast_nullable_to_non_nullable
as DateTime,totalWorkDays: null == totalWorkDays ? _self.totalWorkDays : totalWorkDays // ignore: cast_nullable_to_non_nullable
as int,totalWorkHours: null == totalWorkHours ? _self.totalWorkHours : totalWorkHours // ignore: cast_nullable_to_non_nullable
as int,totalOvertimeHours: null == totalOvertimeHours ? _self.totalOvertimeHours : totalOvertimeHours // ignore: cast_nullable_to_non_nullable
as int,totalBreakMinutes: null == totalBreakMinutes ? _self.totalBreakMinutes : totalBreakMinutes // ignore: cast_nullable_to_non_nullable
as int,totalFocusMinutes: null == totalFocusMinutes ? _self.totalFocusMinutes : totalFocusMinutes // ignore: cast_nullable_to_non_nullable
as int,rhythmConsistencyScore: null == rhythmConsistencyScore ? _self.rhythmConsistencyScore : rhythmConsistencyScore // ignore: cast_nullable_to_non_nullable
as double,recoveryScore: null == recoveryScore ? _self.recoveryScore : recoveryScore // ignore: cast_nullable_to_non_nullable
as double,dailyEntries: null == dailyEntries ? _self.dailyEntries : dailyEntries // ignore: cast_nullable_to_non_nullable
as List<DailyRhythmEntry>,insights: null == insights ? _self.insights : insights // ignore: cast_nullable_to_non_nullable
as List<String>,recommendations: null == recommendations ? _self.recommendations : recommendations // ignore: cast_nullable_to_non_nullable
as List<String>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime cycleStartDate,  DateTime cycleEndDate,  int totalWorkDays,  int totalWorkHours,  int totalOvertimeHours,  int totalBreakMinutes,  int totalFocusMinutes,  double rhythmConsistencyScore,  double recoveryScore,  List<DailyRhythmEntry> dailyEntries,  List<String> insights,  List<String> recommendations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RhythmStory() when $default != null:
return $default(_that.id,_that.employeeId,_that.cycleStartDate,_that.cycleEndDate,_that.totalWorkDays,_that.totalWorkHours,_that.totalOvertimeHours,_that.totalBreakMinutes,_that.totalFocusMinutes,_that.rhythmConsistencyScore,_that.recoveryScore,_that.dailyEntries,_that.insights,_that.recommendations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime cycleStartDate,  DateTime cycleEndDate,  int totalWorkDays,  int totalWorkHours,  int totalOvertimeHours,  int totalBreakMinutes,  int totalFocusMinutes,  double rhythmConsistencyScore,  double recoveryScore,  List<DailyRhythmEntry> dailyEntries,  List<String> insights,  List<String> recommendations)  $default,) {final _that = this;
switch (_that) {
case _RhythmStory():
return $default(_that.id,_that.employeeId,_that.cycleStartDate,_that.cycleEndDate,_that.totalWorkDays,_that.totalWorkHours,_that.totalOvertimeHours,_that.totalBreakMinutes,_that.totalFocusMinutes,_that.rhythmConsistencyScore,_that.recoveryScore,_that.dailyEntries,_that.insights,_that.recommendations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  DateTime cycleStartDate,  DateTime cycleEndDate,  int totalWorkDays,  int totalWorkHours,  int totalOvertimeHours,  int totalBreakMinutes,  int totalFocusMinutes,  double rhythmConsistencyScore,  double recoveryScore,  List<DailyRhythmEntry> dailyEntries,  List<String> insights,  List<String> recommendations)?  $default,) {final _that = this;
switch (_that) {
case _RhythmStory() when $default != null:
return $default(_that.id,_that.employeeId,_that.cycleStartDate,_that.cycleEndDate,_that.totalWorkDays,_that.totalWorkHours,_that.totalOvertimeHours,_that.totalBreakMinutes,_that.totalFocusMinutes,_that.rhythmConsistencyScore,_that.recoveryScore,_that.dailyEntries,_that.insights,_that.recommendations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RhythmStory implements RhythmStory {
  const _RhythmStory({required this.id, required this.employeeId, required this.cycleStartDate, required this.cycleEndDate, required this.totalWorkDays, required this.totalWorkHours, required this.totalOvertimeHours, required this.totalBreakMinutes, required this.totalFocusMinutes, required this.rhythmConsistencyScore, required this.recoveryScore, required  List<DailyRhythmEntry> dailyEntries, required  List<String> insights, required  List<String> recommendations}): _dailyEntries = dailyEntries,_insights = insights,_recommendations = recommendations;
  factory _RhythmStory.fromJson(Map<String, dynamic> json) => _$RhythmStoryFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  DateTime cycleStartDate;
@override final  DateTime cycleEndDate;
@override final  int totalWorkDays;
@override final  int totalWorkHours;
@override final  int totalOvertimeHours;
@override final  int totalBreakMinutes;
@override final  int totalFocusMinutes;
@override final  double rhythmConsistencyScore;
@override final  double recoveryScore;
 final  List<DailyRhythmEntry> _dailyEntries;
@override List<DailyRhythmEntry> get dailyEntries {
  if (_dailyEntries is EqualUnmodifiableListView) return _dailyEntries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dailyEntries);
}

 final  List<String> _insights;
@override List<String> get insights {
  if (_insights is EqualUnmodifiableListView) return _insights;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_insights);
}

 final  List<String> _recommendations;
@override List<String> get recommendations {
  if (_recommendations is EqualUnmodifiableListView) return _recommendations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recommendations);
}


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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RhythmStory&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.cycleStartDate, cycleStartDate) || other.cycleStartDate == cycleStartDate)&&(identical(other.cycleEndDate, cycleEndDate) || other.cycleEndDate == cycleEndDate)&&(identical(other.totalWorkDays, totalWorkDays) || other.totalWorkDays == totalWorkDays)&&(identical(other.totalWorkHours, totalWorkHours) || other.totalWorkHours == totalWorkHours)&&(identical(other.totalOvertimeHours, totalOvertimeHours) || other.totalOvertimeHours == totalOvertimeHours)&&(identical(other.totalBreakMinutes, totalBreakMinutes) || other.totalBreakMinutes == totalBreakMinutes)&&(identical(other.totalFocusMinutes, totalFocusMinutes) || other.totalFocusMinutes == totalFocusMinutes)&&(identical(other.rhythmConsistencyScore, rhythmConsistencyScore) || other.rhythmConsistencyScore == rhythmConsistencyScore)&&(identical(other.recoveryScore, recoveryScore) || other.recoveryScore == recoveryScore)&&const DeepCollectionEquality().equals(other.dailyEntries, _dailyEntries)&&const DeepCollectionEquality().equals(other.insights, _insights)&&const DeepCollectionEquality().equals(other.recommendations, _recommendations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,employeeId,cycleStartDate,cycleEndDate,totalWorkDays,totalWorkHours,totalOvertimeHours,totalBreakMinutes,totalFocusMinutes,rhythmConsistencyScore,recoveryScore,const DeepCollectionEquality().hash(_dailyEntries),const DeepCollectionEquality().hash(_insights),const DeepCollectionEquality().hash(_recommendations));
}

@override
String toString() {
    return 'RhythmStory(id: $id, employeeId: $employeeId, cycleStartDate: $cycleStartDate, cycleEndDate: $cycleEndDate, totalWorkDays: $totalWorkDays, totalWorkHours: $totalWorkHours, totalOvertimeHours: $totalOvertimeHours, totalBreakMinutes: $totalBreakMinutes, totalFocusMinutes: $totalFocusMinutes, rhythmConsistencyScore: $rhythmConsistencyScore, recoveryScore: $recoveryScore, dailyEntries: $dailyEntries, insights: $insights, recommendations: $recommendations)';
}


}

/// @nodoc
abstract mixin class _$RhythmStoryCopyWith<$Res> implements $RhythmStoryCopyWith<$Res> {
  factory _$RhythmStoryCopyWith(_RhythmStory value, $Res Function(_RhythmStory) _then) = __$RhythmStoryCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, DateTime cycleStartDate, DateTime cycleEndDate, int totalWorkDays, int totalWorkHours, int totalOvertimeHours, int totalBreakMinutes, int totalFocusMinutes, double rhythmConsistencyScore, double recoveryScore, List<DailyRhythmEntry> dailyEntries, List<String> insights, List<String> recommendations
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? cycleStartDate = null,Object? cycleEndDate = null,Object? totalWorkDays = null,Object? totalWorkHours = null,Object? totalOvertimeHours = null,Object? totalBreakMinutes = null,Object? totalFocusMinutes = null,Object? rhythmConsistencyScore = null,Object? recoveryScore = null,Object? dailyEntries = null,Object? insights = null,Object? recommendations = null,}) {
  return _then(_RhythmStory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,cycleStartDate: null == cycleStartDate ? _self.cycleStartDate : cycleStartDate // ignore: cast_nullable_to_non_nullable
as DateTime,cycleEndDate: null == cycleEndDate ? _self.cycleEndDate : cycleEndDate // ignore: cast_nullable_to_non_nullable
as DateTime,totalWorkDays: null == totalWorkDays ? _self.totalWorkDays : totalWorkDays // ignore: cast_nullable_to_non_nullable
as int,totalWorkHours: null == totalWorkHours ? _self.totalWorkHours : totalWorkHours // ignore: cast_nullable_to_non_nullable
as int,totalOvertimeHours: null == totalOvertimeHours ? _self.totalOvertimeHours : totalOvertimeHours // ignore: cast_nullable_to_non_nullable
as int,totalBreakMinutes: null == totalBreakMinutes ? _self.totalBreakMinutes : totalBreakMinutes // ignore: cast_nullable_to_non_nullable
as int,totalFocusMinutes: null == totalFocusMinutes ? _self.totalFocusMinutes : totalFocusMinutes // ignore: cast_nullable_to_non_nullable
as int,rhythmConsistencyScore: null == rhythmConsistencyScore ? _self.rhythmConsistencyScore : rhythmConsistencyScore // ignore: cast_nullable_to_non_nullable
as double,recoveryScore: null == recoveryScore ? _self.recoveryScore : recoveryScore // ignore: cast_nullable_to_non_nullable
as double,dailyEntries: null == dailyEntries ? _self._dailyEntries : dailyEntries // ignore: cast_nullable_to_non_nullable
as List<DailyRhythmEntry>,insights: null == insights ? _self._insights : insights // ignore: cast_nullable_to_non_nullable
as List<String>,recommendations: null == recommendations ? _self._recommendations : recommendations // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$DailyRhythmEntry {

 DateTime get date; String get dayName; int get workMinutes; int get breakMinutes; int get focusMinutes; String get mood; bool get isOnTime; bool get isWithinGeofence;
/// Create a copy of DailyRhythmEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DailyRhythmEntryCopyWith<DailyRhythmEntry> get copyWith => _$DailyRhythmEntryCopyWithImpl<DailyRhythmEntry>(this as DailyRhythmEntry, _$identity);

  /// Serializes this DailyRhythmEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DailyRhythmEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DailyRhythmEntry&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.dayName, _this.dayName) || other.dayName == _this.dayName)&&(identical(other.workMinutes, _this.workMinutes) || other.workMinutes == _this.workMinutes)&&(identical(other.breakMinutes, _this.breakMinutes) || other.breakMinutes == _this.breakMinutes)&&(identical(other.focusMinutes, _this.focusMinutes) || other.focusMinutes == _this.focusMinutes)&&(identical(other.mood, _this.mood) || other.mood == _this.mood)&&(identical(other.isOnTime, _this.isOnTime) || other.isOnTime == _this.isOnTime)&&(identical(other.isWithinGeofence, _this.isWithinGeofence) || other.isWithinGeofence == _this.isWithinGeofence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DailyRhythmEntry;
  return Object.hash(runtimeType,_this.date,_this.dayName,_this.workMinutes,_this.breakMinutes,_this.focusMinutes,_this.mood,_this.isOnTime,_this.isWithinGeofence);
}

@override
String toString() {
  final _this = this as DailyRhythmEntry;
  return 'DailyRhythmEntry(date: ${_this.date}, dayName: ${_this.dayName}, workMinutes: ${_this.workMinutes}, breakMinutes: ${_this.breakMinutes}, focusMinutes: ${_this.focusMinutes}, mood: ${_this.mood}, isOnTime: ${_this.isOnTime}, isWithinGeofence: ${_this.isWithinGeofence})';
}


}

/// @nodoc
abstract mixin class $DailyRhythmEntryCopyWith<$Res>  {
  factory $DailyRhythmEntryCopyWith(DailyRhythmEntry value, $Res Function(DailyRhythmEntry) _then) = _$DailyRhythmEntryCopyWithImpl;
@useResult
$Res call({
 DateTime date, String dayName, int workMinutes, int breakMinutes, int focusMinutes, String mood, bool isOnTime, bool isWithinGeofence
});




}
/// @nodoc
class _$DailyRhythmEntryCopyWithImpl<$Res>
    implements $DailyRhythmEntryCopyWith<$Res> {
  _$DailyRhythmEntryCopyWithImpl(this._self, this._then);

  final DailyRhythmEntry _self;
  final $Res Function(DailyRhythmEntry) _then;

/// Create a copy of DailyRhythmEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? dayName = null,Object? workMinutes = null,Object? breakMinutes = null,Object? focusMinutes = null,Object? mood = null,Object? isOnTime = null,Object? isWithinGeofence = null,}) {
  return _then(DailyRhythmEntry(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,dayName: null == dayName ? _self.dayName : dayName // ignore: cast_nullable_to_non_nullable
as String,workMinutes: null == workMinutes ? _self.workMinutes : workMinutes // ignore: cast_nullable_to_non_nullable
as int,breakMinutes: null == breakMinutes ? _self.breakMinutes : breakMinutes // ignore: cast_nullable_to_non_nullable
as int,focusMinutes: null == focusMinutes ? _self.focusMinutes : focusMinutes // ignore: cast_nullable_to_non_nullable
as int,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String,isOnTime: null == isOnTime ? _self.isOnTime : isOnTime // ignore: cast_nullable_to_non_nullable
as bool,isWithinGeofence: null == isWithinGeofence ? _self.isWithinGeofence : isWithinGeofence // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DailyRhythmEntry].
extension DailyRhythmEntryPatterns on DailyRhythmEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DailyRhythmEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DailyRhythmEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DailyRhythmEntry value)  $default,){
final _that = this;
switch (_that) {
case _DailyRhythmEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DailyRhythmEntry value)?  $default,){
final _that = this;
switch (_that) {
case _DailyRhythmEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  String dayName,  int workMinutes,  int breakMinutes,  int focusMinutes,  String mood,  bool isOnTime,  bool isWithinGeofence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DailyRhythmEntry() when $default != null:
return $default(_that.date,_that.dayName,_that.workMinutes,_that.breakMinutes,_that.focusMinutes,_that.mood,_that.isOnTime,_that.isWithinGeofence);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  String dayName,  int workMinutes,  int breakMinutes,  int focusMinutes,  String mood,  bool isOnTime,  bool isWithinGeofence)  $default,) {final _that = this;
switch (_that) {
case _DailyRhythmEntry():
return $default(_that.date,_that.dayName,_that.workMinutes,_that.breakMinutes,_that.focusMinutes,_that.mood,_that.isOnTime,_that.isWithinGeofence);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  String dayName,  int workMinutes,  int breakMinutes,  int focusMinutes,  String mood,  bool isOnTime,  bool isWithinGeofence)?  $default,) {final _that = this;
switch (_that) {
case _DailyRhythmEntry() when $default != null:
return $default(_that.date,_that.dayName,_that.workMinutes,_that.breakMinutes,_that.focusMinutes,_that.mood,_that.isOnTime,_that.isWithinGeofence);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DailyRhythmEntry implements DailyRhythmEntry {
  const _DailyRhythmEntry({required this.date, required this.dayName, required this.workMinutes, required this.breakMinutes, required this.focusMinutes, required this.mood, required this.isOnTime, required this.isWithinGeofence});
  factory _DailyRhythmEntry.fromJson(Map<String, dynamic> json) => _$DailyRhythmEntryFromJson(json);

@override final  DateTime date;
@override final  String dayName;
@override final  int workMinutes;
@override final  int breakMinutes;
@override final  int focusMinutes;
@override final  String mood;
@override final  bool isOnTime;
@override final  bool isWithinGeofence;

/// Create a copy of DailyRhythmEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DailyRhythmEntryCopyWith<_DailyRhythmEntry> get copyWith => __$DailyRhythmEntryCopyWithImpl<_DailyRhythmEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DailyRhythmEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DailyRhythmEntry&&(identical(other.date, date) || other.date == date)&&(identical(other.dayName, dayName) || other.dayName == dayName)&&(identical(other.workMinutes, workMinutes) || other.workMinutes == workMinutes)&&(identical(other.breakMinutes, breakMinutes) || other.breakMinutes == breakMinutes)&&(identical(other.focusMinutes, focusMinutes) || other.focusMinutes == focusMinutes)&&(identical(other.mood, mood) || other.mood == mood)&&(identical(other.isOnTime, isOnTime) || other.isOnTime == isOnTime)&&(identical(other.isWithinGeofence, isWithinGeofence) || other.isWithinGeofence == isWithinGeofence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,dayName,workMinutes,breakMinutes,focusMinutes,mood,isOnTime,isWithinGeofence);
}

@override
String toString() {
    return 'DailyRhythmEntry(date: $date, dayName: $dayName, workMinutes: $workMinutes, breakMinutes: $breakMinutes, focusMinutes: $focusMinutes, mood: $mood, isOnTime: $isOnTime, isWithinGeofence: $isWithinGeofence)';
}


}

/// @nodoc
abstract mixin class _$DailyRhythmEntryCopyWith<$Res> implements $DailyRhythmEntryCopyWith<$Res> {
  factory _$DailyRhythmEntryCopyWith(_DailyRhythmEntry value, $Res Function(_DailyRhythmEntry) _then) = __$DailyRhythmEntryCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, String dayName, int workMinutes, int breakMinutes, int focusMinutes, String mood, bool isOnTime, bool isWithinGeofence
});




}
/// @nodoc
class __$DailyRhythmEntryCopyWithImpl<$Res>
    implements _$DailyRhythmEntryCopyWith<$Res> {
  __$DailyRhythmEntryCopyWithImpl(this._self, this._then);

  final _DailyRhythmEntry _self;
  final $Res Function(_DailyRhythmEntry) _then;

/// Create a copy of DailyRhythmEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? dayName = null,Object? workMinutes = null,Object? breakMinutes = null,Object? focusMinutes = null,Object? mood = null,Object? isOnTime = null,Object? isWithinGeofence = null,}) {
  return _then(_DailyRhythmEntry(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,dayName: null == dayName ? _self.dayName : dayName // ignore: cast_nullable_to_non_nullable
as String,workMinutes: null == workMinutes ? _self.workMinutes : workMinutes // ignore: cast_nullable_to_non_nullable
as int,breakMinutes: null == breakMinutes ? _self.breakMinutes : breakMinutes // ignore: cast_nullable_to_non_nullable
as int,focusMinutes: null == focusMinutes ? _self.focusMinutes : focusMinutes // ignore: cast_nullable_to_non_nullable
as int,mood: null == mood ? _self.mood : mood // ignore: cast_nullable_to_non_nullable
as String,isOnTime: null == isOnTime ? _self.isOnTime : isOnTime // ignore: cast_nullable_to_non_nullable
as bool,isWithinGeofence: null == isWithinGeofence ? _self.isWithinGeofence : isWithinGeofence // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$OffDutyBoundary {

 String get id; String get employeeId; DateTime get offClockStart; DateTime? get offClockEnd; bool get isBoundaryActive; String get boundaryType; int get protectedMinutes; List<String> get violationEvents;
/// Create a copy of OffDutyBoundary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OffDutyBoundaryCopyWith<OffDutyBoundary> get copyWith => _$OffDutyBoundaryCopyWithImpl<OffDutyBoundary>(this as OffDutyBoundary, _$identity);

  /// Serializes this OffDutyBoundary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OffDutyBoundary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OffDutyBoundary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.offClockStart, _this.offClockStart) || other.offClockStart == _this.offClockStart)&&(identical(other.offClockEnd, _this.offClockEnd) || other.offClockEnd == _this.offClockEnd)&&(identical(other.isBoundaryActive, _this.isBoundaryActive) || other.isBoundaryActive == _this.isBoundaryActive)&&(identical(other.boundaryType, _this.boundaryType) || other.boundaryType == _this.boundaryType)&&(identical(other.protectedMinutes, _this.protectedMinutes) || other.protectedMinutes == _this.protectedMinutes)&&const DeepCollectionEquality().equals(other.violationEvents, _this.violationEvents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OffDutyBoundary;
  return Object.hash(runtimeType,_this.id,_this.employeeId,_this.offClockStart,_this.offClockEnd,_this.isBoundaryActive,_this.boundaryType,_this.protectedMinutes,const DeepCollectionEquality().hash(_this.violationEvents));
}

@override
String toString() {
  final _this = this as OffDutyBoundary;
  return 'OffDutyBoundary(id: ${_this.id}, employeeId: ${_this.employeeId}, offClockStart: ${_this.offClockStart}, offClockEnd: ${_this.offClockEnd}, isBoundaryActive: ${_this.isBoundaryActive}, boundaryType: ${_this.boundaryType}, protectedMinutes: ${_this.protectedMinutes}, violationEvents: ${_this.violationEvents})';
}


}

/// @nodoc
abstract mixin class $OffDutyBoundaryCopyWith<$Res>  {
  factory $OffDutyBoundaryCopyWith(OffDutyBoundary value, $Res Function(OffDutyBoundary) _then) = _$OffDutyBoundaryCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, DateTime offClockStart, DateTime? offClockEnd, bool isBoundaryActive, String boundaryType, int protectedMinutes, List<String> violationEvents
});




}
/// @nodoc
class _$OffDutyBoundaryCopyWithImpl<$Res>
    implements $OffDutyBoundaryCopyWith<$Res> {
  _$OffDutyBoundaryCopyWithImpl(this._self, this._then);

  final OffDutyBoundary _self;
  final $Res Function(OffDutyBoundary) _then;

/// Create a copy of OffDutyBoundary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? offClockStart = null,Object? offClockEnd = freezed,Object? isBoundaryActive = null,Object? boundaryType = null,Object? protectedMinutes = null,Object? violationEvents = null,}) {
  return _then(OffDutyBoundary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,offClockStart: null == offClockStart ? _self.offClockStart : offClockStart // ignore: cast_nullable_to_non_nullable
as DateTime,offClockEnd: freezed == offClockEnd ? _self.offClockEnd : offClockEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,isBoundaryActive: null == isBoundaryActive ? _self.isBoundaryActive : isBoundaryActive // ignore: cast_nullable_to_non_nullable
as bool,boundaryType: null == boundaryType ? _self.boundaryType : boundaryType // ignore: cast_nullable_to_non_nullable
as String,protectedMinutes: null == protectedMinutes ? _self.protectedMinutes : protectedMinutes // ignore: cast_nullable_to_non_nullable
as int,violationEvents: null == violationEvents ? _self.violationEvents : violationEvents // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [OffDutyBoundary].
extension OffDutyBoundaryPatterns on OffDutyBoundary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OffDutyBoundary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OffDutyBoundary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OffDutyBoundary value)  $default,){
final _that = this;
switch (_that) {
case _OffDutyBoundary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OffDutyBoundary value)?  $default,){
final _that = this;
switch (_that) {
case _OffDutyBoundary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime offClockStart,  DateTime? offClockEnd,  bool isBoundaryActive,  String boundaryType,  int protectedMinutes,  List<String> violationEvents)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OffDutyBoundary() when $default != null:
return $default(_that.id,_that.employeeId,_that.offClockStart,_that.offClockEnd,_that.isBoundaryActive,_that.boundaryType,_that.protectedMinutes,_that.violationEvents);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime offClockStart,  DateTime? offClockEnd,  bool isBoundaryActive,  String boundaryType,  int protectedMinutes,  List<String> violationEvents)  $default,) {final _that = this;
switch (_that) {
case _OffDutyBoundary():
return $default(_that.id,_that.employeeId,_that.offClockStart,_that.offClockEnd,_that.isBoundaryActive,_that.boundaryType,_that.protectedMinutes,_that.violationEvents);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  DateTime offClockStart,  DateTime? offClockEnd,  bool isBoundaryActive,  String boundaryType,  int protectedMinutes,  List<String> violationEvents)?  $default,) {final _that = this;
switch (_that) {
case _OffDutyBoundary() when $default != null:
return $default(_that.id,_that.employeeId,_that.offClockStart,_that.offClockEnd,_that.isBoundaryActive,_that.boundaryType,_that.protectedMinutes,_that.violationEvents);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OffDutyBoundary implements OffDutyBoundary {
  const _OffDutyBoundary({required this.id, required this.employeeId, required this.offClockStart, required this.offClockEnd, required this.isBoundaryActive, required this.boundaryType, required this.protectedMinutes, required  List<String> violationEvents}): _violationEvents = violationEvents;
  factory _OffDutyBoundary.fromJson(Map<String, dynamic> json) => _$OffDutyBoundaryFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  DateTime offClockStart;
@override final  DateTime? offClockEnd;
@override final  bool isBoundaryActive;
@override final  String boundaryType;
@override final  int protectedMinutes;
 final  List<String> _violationEvents;
@override List<String> get violationEvents {
  if (_violationEvents is EqualUnmodifiableListView) return _violationEvents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_violationEvents);
}


/// Create a copy of OffDutyBoundary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OffDutyBoundaryCopyWith<_OffDutyBoundary> get copyWith => __$OffDutyBoundaryCopyWithImpl<_OffDutyBoundary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OffDutyBoundaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OffDutyBoundary&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.offClockStart, offClockStart) || other.offClockStart == offClockStart)&&(identical(other.offClockEnd, offClockEnd) || other.offClockEnd == offClockEnd)&&(identical(other.isBoundaryActive, isBoundaryActive) || other.isBoundaryActive == isBoundaryActive)&&(identical(other.boundaryType, boundaryType) || other.boundaryType == boundaryType)&&(identical(other.protectedMinutes, protectedMinutes) || other.protectedMinutes == protectedMinutes)&&const DeepCollectionEquality().equals(other.violationEvents, _violationEvents));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,employeeId,offClockStart,offClockEnd,isBoundaryActive,boundaryType,protectedMinutes,const DeepCollectionEquality().hash(_violationEvents));
}

@override
String toString() {
    return 'OffDutyBoundary(id: $id, employeeId: $employeeId, offClockStart: $offClockStart, offClockEnd: $offClockEnd, isBoundaryActive: $isBoundaryActive, boundaryType: $boundaryType, protectedMinutes: $protectedMinutes, violationEvents: $violationEvents)';
}


}

/// @nodoc
abstract mixin class _$OffDutyBoundaryCopyWith<$Res> implements $OffDutyBoundaryCopyWith<$Res> {
  factory _$OffDutyBoundaryCopyWith(_OffDutyBoundary value, $Res Function(_OffDutyBoundary) _then) = __$OffDutyBoundaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, DateTime offClockStart, DateTime? offClockEnd, bool isBoundaryActive, String boundaryType, int protectedMinutes, List<String> violationEvents
});




}
/// @nodoc
class __$OffDutyBoundaryCopyWithImpl<$Res>
    implements _$OffDutyBoundaryCopyWith<$Res> {
  __$OffDutyBoundaryCopyWithImpl(this._self, this._then);

  final _OffDutyBoundary _self;
  final $Res Function(_OffDutyBoundary) _then;

/// Create a copy of OffDutyBoundary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? offClockStart = null,Object? offClockEnd = freezed,Object? isBoundaryActive = null,Object? boundaryType = null,Object? protectedMinutes = null,Object? violationEvents = null,}) {
  return _then(_OffDutyBoundary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,offClockStart: null == offClockStart ? _self.offClockStart : offClockStart // ignore: cast_nullable_to_non_nullable
as DateTime,offClockEnd: freezed == offClockEnd ? _self.offClockEnd : offClockEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,isBoundaryActive: null == isBoundaryActive ? _self.isBoundaryActive : isBoundaryActive // ignore: cast_nullable_to_non_nullable
as bool,boundaryType: null == boundaryType ? _self.boundaryType : boundaryType // ignore: cast_nullable_to_non_nullable
as String,protectedMinutes: null == protectedMinutes ? _self.protectedMinutes : protectedMinutes // ignore: cast_nullable_to_non_nullable
as int,violationEvents: null == violationEvents ? _self._violationEvents : violationEvents // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$ReconcileEntry {

 String get id; String get employeeId; DateTime get eventTime; String get eventType; String get status; String? get localData; String? get serverData; DateTime? get syncedAt; String? get conflictReason;
/// Create a copy of ReconcileEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReconcileEntryCopyWith<ReconcileEntry> get copyWith => _$ReconcileEntryCopyWithImpl<ReconcileEntry>(this as ReconcileEntry, _$identity);

  /// Serializes this ReconcileEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReconcileEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReconcileEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.eventTime, _this.eventTime) || other.eventTime == _this.eventTime)&&(identical(other.eventType, _this.eventType) || other.eventType == _this.eventType)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.localData, _this.localData) || other.localData == _this.localData)&&(identical(other.serverData, _this.serverData) || other.serverData == _this.serverData)&&(identical(other.syncedAt, _this.syncedAt) || other.syncedAt == _this.syncedAt)&&(identical(other.conflictReason, _this.conflictReason) || other.conflictReason == _this.conflictReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReconcileEntry;
  return Object.hash(runtimeType,_this.id,_this.employeeId,_this.eventTime,_this.eventType,_this.status,_this.localData,_this.serverData,_this.syncedAt,_this.conflictReason);
}

@override
String toString() {
  final _this = this as ReconcileEntry;
  return 'ReconcileEntry(id: ${_this.id}, employeeId: ${_this.employeeId}, eventTime: ${_this.eventTime}, eventType: ${_this.eventType}, status: ${_this.status}, localData: ${_this.localData}, serverData: ${_this.serverData}, syncedAt: ${_this.syncedAt}, conflictReason: ${_this.conflictReason})';
}


}

/// @nodoc
abstract mixin class $ReconcileEntryCopyWith<$Res>  {
  factory $ReconcileEntryCopyWith(ReconcileEntry value, $Res Function(ReconcileEntry) _then) = _$ReconcileEntryCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, DateTime eventTime, String eventType, String status, String? localData, String? serverData, DateTime? syncedAt, String? conflictReason
});




}
/// @nodoc
class _$ReconcileEntryCopyWithImpl<$Res>
    implements $ReconcileEntryCopyWith<$Res> {
  _$ReconcileEntryCopyWithImpl(this._self, this._then);

  final ReconcileEntry _self;
  final $Res Function(ReconcileEntry) _then;

/// Create a copy of ReconcileEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? eventTime = null,Object? eventType = null,Object? status = null,Object? localData = freezed,Object? serverData = freezed,Object? syncedAt = freezed,Object? conflictReason = freezed,}) {
  return _then(ReconcileEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,eventTime: null == eventTime ? _self.eventTime : eventTime // ignore: cast_nullable_to_non_nullable
as DateTime,eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,localData: freezed == localData ? _self.localData : localData // ignore: cast_nullable_to_non_nullable
as String?,serverData: freezed == serverData ? _self.serverData : serverData // ignore: cast_nullable_to_non_nullable
as String?,syncedAt: freezed == syncedAt ? _self.syncedAt : syncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,conflictReason: freezed == conflictReason ? _self.conflictReason : conflictReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReconcileEntry].
extension ReconcileEntryPatterns on ReconcileEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReconcileEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReconcileEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReconcileEntry value)  $default,){
final _that = this;
switch (_that) {
case _ReconcileEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReconcileEntry value)?  $default,){
final _that = this;
switch (_that) {
case _ReconcileEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime eventTime,  String eventType,  String status,  String? localData,  String? serverData,  DateTime? syncedAt,  String? conflictReason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReconcileEntry() when $default != null:
return $default(_that.id,_that.employeeId,_that.eventTime,_that.eventType,_that.status,_that.localData,_that.serverData,_that.syncedAt,_that.conflictReason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime eventTime,  String eventType,  String status,  String? localData,  String? serverData,  DateTime? syncedAt,  String? conflictReason)  $default,) {final _that = this;
switch (_that) {
case _ReconcileEntry():
return $default(_that.id,_that.employeeId,_that.eventTime,_that.eventType,_that.status,_that.localData,_that.serverData,_that.syncedAt,_that.conflictReason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  DateTime eventTime,  String eventType,  String status,  String? localData,  String? serverData,  DateTime? syncedAt,  String? conflictReason)?  $default,) {final _that = this;
switch (_that) {
case _ReconcileEntry() when $default != null:
return $default(_that.id,_that.employeeId,_that.eventTime,_that.eventType,_that.status,_that.localData,_that.serverData,_that.syncedAt,_that.conflictReason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReconcileEntry implements ReconcileEntry {
  const _ReconcileEntry({required this.id, required this.employeeId, required this.eventTime, required this.eventType, required this.status, required this.localData, required this.serverData, required this.syncedAt, required this.conflictReason});
  factory _ReconcileEntry.fromJson(Map<String, dynamic> json) => _$ReconcileEntryFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  DateTime eventTime;
@override final  String eventType;
@override final  String status;
@override final  String? localData;
@override final  String? serverData;
@override final  DateTime? syncedAt;
@override final  String? conflictReason;

/// Create a copy of ReconcileEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReconcileEntryCopyWith<_ReconcileEntry> get copyWith => __$ReconcileEntryCopyWithImpl<_ReconcileEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReconcileEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReconcileEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.eventTime, eventTime) || other.eventTime == eventTime)&&(identical(other.eventType, eventType) || other.eventType == eventType)&&(identical(other.status, status) || other.status == status)&&(identical(other.localData, localData) || other.localData == localData)&&(identical(other.serverData, serverData) || other.serverData == serverData)&&(identical(other.syncedAt, syncedAt) || other.syncedAt == syncedAt)&&(identical(other.conflictReason, conflictReason) || other.conflictReason == conflictReason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,employeeId,eventTime,eventType,status,localData,serverData,syncedAt,conflictReason);
}

@override
String toString() {
    return 'ReconcileEntry(id: $id, employeeId: $employeeId, eventTime: $eventTime, eventType: $eventType, status: $status, localData: $localData, serverData: $serverData, syncedAt: $syncedAt, conflictReason: $conflictReason)';
}


}

/// @nodoc
abstract mixin class _$ReconcileEntryCopyWith<$Res> implements $ReconcileEntryCopyWith<$Res> {
  factory _$ReconcileEntryCopyWith(_ReconcileEntry value, $Res Function(_ReconcileEntry) _then) = __$ReconcileEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, DateTime eventTime, String eventType, String status, String? localData, String? serverData, DateTime? syncedAt, String? conflictReason
});




}
/// @nodoc
class __$ReconcileEntryCopyWithImpl<$Res>
    implements _$ReconcileEntryCopyWith<$Res> {
  __$ReconcileEntryCopyWithImpl(this._self, this._then);

  final _ReconcileEntry _self;
  final $Res Function(_ReconcileEntry) _then;

/// Create a copy of ReconcileEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? eventTime = null,Object? eventType = null,Object? status = null,Object? localData = freezed,Object? serverData = freezed,Object? syncedAt = freezed,Object? conflictReason = freezed,}) {
  return _then(_ReconcileEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,eventTime: null == eventTime ? _self.eventTime : eventTime // ignore: cast_nullable_to_non_nullable
as DateTime,eventType: null == eventType ? _self.eventType : eventType // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,localData: freezed == localData ? _self.localData : localData // ignore: cast_nullable_to_non_nullable
as String?,serverData: freezed == serverData ? _self.serverData : serverData // ignore: cast_nullable_to_non_nullable
as String?,syncedAt: freezed == syncedAt ? _self.syncedAt : syncedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,conflictReason: freezed == conflictReason ? _self.conflictReason : conflictReason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$BackgroundSyncRequest {

 String get employeeId; DateTime get lastSyncAt; List<String> get pendingEventIds;
/// Create a copy of BackgroundSyncRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackgroundSyncRequestCopyWith<BackgroundSyncRequest> get copyWith => _$BackgroundSyncRequestCopyWithImpl<BackgroundSyncRequest>(this as BackgroundSyncRequest, _$identity);

  /// Serializes this BackgroundSyncRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BackgroundSyncRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackgroundSyncRequest&&(identical(other.employeeId, _this.employeeId) || other.employeeId == _this.employeeId)&&(identical(other.lastSyncAt, _this.lastSyncAt) || other.lastSyncAt == _this.lastSyncAt)&&const DeepCollectionEquality().equals(other.pendingEventIds, _this.pendingEventIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BackgroundSyncRequest;
  return Object.hash(runtimeType,_this.employeeId,_this.lastSyncAt,const DeepCollectionEquality().hash(_this.pendingEventIds));
}

@override
String toString() {
  final _this = this as BackgroundSyncRequest;
  return 'BackgroundSyncRequest(employeeId: ${_this.employeeId}, lastSyncAt: ${_this.lastSyncAt}, pendingEventIds: ${_this.pendingEventIds})';
}


}

/// @nodoc
abstract mixin class $BackgroundSyncRequestCopyWith<$Res>  {
  factory $BackgroundSyncRequestCopyWith(BackgroundSyncRequest value, $Res Function(BackgroundSyncRequest) _then) = _$BackgroundSyncRequestCopyWithImpl;
@useResult
$Res call({
 String employeeId, DateTime lastSyncAt, List<String> pendingEventIds
});




}
/// @nodoc
class _$BackgroundSyncRequestCopyWithImpl<$Res>
    implements $BackgroundSyncRequestCopyWith<$Res> {
  _$BackgroundSyncRequestCopyWithImpl(this._self, this._then);

  final BackgroundSyncRequest _self;
  final $Res Function(BackgroundSyncRequest) _then;

/// Create a copy of BackgroundSyncRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = null,Object? lastSyncAt = null,Object? pendingEventIds = null,}) {
  return _then(BackgroundSyncRequest(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,lastSyncAt: null == lastSyncAt ? _self.lastSyncAt : lastSyncAt // ignore: cast_nullable_to_non_nullable
as DateTime,pendingEventIds: null == pendingEventIds ? _self.pendingEventIds : pendingEventIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BackgroundSyncRequest].
extension BackgroundSyncRequestPatterns on BackgroundSyncRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackgroundSyncRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackgroundSyncRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackgroundSyncRequest value)  $default,){
final _that = this;
switch (_that) {
case _BackgroundSyncRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackgroundSyncRequest value)?  $default,){
final _that = this;
switch (_that) {
case _BackgroundSyncRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String employeeId,  DateTime lastSyncAt,  List<String> pendingEventIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackgroundSyncRequest() when $default != null:
return $default(_that.employeeId,_that.lastSyncAt,_that.pendingEventIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String employeeId,  DateTime lastSyncAt,  List<String> pendingEventIds)  $default,) {final _that = this;
switch (_that) {
case _BackgroundSyncRequest():
return $default(_that.employeeId,_that.lastSyncAt,_that.pendingEventIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String employeeId,  DateTime lastSyncAt,  List<String> pendingEventIds)?  $default,) {final _that = this;
switch (_that) {
case _BackgroundSyncRequest() when $default != null:
return $default(_that.employeeId,_that.lastSyncAt,_that.pendingEventIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BackgroundSyncRequest implements BackgroundSyncRequest {
  const _BackgroundSyncRequest({required this.employeeId, required this.lastSyncAt, required  List<String> pendingEventIds}): _pendingEventIds = pendingEventIds;
  factory _BackgroundSyncRequest.fromJson(Map<String, dynamic> json) => _$BackgroundSyncRequestFromJson(json);

@override final  String employeeId;
@override final  DateTime lastSyncAt;
 final  List<String> _pendingEventIds;
@override List<String> get pendingEventIds {
  if (_pendingEventIds is EqualUnmodifiableListView) return _pendingEventIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pendingEventIds);
}


/// Create a copy of BackgroundSyncRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackgroundSyncRequestCopyWith<_BackgroundSyncRequest> get copyWith => __$BackgroundSyncRequestCopyWithImpl<_BackgroundSyncRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BackgroundSyncRequestToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackgroundSyncRequest&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.lastSyncAt, lastSyncAt) || other.lastSyncAt == lastSyncAt)&&const DeepCollectionEquality().equals(other.pendingEventIds, _pendingEventIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,employeeId,lastSyncAt,const DeepCollectionEquality().hash(_pendingEventIds));
}

@override
String toString() {
    return 'BackgroundSyncRequest(employeeId: $employeeId, lastSyncAt: $lastSyncAt, pendingEventIds: $pendingEventIds)';
}


}

/// @nodoc
abstract mixin class _$BackgroundSyncRequestCopyWith<$Res> implements $BackgroundSyncRequestCopyWith<$Res> {
  factory _$BackgroundSyncRequestCopyWith(_BackgroundSyncRequest value, $Res Function(_BackgroundSyncRequest) _then) = __$BackgroundSyncRequestCopyWithImpl;
@override @useResult
$Res call({
 String employeeId, DateTime lastSyncAt, List<String> pendingEventIds
});




}
/// @nodoc
class __$BackgroundSyncRequestCopyWithImpl<$Res>
    implements _$BackgroundSyncRequestCopyWith<$Res> {
  __$BackgroundSyncRequestCopyWithImpl(this._self, this._then);

  final _BackgroundSyncRequest _self;
  final $Res Function(_BackgroundSyncRequest) _then;

/// Create a copy of BackgroundSyncRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = null,Object? lastSyncAt = null,Object? pendingEventIds = null,}) {
  return _then(_BackgroundSyncRequest(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,lastSyncAt: null == lastSyncAt ? _self.lastSyncAt : lastSyncAt // ignore: cast_nullable_to_non_nullable
as DateTime,pendingEventIds: null == pendingEventIds ? _self._pendingEventIds : pendingEventIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
