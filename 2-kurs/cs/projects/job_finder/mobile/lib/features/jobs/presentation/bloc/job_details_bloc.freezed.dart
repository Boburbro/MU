// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_details_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JobDetailsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobDetailsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'JobDetailsEvent()';
}


}

/// @nodoc
class $JobDetailsEventCopyWith<$Res>  {
$JobDetailsEventCopyWith(JobDetailsEvent _, $Res Function(JobDetailsEvent) __);
}


/// Adds pattern-matching-related methods to [JobDetailsEvent].
extension JobDetailsEventPatterns on JobDetailsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( JobDetailsStarted value)?  started,TResult Function( JobDetailsApplyRequested value)?  applyRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case JobDetailsStarted() when started != null:
return started(_that);case JobDetailsApplyRequested() when applyRequested != null:
return applyRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( JobDetailsStarted value)  started,required TResult Function( JobDetailsApplyRequested value)  applyRequested,}){
final _that = this;
switch (_that) {
case JobDetailsStarted():
return started(_that);case JobDetailsApplyRequested():
return applyRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( JobDetailsStarted value)?  started,TResult? Function( JobDetailsApplyRequested value)?  applyRequested,}){
final _that = this;
switch (_that) {
case JobDetailsStarted() when started != null:
return started(_that);case JobDetailsApplyRequested() when applyRequested != null:
return applyRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String coverLetter)?  applyRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case JobDetailsStarted() when started != null:
return started();case JobDetailsApplyRequested() when applyRequested != null:
return applyRequested(_that.coverLetter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String coverLetter)  applyRequested,}) {final _that = this;
switch (_that) {
case JobDetailsStarted():
return started();case JobDetailsApplyRequested():
return applyRequested(_that.coverLetter);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String coverLetter)?  applyRequested,}) {final _that = this;
switch (_that) {
case JobDetailsStarted() when started != null:
return started();case JobDetailsApplyRequested() when applyRequested != null:
return applyRequested(_that.coverLetter);case _:
  return null;

}
}

}

/// @nodoc


class JobDetailsStarted implements JobDetailsEvent {
  const JobDetailsStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobDetailsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'JobDetailsEvent.started()';
}


}




/// @nodoc


class JobDetailsApplyRequested implements JobDetailsEvent {
  const JobDetailsApplyRequested({this.coverLetter = ''});
  

@JsonKey() final  String coverLetter;

/// Create a copy of JobDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobDetailsApplyRequestedCopyWith<JobDetailsApplyRequested> get copyWith => _$JobDetailsApplyRequestedCopyWithImpl<JobDetailsApplyRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobDetailsApplyRequested&&(identical(other.coverLetter, coverLetter) || other.coverLetter == coverLetter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,coverLetter);
}

@override
String toString() {
    return 'JobDetailsEvent.applyRequested(coverLetter: $coverLetter)';
}


}

/// @nodoc
abstract mixin class $JobDetailsApplyRequestedCopyWith<$Res> implements $JobDetailsEventCopyWith<$Res> {
  factory $JobDetailsApplyRequestedCopyWith(JobDetailsApplyRequested value, $Res Function(JobDetailsApplyRequested) _then) = _$JobDetailsApplyRequestedCopyWithImpl;
@useResult
$Res call({
 String coverLetter
});




}
/// @nodoc
class _$JobDetailsApplyRequestedCopyWithImpl<$Res>
    implements $JobDetailsApplyRequestedCopyWith<$Res> {
  _$JobDetailsApplyRequestedCopyWithImpl(this._self, this._then);

  final JobDetailsApplyRequested _self;
  final $Res Function(JobDetailsApplyRequested) _then;

/// Create a copy of JobDetailsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? coverLetter = null,}) {
  return _then(JobDetailsApplyRequested(
coverLetter: null == coverLetter ? _self.coverLetter : coverLetter // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$JobDetailsState {

 JobDetailsStatus get status; Job? get job; bool get applying; bool get applied; String? get error; String? get message;
/// Create a copy of JobDetailsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobDetailsStateCopyWith<JobDetailsState> get copyWith => _$JobDetailsStateCopyWithImpl<JobDetailsState>(this as JobDetailsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as JobDetailsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobDetailsState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.job, _this.job) || other.job == _this.job)&&(identical(other.applying, _this.applying) || other.applying == _this.applying)&&(identical(other.applied, _this.applied) || other.applied == _this.applied)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.message, _this.message) || other.message == _this.message));
}


@override
int get hashCode {
  final _this = this as JobDetailsState;
  return Object.hash(runtimeType,_this.status,_this.job,_this.applying,_this.applied,_this.error,_this.message);
}

@override
String toString() {
  final _this = this as JobDetailsState;
  return 'JobDetailsState(status: ${_this.status}, job: ${_this.job}, applying: ${_this.applying}, applied: ${_this.applied}, error: ${_this.error}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $JobDetailsStateCopyWith<$Res>  {
  factory $JobDetailsStateCopyWith(JobDetailsState value, $Res Function(JobDetailsState) _then) = _$JobDetailsStateCopyWithImpl;
@useResult
$Res call({
 JobDetailsStatus status, Job? job, bool applying, bool applied, String? error, String? message
});


$JobCopyWith<$Res>? get job;

}
/// @nodoc
class _$JobDetailsStateCopyWithImpl<$Res>
    implements $JobDetailsStateCopyWith<$Res> {
  _$JobDetailsStateCopyWithImpl(this._self, this._then);

  final JobDetailsState _self;
  final $Res Function(JobDetailsState) _then;

/// Create a copy of JobDetailsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? job = freezed,Object? applying = null,Object? applied = null,Object? error = freezed,Object? message = freezed,}) {
  return _then(JobDetailsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as JobDetailsStatus,job: freezed == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as Job?,applying: null == applying ? _self.applying : applying // ignore: cast_nullable_to_non_nullable
as bool,applied: null == applied ? _self.applied : applied // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of JobDetailsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobCopyWith<$Res>? get job {
    if (_self.job == null) {
    return null;
  }

  return $JobCopyWith<$Res>(_self.job!, (value) {
    return _then(_self.copyWith(job: value));
  });
}
}


/// Adds pattern-matching-related methods to [JobDetailsState].
extension JobDetailsStatePatterns on JobDetailsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JobDetailsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JobDetailsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JobDetailsState value)  $default,){
final _that = this;
switch (_that) {
case _JobDetailsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JobDetailsState value)?  $default,){
final _that = this;
switch (_that) {
case _JobDetailsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( JobDetailsStatus status,  Job? job,  bool applying,  bool applied,  String? error,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JobDetailsState() when $default != null:
return $default(_that.status,_that.job,_that.applying,_that.applied,_that.error,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( JobDetailsStatus status,  Job? job,  bool applying,  bool applied,  String? error,  String? message)  $default,) {final _that = this;
switch (_that) {
case _JobDetailsState():
return $default(_that.status,_that.job,_that.applying,_that.applied,_that.error,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( JobDetailsStatus status,  Job? job,  bool applying,  bool applied,  String? error,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _JobDetailsState() when $default != null:
return $default(_that.status,_that.job,_that.applying,_that.applied,_that.error,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _JobDetailsState implements JobDetailsState {
  const _JobDetailsState({this.status = JobDetailsStatus.loading, this.job, this.applying = false, this.applied = false, this.error, this.message});
  

@override@JsonKey() final  JobDetailsStatus status;
@override final  Job? job;
@override@JsonKey() final  bool applying;
@override@JsonKey() final  bool applied;
@override final  String? error;
@override final  String? message;

/// Create a copy of JobDetailsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobDetailsStateCopyWith<_JobDetailsState> get copyWith => __$JobDetailsStateCopyWithImpl<_JobDetailsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobDetailsState&&(identical(other.status, status) || other.status == status)&&(identical(other.job, job) || other.job == job)&&(identical(other.applying, applying) || other.applying == applying)&&(identical(other.applied, applied) || other.applied == applied)&&(identical(other.error, error) || other.error == error)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,job,applying,applied,error,message);
}

@override
String toString() {
    return 'JobDetailsState(status: $status, job: $job, applying: $applying, applied: $applied, error: $error, message: $message)';
}


}

/// @nodoc
abstract mixin class _$JobDetailsStateCopyWith<$Res> implements $JobDetailsStateCopyWith<$Res> {
  factory _$JobDetailsStateCopyWith(_JobDetailsState value, $Res Function(_JobDetailsState) _then) = __$JobDetailsStateCopyWithImpl;
@override @useResult
$Res call({
 JobDetailsStatus status, Job? job, bool applying, bool applied, String? error, String? message
});


@override $JobCopyWith<$Res>? get job;

}
/// @nodoc
class __$JobDetailsStateCopyWithImpl<$Res>
    implements _$JobDetailsStateCopyWith<$Res> {
  __$JobDetailsStateCopyWithImpl(this._self, this._then);

  final _JobDetailsState _self;
  final $Res Function(_JobDetailsState) _then;

/// Create a copy of JobDetailsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? job = freezed,Object? applying = null,Object? applied = null,Object? error = freezed,Object? message = freezed,}) {
  return _then(_JobDetailsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as JobDetailsStatus,job: freezed == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as Job?,applying: null == applying ? _self.applying : applying // ignore: cast_nullable_to_non_nullable
as bool,applied: null == applied ? _self.applied : applied // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of JobDetailsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobCopyWith<$Res>? get job {
    if (_self.job == null) {
    return null;
  }

  return $JobCopyWith<$Res>(_self.job!, (value) {
    return _then(_self.copyWith(job: value));
  });
}
}

// dart format on
