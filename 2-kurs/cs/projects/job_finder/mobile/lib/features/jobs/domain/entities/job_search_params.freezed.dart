// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_search_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JobSearchParams {

 String get query; int? get categoryId; String get city; JobType? get jobType; int? get salaryMin; int get offset; int get limit;
/// Create a copy of JobSearchParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobSearchParamsCopyWith<JobSearchParams> get copyWith => _$JobSearchParamsCopyWithImpl<JobSearchParams>(this as JobSearchParams, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as JobSearchParams;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobSearchParams&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.jobType, _this.jobType) || other.jobType == _this.jobType)&&(identical(other.salaryMin, _this.salaryMin) || other.salaryMin == _this.salaryMin)&&(identical(other.offset, _this.offset) || other.offset == _this.offset)&&(identical(other.limit, _this.limit) || other.limit == _this.limit));
}


@override
int get hashCode {
  final _this = this as JobSearchParams;
  return Object.hash(runtimeType,_this.query,_this.categoryId,_this.city,_this.jobType,_this.salaryMin,_this.offset,_this.limit);
}

@override
String toString() {
  final _this = this as JobSearchParams;
  return 'JobSearchParams(query: ${_this.query}, categoryId: ${_this.categoryId}, city: ${_this.city}, jobType: ${_this.jobType}, salaryMin: ${_this.salaryMin}, offset: ${_this.offset}, limit: ${_this.limit})';
}


}

/// @nodoc
abstract mixin class $JobSearchParamsCopyWith<$Res>  {
  factory $JobSearchParamsCopyWith(JobSearchParams value, $Res Function(JobSearchParams) _then) = _$JobSearchParamsCopyWithImpl;
@useResult
$Res call({
 String query, int? categoryId, String city, JobType? jobType, int? salaryMin, int offset, int limit
});




}
/// @nodoc
class _$JobSearchParamsCopyWithImpl<$Res>
    implements $JobSearchParamsCopyWith<$Res> {
  _$JobSearchParamsCopyWithImpl(this._self, this._then);

  final JobSearchParams _self;
  final $Res Function(JobSearchParams) _then;

/// Create a copy of JobSearchParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? categoryId = freezed,Object? city = null,Object? jobType = freezed,Object? salaryMin = freezed,Object? offset = null,Object? limit = null,}) {
  return _then(JobSearchParams(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,jobType: freezed == jobType ? _self.jobType : jobType // ignore: cast_nullable_to_non_nullable
as JobType?,salaryMin: freezed == salaryMin ? _self.salaryMin : salaryMin // ignore: cast_nullable_to_non_nullable
as int?,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [JobSearchParams].
extension JobSearchParamsPatterns on JobSearchParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JobSearchParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JobSearchParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JobSearchParams value)  $default,){
final _that = this;
switch (_that) {
case _JobSearchParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JobSearchParams value)?  $default,){
final _that = this;
switch (_that) {
case _JobSearchParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  int? categoryId,  String city,  JobType? jobType,  int? salaryMin,  int offset,  int limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JobSearchParams() when $default != null:
return $default(_that.query,_that.categoryId,_that.city,_that.jobType,_that.salaryMin,_that.offset,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  int? categoryId,  String city,  JobType? jobType,  int? salaryMin,  int offset,  int limit)  $default,) {final _that = this;
switch (_that) {
case _JobSearchParams():
return $default(_that.query,_that.categoryId,_that.city,_that.jobType,_that.salaryMin,_that.offset,_that.limit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  int? categoryId,  String city,  JobType? jobType,  int? salaryMin,  int offset,  int limit)?  $default,) {final _that = this;
switch (_that) {
case _JobSearchParams() when $default != null:
return $default(_that.query,_that.categoryId,_that.city,_that.jobType,_that.salaryMin,_that.offset,_that.limit);case _:
  return null;

}
}

}

/// @nodoc


class _JobSearchParams extends JobSearchParams {
  const _JobSearchParams({this.query = '', this.categoryId, this.city = '', this.jobType, this.salaryMin, this.offset = 0, this.limit = 20}): super._();
  

@override@JsonKey() final  String query;
@override final  int? categoryId;
@override@JsonKey() final  String city;
@override final  JobType? jobType;
@override final  int? salaryMin;
@override@JsonKey() final  int offset;
@override@JsonKey() final  int limit;

/// Create a copy of JobSearchParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobSearchParamsCopyWith<_JobSearchParams> get copyWith => __$JobSearchParamsCopyWithImpl<_JobSearchParams>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobSearchParams&&(identical(other.query, query) || other.query == query)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.city, city) || other.city == city)&&(identical(other.jobType, jobType) || other.jobType == jobType)&&(identical(other.salaryMin, salaryMin) || other.salaryMin == salaryMin)&&(identical(other.offset, offset) || other.offset == offset)&&(identical(other.limit, limit) || other.limit == limit));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,categoryId,city,jobType,salaryMin,offset,limit);
}

@override
String toString() {
    return 'JobSearchParams(query: $query, categoryId: $categoryId, city: $city, jobType: $jobType, salaryMin: $salaryMin, offset: $offset, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$JobSearchParamsCopyWith<$Res> implements $JobSearchParamsCopyWith<$Res> {
  factory _$JobSearchParamsCopyWith(_JobSearchParams value, $Res Function(_JobSearchParams) _then) = __$JobSearchParamsCopyWithImpl;
@override @useResult
$Res call({
 String query, int? categoryId, String city, JobType? jobType, int? salaryMin, int offset, int limit
});




}
/// @nodoc
class __$JobSearchParamsCopyWithImpl<$Res>
    implements _$JobSearchParamsCopyWith<$Res> {
  __$JobSearchParamsCopyWithImpl(this._self, this._then);

  final _JobSearchParams _self;
  final $Res Function(_JobSearchParams) _then;

/// Create a copy of JobSearchParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? categoryId = freezed,Object? city = null,Object? jobType = freezed,Object? salaryMin = freezed,Object? offset = null,Object? limit = null,}) {
  return _then(_JobSearchParams(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,jobType: freezed == jobType ? _self.jobType : jobType // ignore: cast_nullable_to_non_nullable
as JobType?,salaryMin: freezed == salaryMin ? _self.salaryMin : salaryMin // ignore: cast_nullable_to_non_nullable
as int?,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
