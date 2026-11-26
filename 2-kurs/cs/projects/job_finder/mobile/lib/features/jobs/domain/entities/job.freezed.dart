// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Job {

 int get id; int get companyId; String get companyName; int? get categoryId; String get categoryName; String get title; String get description; String get requirements; String get city; JobType get jobType; int? get salaryMin; int? get salaryMax; JobStatus get status; DateTime? get createdAt;
/// Create a copy of Job
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobCopyWith<Job> get copyWith => _$JobCopyWithImpl<Job>(this as Job, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Job;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Job&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.companyId, _this.companyId) || other.companyId == _this.companyId)&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.categoryName, _this.categoryName) || other.categoryName == _this.categoryName)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.requirements, _this.requirements) || other.requirements == _this.requirements)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.jobType, _this.jobType) || other.jobType == _this.jobType)&&(identical(other.salaryMin, _this.salaryMin) || other.salaryMin == _this.salaryMin)&&(identical(other.salaryMax, _this.salaryMax) || other.salaryMax == _this.salaryMax)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as Job;
  return Object.hash(runtimeType,_this.id,_this.companyId,_this.companyName,_this.categoryId,_this.categoryName,_this.title,_this.description,_this.requirements,_this.city,_this.jobType,_this.salaryMin,_this.salaryMax,_this.status,_this.createdAt);
}

@override
String toString() {
  final _this = this as Job;
  return 'Job(id: ${_this.id}, companyId: ${_this.companyId}, companyName: ${_this.companyName}, categoryId: ${_this.categoryId}, categoryName: ${_this.categoryName}, title: ${_this.title}, description: ${_this.description}, requirements: ${_this.requirements}, city: ${_this.city}, jobType: ${_this.jobType}, salaryMin: ${_this.salaryMin}, salaryMax: ${_this.salaryMax}, status: ${_this.status}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $JobCopyWith<$Res>  {
  factory $JobCopyWith(Job value, $Res Function(Job) _then) = _$JobCopyWithImpl;
@useResult
$Res call({
 int id, int companyId, String companyName, int? categoryId, String categoryName, String title, String description, String requirements, String city, JobType jobType, int? salaryMin, int? salaryMax, JobStatus status, DateTime? createdAt
});




}
/// @nodoc
class _$JobCopyWithImpl<$Res>
    implements $JobCopyWith<$Res> {
  _$JobCopyWithImpl(this._self, this._then);

  final Job _self;
  final $Res Function(Job) _then;

/// Create a copy of Job
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? companyId = null,Object? companyName = null,Object? categoryId = freezed,Object? categoryName = null,Object? title = null,Object? description = null,Object? requirements = null,Object? city = null,Object? jobType = null,Object? salaryMin = freezed,Object? salaryMax = freezed,Object? status = null,Object? createdAt = freezed,}) {
  return _then(Job(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,companyId: null == companyId ? _self.companyId : companyId // ignore: cast_nullable_to_non_nullable
as int,companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,requirements: null == requirements ? _self.requirements : requirements // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,jobType: null == jobType ? _self.jobType : jobType // ignore: cast_nullable_to_non_nullable
as JobType,salaryMin: freezed == salaryMin ? _self.salaryMin : salaryMin // ignore: cast_nullable_to_non_nullable
as int?,salaryMax: freezed == salaryMax ? _self.salaryMax : salaryMax // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as JobStatus,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Job].
extension JobPatterns on Job {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Job value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Job() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Job value)  $default,){
final _that = this;
switch (_that) {
case _Job():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Job value)?  $default,){
final _that = this;
switch (_that) {
case _Job() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int companyId,  String companyName,  int? categoryId,  String categoryName,  String title,  String description,  String requirements,  String city,  JobType jobType,  int? salaryMin,  int? salaryMax,  JobStatus status,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Job() when $default != null:
return $default(_that.id,_that.companyId,_that.companyName,_that.categoryId,_that.categoryName,_that.title,_that.description,_that.requirements,_that.city,_that.jobType,_that.salaryMin,_that.salaryMax,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int companyId,  String companyName,  int? categoryId,  String categoryName,  String title,  String description,  String requirements,  String city,  JobType jobType,  int? salaryMin,  int? salaryMax,  JobStatus status,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Job():
return $default(_that.id,_that.companyId,_that.companyName,_that.categoryId,_that.categoryName,_that.title,_that.description,_that.requirements,_that.city,_that.jobType,_that.salaryMin,_that.salaryMax,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int companyId,  String companyName,  int? categoryId,  String categoryName,  String title,  String description,  String requirements,  String city,  JobType jobType,  int? salaryMin,  int? salaryMax,  JobStatus status,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Job() when $default != null:
return $default(_that.id,_that.companyId,_that.companyName,_that.categoryId,_that.categoryName,_that.title,_that.description,_that.requirements,_that.city,_that.jobType,_that.salaryMin,_that.salaryMax,_that.status,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _Job implements Job {
  const _Job({required this.id, required this.companyId, required this.companyName, this.categoryId, this.categoryName = '', required this.title, required this.description, this.requirements = '', this.city = '', this.jobType = JobType.fullTime, this.salaryMin, this.salaryMax, this.status = JobStatus.open, this.createdAt});
  

@override final  int id;
@override final  int companyId;
@override final  String companyName;
@override final  int? categoryId;
@override@JsonKey() final  String categoryName;
@override final  String title;
@override final  String description;
@override@JsonKey() final  String requirements;
@override@JsonKey() final  String city;
@override@JsonKey() final  JobType jobType;
@override final  int? salaryMin;
@override final  int? salaryMax;
@override@JsonKey() final  JobStatus status;
@override final  DateTime? createdAt;

/// Create a copy of Job
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobCopyWith<_Job> get copyWith => __$JobCopyWithImpl<_Job>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Job&&(identical(other.id, id) || other.id == id)&&(identical(other.companyId, companyId) || other.companyId == companyId)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.requirements, requirements) || other.requirements == requirements)&&(identical(other.city, city) || other.city == city)&&(identical(other.jobType, jobType) || other.jobType == jobType)&&(identical(other.salaryMin, salaryMin) || other.salaryMin == salaryMin)&&(identical(other.salaryMax, salaryMax) || other.salaryMax == salaryMax)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,companyId,companyName,categoryId,categoryName,title,description,requirements,city,jobType,salaryMin,salaryMax,status,createdAt);
}

@override
String toString() {
    return 'Job(id: $id, companyId: $companyId, companyName: $companyName, categoryId: $categoryId, categoryName: $categoryName, title: $title, description: $description, requirements: $requirements, city: $city, jobType: $jobType, salaryMin: $salaryMin, salaryMax: $salaryMax, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$JobCopyWith<$Res> implements $JobCopyWith<$Res> {
  factory _$JobCopyWith(_Job value, $Res Function(_Job) _then) = __$JobCopyWithImpl;
@override @useResult
$Res call({
 int id, int companyId, String companyName, int? categoryId, String categoryName, String title, String description, String requirements, String city, JobType jobType, int? salaryMin, int? salaryMax, JobStatus status, DateTime? createdAt
});




}
/// @nodoc
class __$JobCopyWithImpl<$Res>
    implements _$JobCopyWith<$Res> {
  __$JobCopyWithImpl(this._self, this._then);

  final _Job _self;
  final $Res Function(_Job) _then;

/// Create a copy of Job
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? companyId = null,Object? companyName = null,Object? categoryId = freezed,Object? categoryName = null,Object? title = null,Object? description = null,Object? requirements = null,Object? city = null,Object? jobType = null,Object? salaryMin = freezed,Object? salaryMax = freezed,Object? status = null,Object? createdAt = freezed,}) {
  return _then(_Job(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,companyId: null == companyId ? _self.companyId : companyId // ignore: cast_nullable_to_non_nullable
as int,companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,requirements: null == requirements ? _self.requirements : requirements // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,jobType: null == jobType ? _self.jobType : jobType // ignore: cast_nullable_to_non_nullable
as JobType,salaryMin: freezed == salaryMin ? _self.salaryMin : salaryMin // ignore: cast_nullable_to_non_nullable
as int?,salaryMax: freezed == salaryMax ? _self.salaryMax : salaryMax // ignore: cast_nullable_to_non_nullable
as int?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as JobStatus,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
