// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'jobs_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JobsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'JobsEvent()';
}


}

/// @nodoc
class $JobsEventCopyWith<$Res>  {
$JobsEventCopyWith(JobsEvent _, $Res Function(JobsEvent) __);
}


/// Adds pattern-matching-related methods to [JobsEvent].
extension JobsEventPatterns on JobsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( JobsStarted value)?  started,TResult Function( JobsRefreshed value)?  refreshed,TResult Function( JobsQueryChanged value)?  queryChanged,TResult Function( JobsCategorySelected value)?  categorySelected,TResult Function( JobsFiltersApplied value)?  filtersApplied,TResult Function( JobsLoadMore value)?  loadMore,required TResult orElse(),}){
final _that = this;
switch (_that) {
case JobsStarted() when started != null:
return started(_that);case JobsRefreshed() when refreshed != null:
return refreshed(_that);case JobsQueryChanged() when queryChanged != null:
return queryChanged(_that);case JobsCategorySelected() when categorySelected != null:
return categorySelected(_that);case JobsFiltersApplied() when filtersApplied != null:
return filtersApplied(_that);case JobsLoadMore() when loadMore != null:
return loadMore(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( JobsStarted value)  started,required TResult Function( JobsRefreshed value)  refreshed,required TResult Function( JobsQueryChanged value)  queryChanged,required TResult Function( JobsCategorySelected value)  categorySelected,required TResult Function( JobsFiltersApplied value)  filtersApplied,required TResult Function( JobsLoadMore value)  loadMore,}){
final _that = this;
switch (_that) {
case JobsStarted():
return started(_that);case JobsRefreshed():
return refreshed(_that);case JobsQueryChanged():
return queryChanged(_that);case JobsCategorySelected():
return categorySelected(_that);case JobsFiltersApplied():
return filtersApplied(_that);case JobsLoadMore():
return loadMore(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( JobsStarted value)?  started,TResult? Function( JobsRefreshed value)?  refreshed,TResult? Function( JobsQueryChanged value)?  queryChanged,TResult? Function( JobsCategorySelected value)?  categorySelected,TResult? Function( JobsFiltersApplied value)?  filtersApplied,TResult? Function( JobsLoadMore value)?  loadMore,}){
final _that = this;
switch (_that) {
case JobsStarted() when started != null:
return started(_that);case JobsRefreshed() when refreshed != null:
return refreshed(_that);case JobsQueryChanged() when queryChanged != null:
return queryChanged(_that);case JobsCategorySelected() when categorySelected != null:
return categorySelected(_that);case JobsFiltersApplied() when filtersApplied != null:
return filtersApplied(_that);case JobsLoadMore() when loadMore != null:
return loadMore(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,TResult Function( String query)?  queryChanged,TResult Function( int? categoryId)?  categorySelected,TResult Function( String? city,  JobType? jobType,  int? salaryMin)?  filtersApplied,TResult Function()?  loadMore,required TResult orElse(),}) {final _that = this;
switch (_that) {
case JobsStarted() when started != null:
return started();case JobsRefreshed() when refreshed != null:
return refreshed();case JobsQueryChanged() when queryChanged != null:
return queryChanged(_that.query);case JobsCategorySelected() when categorySelected != null:
return categorySelected(_that.categoryId);case JobsFiltersApplied() when filtersApplied != null:
return filtersApplied(_that.city,_that.jobType,_that.salaryMin);case JobsLoadMore() when loadMore != null:
return loadMore();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,required TResult Function( String query)  queryChanged,required TResult Function( int? categoryId)  categorySelected,required TResult Function( String? city,  JobType? jobType,  int? salaryMin)  filtersApplied,required TResult Function()  loadMore,}) {final _that = this;
switch (_that) {
case JobsStarted():
return started();case JobsRefreshed():
return refreshed();case JobsQueryChanged():
return queryChanged(_that.query);case JobsCategorySelected():
return categorySelected(_that.categoryId);case JobsFiltersApplied():
return filtersApplied(_that.city,_that.jobType,_that.salaryMin);case JobsLoadMore():
return loadMore();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,TResult? Function( String query)?  queryChanged,TResult? Function( int? categoryId)?  categorySelected,TResult? Function( String? city,  JobType? jobType,  int? salaryMin)?  filtersApplied,TResult? Function()?  loadMore,}) {final _that = this;
switch (_that) {
case JobsStarted() when started != null:
return started();case JobsRefreshed() when refreshed != null:
return refreshed();case JobsQueryChanged() when queryChanged != null:
return queryChanged(_that.query);case JobsCategorySelected() when categorySelected != null:
return categorySelected(_that.categoryId);case JobsFiltersApplied() when filtersApplied != null:
return filtersApplied(_that.city,_that.jobType,_that.salaryMin);case JobsLoadMore() when loadMore != null:
return loadMore();case _:
  return null;

}
}

}

/// @nodoc


class JobsStarted implements JobsEvent {
  const JobsStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'JobsEvent.started()';
}


}




/// @nodoc


class JobsRefreshed implements JobsEvent {
  const JobsRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobsRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'JobsEvent.refreshed()';
}


}




/// @nodoc


class JobsQueryChanged implements JobsEvent {
  const JobsQueryChanged(this.query);
  

 final  String query;

/// Create a copy of JobsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobsQueryChangedCopyWith<JobsQueryChanged> get copyWith => _$JobsQueryChangedCopyWithImpl<JobsQueryChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobsQueryChanged&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query);
}

@override
String toString() {
    return 'JobsEvent.queryChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class $JobsQueryChangedCopyWith<$Res> implements $JobsEventCopyWith<$Res> {
  factory $JobsQueryChangedCopyWith(JobsQueryChanged value, $Res Function(JobsQueryChanged) _then) = _$JobsQueryChangedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$JobsQueryChangedCopyWithImpl<$Res>
    implements $JobsQueryChangedCopyWith<$Res> {
  _$JobsQueryChangedCopyWithImpl(this._self, this._then);

  final JobsQueryChanged _self;
  final $Res Function(JobsQueryChanged) _then;

/// Create a copy of JobsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(JobsQueryChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class JobsCategorySelected implements JobsEvent {
  const JobsCategorySelected(this.categoryId);
  

 final  int? categoryId;

/// Create a copy of JobsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobsCategorySelectedCopyWith<JobsCategorySelected> get copyWith => _$JobsCategorySelectedCopyWithImpl<JobsCategorySelected>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobsCategorySelected&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,categoryId);
}

@override
String toString() {
    return 'JobsEvent.categorySelected(categoryId: $categoryId)';
}


}

/// @nodoc
abstract mixin class $JobsCategorySelectedCopyWith<$Res> implements $JobsEventCopyWith<$Res> {
  factory $JobsCategorySelectedCopyWith(JobsCategorySelected value, $Res Function(JobsCategorySelected) _then) = _$JobsCategorySelectedCopyWithImpl;
@useResult
$Res call({
 int? categoryId
});




}
/// @nodoc
class _$JobsCategorySelectedCopyWithImpl<$Res>
    implements $JobsCategorySelectedCopyWith<$Res> {
  _$JobsCategorySelectedCopyWithImpl(this._self, this._then);

  final JobsCategorySelected _self;
  final $Res Function(JobsCategorySelected) _then;

/// Create a copy of JobsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? categoryId = freezed,}) {
  return _then(JobsCategorySelected(
freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class JobsFiltersApplied implements JobsEvent {
  const JobsFiltersApplied({this.city, this.jobType, this.salaryMin});
  

 final  String? city;
 final  JobType? jobType;
 final  int? salaryMin;

/// Create a copy of JobsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobsFiltersAppliedCopyWith<JobsFiltersApplied> get copyWith => _$JobsFiltersAppliedCopyWithImpl<JobsFiltersApplied>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobsFiltersApplied&&(identical(other.city, city) || other.city == city)&&(identical(other.jobType, jobType) || other.jobType == jobType)&&(identical(other.salaryMin, salaryMin) || other.salaryMin == salaryMin));
}


@override
int get hashCode {
    return Object.hash(runtimeType,city,jobType,salaryMin);
}

@override
String toString() {
    return 'JobsEvent.filtersApplied(city: $city, jobType: $jobType, salaryMin: $salaryMin)';
}


}

/// @nodoc
abstract mixin class $JobsFiltersAppliedCopyWith<$Res> implements $JobsEventCopyWith<$Res> {
  factory $JobsFiltersAppliedCopyWith(JobsFiltersApplied value, $Res Function(JobsFiltersApplied) _then) = _$JobsFiltersAppliedCopyWithImpl;
@useResult
$Res call({
 String? city, JobType? jobType, int? salaryMin
});




}
/// @nodoc
class _$JobsFiltersAppliedCopyWithImpl<$Res>
    implements $JobsFiltersAppliedCopyWith<$Res> {
  _$JobsFiltersAppliedCopyWithImpl(this._self, this._then);

  final JobsFiltersApplied _self;
  final $Res Function(JobsFiltersApplied) _then;

/// Create a copy of JobsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? city = freezed,Object? jobType = freezed,Object? salaryMin = freezed,}) {
  return _then(JobsFiltersApplied(
city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,jobType: freezed == jobType ? _self.jobType : jobType // ignore: cast_nullable_to_non_nullable
as JobType?,salaryMin: freezed == salaryMin ? _self.salaryMin : salaryMin // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc


class JobsLoadMore implements JobsEvent {
  const JobsLoadMore();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobsLoadMore);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'JobsEvent.loadMore()';
}


}




/// @nodoc
mixin _$JobsState {

 JobsStatus get status; List<Job> get items; List<Category> get categories; JobSearchParams get params; int get total; bool get loadingMore; String? get error;
/// Create a copy of JobsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobsStateCopyWith<JobsState> get copyWith => _$JobsStateCopyWithImpl<JobsState>(this as JobsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as JobsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobsState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.categories, _this.categories)&&(identical(other.params, _this.params) || other.params == _this.params)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.loadingMore, _this.loadingMore) || other.loadingMore == _this.loadingMore)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as JobsState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.categories),_this.params,_this.total,_this.loadingMore,_this.error);
}

@override
String toString() {
  final _this = this as JobsState;
  return 'JobsState(status: ${_this.status}, items: ${_this.items}, categories: ${_this.categories}, params: ${_this.params}, total: ${_this.total}, loadingMore: ${_this.loadingMore}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $JobsStateCopyWith<$Res>  {
  factory $JobsStateCopyWith(JobsState value, $Res Function(JobsState) _then) = _$JobsStateCopyWithImpl;
@useResult
$Res call({
 JobsStatus status, List<Job> items, List<Category> categories, JobSearchParams params, int total, bool loadingMore, String? error
});


$JobSearchParamsCopyWith<$Res> get params;

}
/// @nodoc
class _$JobsStateCopyWithImpl<$Res>
    implements $JobsStateCopyWith<$Res> {
  _$JobsStateCopyWithImpl(this._self, this._then);

  final JobsState _self;
  final $Res Function(JobsState) _then;

/// Create a copy of JobsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? items = null,Object? categories = null,Object? params = null,Object? total = null,Object? loadingMore = null,Object? error = freezed,}) {
  return _then(JobsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as JobsStatus,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Job>,categories: null == categories ? _self.categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as JobSearchParams,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of JobsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobSearchParamsCopyWith<$Res> get params {
  
  return $JobSearchParamsCopyWith<$Res>(_self.params, (value) {
    return _then(_self.copyWith(params: value));
  });
}
}


/// Adds pattern-matching-related methods to [JobsState].
extension JobsStatePatterns on JobsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JobsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JobsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JobsState value)  $default,){
final _that = this;
switch (_that) {
case _JobsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JobsState value)?  $default,){
final _that = this;
switch (_that) {
case _JobsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( JobsStatus status,  List<Job> items,  List<Category> categories,  JobSearchParams params,  int total,  bool loadingMore,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JobsState() when $default != null:
return $default(_that.status,_that.items,_that.categories,_that.params,_that.total,_that.loadingMore,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( JobsStatus status,  List<Job> items,  List<Category> categories,  JobSearchParams params,  int total,  bool loadingMore,  String? error)  $default,) {final _that = this;
switch (_that) {
case _JobsState():
return $default(_that.status,_that.items,_that.categories,_that.params,_that.total,_that.loadingMore,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( JobsStatus status,  List<Job> items,  List<Category> categories,  JobSearchParams params,  int total,  bool loadingMore,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _JobsState() when $default != null:
return $default(_that.status,_that.items,_that.categories,_that.params,_that.total,_that.loadingMore,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _JobsState extends JobsState {
  const _JobsState({this.status = JobsStatus.initial,  List<Job> items = const <Job>[],  List<Category> categories = const <Category>[], this.params = const JobSearchParams(), this.total = 0, this.loadingMore = false, this.error}): _items = items,_categories = categories,super._();
  

@override@JsonKey() final  JobsStatus status;
 final  List<Job> _items;
@override@JsonKey() List<Job> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<Category> _categories;
@override@JsonKey() List<Category> get categories {
  if (_categories is EqualUnmodifiableListView) return _categories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_categories);
}

@override@JsonKey() final  JobSearchParams params;
@override@JsonKey() final  int total;
@override@JsonKey() final  bool loadingMore;
@override final  String? error;

/// Create a copy of JobsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobsStateCopyWith<_JobsState> get copyWith => __$JobsStateCopyWithImpl<_JobsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobsState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.categories, _categories)&&(identical(other.params, params) || other.params == params)&&(identical(other.total, total) || other.total == total)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_categories),params,total,loadingMore,error);
}

@override
String toString() {
    return 'JobsState(status: $status, items: $items, categories: $categories, params: $params, total: $total, loadingMore: $loadingMore, error: $error)';
}


}

/// @nodoc
abstract mixin class _$JobsStateCopyWith<$Res> implements $JobsStateCopyWith<$Res> {
  factory _$JobsStateCopyWith(_JobsState value, $Res Function(_JobsState) _then) = __$JobsStateCopyWithImpl;
@override @useResult
$Res call({
 JobsStatus status, List<Job> items, List<Category> categories, JobSearchParams params, int total, bool loadingMore, String? error
});


@override $JobSearchParamsCopyWith<$Res> get params;

}
/// @nodoc
class __$JobsStateCopyWithImpl<$Res>
    implements _$JobsStateCopyWith<$Res> {
  __$JobsStateCopyWithImpl(this._self, this._then);

  final _JobsState _self;
  final $Res Function(_JobsState) _then;

/// Create a copy of JobsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? items = null,Object? categories = null,Object? params = null,Object? total = null,Object? loadingMore = null,Object? error = freezed,}) {
  return _then(_JobsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as JobsStatus,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Job>,categories: null == categories ? _self._categories : categories // ignore: cast_nullable_to_non_nullable
as List<Category>,params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as JobSearchParams,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of JobsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobSearchParamsCopyWith<$Res> get params {
  
  return $JobSearchParamsCopyWith<$Res>(_self.params, (value) {
    return _then(_self.copyWith(params: value));
  });
}
}

// dart format on
