// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JobDraft {

 String get title; String get description; String get requirements; int? get categoryId; String get city; JobType get jobType; int? get salaryMin; int? get salaryMax;
/// Create a copy of JobDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobDraftCopyWith<JobDraft> get copyWith => _$JobDraftCopyWithImpl<JobDraft>(this as JobDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as JobDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobDraft&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.requirements, _this.requirements) || other.requirements == _this.requirements)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.jobType, _this.jobType) || other.jobType == _this.jobType)&&(identical(other.salaryMin, _this.salaryMin) || other.salaryMin == _this.salaryMin)&&(identical(other.salaryMax, _this.salaryMax) || other.salaryMax == _this.salaryMax));
}


@override
int get hashCode {
  final _this = this as JobDraft;
  return Object.hash(runtimeType,_this.title,_this.description,_this.requirements,_this.categoryId,_this.city,_this.jobType,_this.salaryMin,_this.salaryMax);
}

@override
String toString() {
  final _this = this as JobDraft;
  return 'JobDraft(title: ${_this.title}, description: ${_this.description}, requirements: ${_this.requirements}, categoryId: ${_this.categoryId}, city: ${_this.city}, jobType: ${_this.jobType}, salaryMin: ${_this.salaryMin}, salaryMax: ${_this.salaryMax})';
}


}

/// @nodoc
abstract mixin class $JobDraftCopyWith<$Res>  {
  factory $JobDraftCopyWith(JobDraft value, $Res Function(JobDraft) _then) = _$JobDraftCopyWithImpl;
@useResult
$Res call({
 String title, String description, String requirements, int? categoryId, String city, JobType jobType, int? salaryMin, int? salaryMax
});




}
/// @nodoc
class _$JobDraftCopyWithImpl<$Res>
    implements $JobDraftCopyWith<$Res> {
  _$JobDraftCopyWithImpl(this._self, this._then);

  final JobDraft _self;
  final $Res Function(JobDraft) _then;

/// Create a copy of JobDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? description = null,Object? requirements = null,Object? categoryId = freezed,Object? city = null,Object? jobType = null,Object? salaryMin = freezed,Object? salaryMax = freezed,}) {
  return _then(JobDraft(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,requirements: null == requirements ? _self.requirements : requirements // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,jobType: null == jobType ? _self.jobType : jobType // ignore: cast_nullable_to_non_nullable
as JobType,salaryMin: freezed == salaryMin ? _self.salaryMin : salaryMin // ignore: cast_nullable_to_non_nullable
as int?,salaryMax: freezed == salaryMax ? _self.salaryMax : salaryMax // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [JobDraft].
extension JobDraftPatterns on JobDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JobDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JobDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JobDraft value)  $default,){
final _that = this;
switch (_that) {
case _JobDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JobDraft value)?  $default,){
final _that = this;
switch (_that) {
case _JobDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String description,  String requirements,  int? categoryId,  String city,  JobType jobType,  int? salaryMin,  int? salaryMax)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JobDraft() when $default != null:
return $default(_that.title,_that.description,_that.requirements,_that.categoryId,_that.city,_that.jobType,_that.salaryMin,_that.salaryMax);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String description,  String requirements,  int? categoryId,  String city,  JobType jobType,  int? salaryMin,  int? salaryMax)  $default,) {final _that = this;
switch (_that) {
case _JobDraft():
return $default(_that.title,_that.description,_that.requirements,_that.categoryId,_that.city,_that.jobType,_that.salaryMin,_that.salaryMax);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String description,  String requirements,  int? categoryId,  String city,  JobType jobType,  int? salaryMin,  int? salaryMax)?  $default,) {final _that = this;
switch (_that) {
case _JobDraft() when $default != null:
return $default(_that.title,_that.description,_that.requirements,_that.categoryId,_that.city,_that.jobType,_that.salaryMin,_that.salaryMax);case _:
  return null;

}
}

}

/// @nodoc


class _JobDraft extends JobDraft {
  const _JobDraft({required this.title, required this.description, this.requirements = '', this.categoryId, this.city = '', this.jobType = JobType.fullTime, this.salaryMin, this.salaryMax}): super._();
  

@override final  String title;
@override final  String description;
@override@JsonKey() final  String requirements;
@override final  int? categoryId;
@override@JsonKey() final  String city;
@override@JsonKey() final  JobType jobType;
@override final  int? salaryMin;
@override final  int? salaryMax;

/// Create a copy of JobDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobDraftCopyWith<_JobDraft> get copyWith => __$JobDraftCopyWithImpl<_JobDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobDraft&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.requirements, requirements) || other.requirements == requirements)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.city, city) || other.city == city)&&(identical(other.jobType, jobType) || other.jobType == jobType)&&(identical(other.salaryMin, salaryMin) || other.salaryMin == salaryMin)&&(identical(other.salaryMax, salaryMax) || other.salaryMax == salaryMax));
}


@override
int get hashCode {
    return Object.hash(runtimeType,title,description,requirements,categoryId,city,jobType,salaryMin,salaryMax);
}

@override
String toString() {
    return 'JobDraft(title: $title, description: $description, requirements: $requirements, categoryId: $categoryId, city: $city, jobType: $jobType, salaryMin: $salaryMin, salaryMax: $salaryMax)';
}


}

/// @nodoc
abstract mixin class _$JobDraftCopyWith<$Res> implements $JobDraftCopyWith<$Res> {
  factory _$JobDraftCopyWith(_JobDraft value, $Res Function(_JobDraft) _then) = __$JobDraftCopyWithImpl;
@override @useResult
$Res call({
 String title, String description, String requirements, int? categoryId, String city, JobType jobType, int? salaryMin, int? salaryMax
});




}
/// @nodoc
class __$JobDraftCopyWithImpl<$Res>
    implements _$JobDraftCopyWith<$Res> {
  __$JobDraftCopyWithImpl(this._self, this._then);

  final _JobDraft _self;
  final $Res Function(_JobDraft) _then;

/// Create a copy of JobDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? description = null,Object? requirements = null,Object? categoryId = freezed,Object? city = null,Object? jobType = null,Object? salaryMin = freezed,Object? salaryMax = freezed,}) {
  return _then(_JobDraft(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,requirements: null == requirements ? _self.requirements : requirements // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,jobType: null == jobType ? _self.jobType : jobType // ignore: cast_nullable_to_non_nullable
as JobType,salaryMin: freezed == salaryMin ? _self.salaryMin : salaryMin // ignore: cast_nullable_to_non_nullable
as int?,salaryMax: freezed == salaryMax ? _self.salaryMax : salaryMax // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
