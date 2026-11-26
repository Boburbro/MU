// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employer_jobs_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EmployerJobsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployerJobsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EmployerJobsEvent()';
}


}

/// @nodoc
class $EmployerJobsEventCopyWith<$Res>  {
$EmployerJobsEventCopyWith(EmployerJobsEvent _, $Res Function(EmployerJobsEvent) __);
}


/// Adds pattern-matching-related methods to [EmployerJobsEvent].
extension EmployerJobsEventPatterns on EmployerJobsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EmployerJobsStarted value)?  started,TResult Function( EmployerJobCreated value)?  created,TResult Function( EmployerJobUpdated value)?  updated,TResult Function( EmployerJobStatusChanged value)?  statusChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EmployerJobsStarted() when started != null:
return started(_that);case EmployerJobCreated() when created != null:
return created(_that);case EmployerJobUpdated() when updated != null:
return updated(_that);case EmployerJobStatusChanged() when statusChanged != null:
return statusChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EmployerJobsStarted value)  started,required TResult Function( EmployerJobCreated value)  created,required TResult Function( EmployerJobUpdated value)  updated,required TResult Function( EmployerJobStatusChanged value)  statusChanged,}){
final _that = this;
switch (_that) {
case EmployerJobsStarted():
return started(_that);case EmployerJobCreated():
return created(_that);case EmployerJobUpdated():
return updated(_that);case EmployerJobStatusChanged():
return statusChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EmployerJobsStarted value)?  started,TResult? Function( EmployerJobCreated value)?  created,TResult? Function( EmployerJobUpdated value)?  updated,TResult? Function( EmployerJobStatusChanged value)?  statusChanged,}){
final _that = this;
switch (_that) {
case EmployerJobsStarted() when started != null:
return started(_that);case EmployerJobCreated() when created != null:
return created(_that);case EmployerJobUpdated() when updated != null:
return updated(_that);case EmployerJobStatusChanged() when statusChanged != null:
return statusChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( JobDraft draft)?  created,TResult Function( int id,  JobDraft draft)?  updated,TResult Function( int id,  JobStatus status)?  statusChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EmployerJobsStarted() when started != null:
return started();case EmployerJobCreated() when created != null:
return created(_that.draft);case EmployerJobUpdated() when updated != null:
return updated(_that.id,_that.draft);case EmployerJobStatusChanged() when statusChanged != null:
return statusChanged(_that.id,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( JobDraft draft)  created,required TResult Function( int id,  JobDraft draft)  updated,required TResult Function( int id,  JobStatus status)  statusChanged,}) {final _that = this;
switch (_that) {
case EmployerJobsStarted():
return started();case EmployerJobCreated():
return created(_that.draft);case EmployerJobUpdated():
return updated(_that.id,_that.draft);case EmployerJobStatusChanged():
return statusChanged(_that.id,_that.status);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( JobDraft draft)?  created,TResult? Function( int id,  JobDraft draft)?  updated,TResult? Function( int id,  JobStatus status)?  statusChanged,}) {final _that = this;
switch (_that) {
case EmployerJobsStarted() when started != null:
return started();case EmployerJobCreated() when created != null:
return created(_that.draft);case EmployerJobUpdated() when updated != null:
return updated(_that.id,_that.draft);case EmployerJobStatusChanged() when statusChanged != null:
return statusChanged(_that.id,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class EmployerJobsStarted implements EmployerJobsEvent {
  const EmployerJobsStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployerJobsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EmployerJobsEvent.started()';
}


}




/// @nodoc


class EmployerJobCreated implements EmployerJobsEvent {
  const EmployerJobCreated(this.draft);
  

 final  JobDraft draft;

/// Create a copy of EmployerJobsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployerJobCreatedCopyWith<EmployerJobCreated> get copyWith => _$EmployerJobCreatedCopyWithImpl<EmployerJobCreated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployerJobCreated&&(identical(other.draft, draft) || other.draft == draft));
}


@override
int get hashCode {
    return Object.hash(runtimeType,draft);
}

@override
String toString() {
    return 'EmployerJobsEvent.created(draft: $draft)';
}


}

/// @nodoc
abstract mixin class $EmployerJobCreatedCopyWith<$Res> implements $EmployerJobsEventCopyWith<$Res> {
  factory $EmployerJobCreatedCopyWith(EmployerJobCreated value, $Res Function(EmployerJobCreated) _then) = _$EmployerJobCreatedCopyWithImpl;
@useResult
$Res call({
 JobDraft draft
});


$JobDraftCopyWith<$Res> get draft;

}
/// @nodoc
class _$EmployerJobCreatedCopyWithImpl<$Res>
    implements $EmployerJobCreatedCopyWith<$Res> {
  _$EmployerJobCreatedCopyWithImpl(this._self, this._then);

  final EmployerJobCreated _self;
  final $Res Function(EmployerJobCreated) _then;

/// Create a copy of EmployerJobsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? draft = null,}) {
  return _then(EmployerJobCreated(
null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as JobDraft,
  ));
}

/// Create a copy of EmployerJobsEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobDraftCopyWith<$Res> get draft {
  
  return $JobDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

/// @nodoc


class EmployerJobUpdated implements EmployerJobsEvent {
  const EmployerJobUpdated(this.id, this.draft);
  

 final  int id;
 final  JobDraft draft;

/// Create a copy of EmployerJobsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployerJobUpdatedCopyWith<EmployerJobUpdated> get copyWith => _$EmployerJobUpdatedCopyWithImpl<EmployerJobUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployerJobUpdated&&(identical(other.id, id) || other.id == id)&&(identical(other.draft, draft) || other.draft == draft));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,draft);
}

@override
String toString() {
    return 'EmployerJobsEvent.updated(id: $id, draft: $draft)';
}


}

/// @nodoc
abstract mixin class $EmployerJobUpdatedCopyWith<$Res> implements $EmployerJobsEventCopyWith<$Res> {
  factory $EmployerJobUpdatedCopyWith(EmployerJobUpdated value, $Res Function(EmployerJobUpdated) _then) = _$EmployerJobUpdatedCopyWithImpl;
@useResult
$Res call({
 int id, JobDraft draft
});


$JobDraftCopyWith<$Res> get draft;

}
/// @nodoc
class _$EmployerJobUpdatedCopyWithImpl<$Res>
    implements $EmployerJobUpdatedCopyWith<$Res> {
  _$EmployerJobUpdatedCopyWithImpl(this._self, this._then);

  final EmployerJobUpdated _self;
  final $Res Function(EmployerJobUpdated) _then;

/// Create a copy of EmployerJobsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? draft = null,}) {
  return _then(EmployerJobUpdated(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,null == draft ? _self.draft : draft // ignore: cast_nullable_to_non_nullable
as JobDraft,
  ));
}

/// Create a copy of EmployerJobsEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobDraftCopyWith<$Res> get draft {
  
  return $JobDraftCopyWith<$Res>(_self.draft, (value) {
    return _then(_self.copyWith(draft: value));
  });
}
}

/// @nodoc


class EmployerJobStatusChanged implements EmployerJobsEvent {
  const EmployerJobStatusChanged(this.id, this.status);
  

 final  int id;
 final  JobStatus status;

/// Create a copy of EmployerJobsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployerJobStatusChangedCopyWith<EmployerJobStatusChanged> get copyWith => _$EmployerJobStatusChangedCopyWithImpl<EmployerJobStatusChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployerJobStatusChanged&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,status);
}

@override
String toString() {
    return 'EmployerJobsEvent.statusChanged(id: $id, status: $status)';
}


}

/// @nodoc
abstract mixin class $EmployerJobStatusChangedCopyWith<$Res> implements $EmployerJobsEventCopyWith<$Res> {
  factory $EmployerJobStatusChangedCopyWith(EmployerJobStatusChanged value, $Res Function(EmployerJobStatusChanged) _then) = _$EmployerJobStatusChangedCopyWithImpl;
@useResult
$Res call({
 int id, JobStatus status
});




}
/// @nodoc
class _$EmployerJobStatusChangedCopyWithImpl<$Res>
    implements $EmployerJobStatusChangedCopyWith<$Res> {
  _$EmployerJobStatusChangedCopyWithImpl(this._self, this._then);

  final EmployerJobStatusChanged _self;
  final $Res Function(EmployerJobStatusChanged) _then;

/// Create a copy of EmployerJobsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,}) {
  return _then(EmployerJobStatusChanged(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as JobStatus,
  ));
}


}

/// @nodoc
mixin _$EmployerJobsState {

 EmployerJobsStatus get status; SaveStatus get saveStatus; List<Job> get items; String? get error;
/// Create a copy of EmployerJobsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployerJobsStateCopyWith<EmployerJobsState> get copyWith => _$EmployerJobsStateCopyWithImpl<EmployerJobsState>(this as EmployerJobsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EmployerJobsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployerJobsState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.saveStatus, _this.saveStatus) || other.saveStatus == _this.saveStatus)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as EmployerJobsState;
  return Object.hash(runtimeType,_this.status,_this.saveStatus,const DeepCollectionEquality().hash(_this.items),_this.error);
}

@override
String toString() {
  final _this = this as EmployerJobsState;
  return 'EmployerJobsState(status: ${_this.status}, saveStatus: ${_this.saveStatus}, items: ${_this.items}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $EmployerJobsStateCopyWith<$Res>  {
  factory $EmployerJobsStateCopyWith(EmployerJobsState value, $Res Function(EmployerJobsState) _then) = _$EmployerJobsStateCopyWithImpl;
@useResult
$Res call({
 EmployerJobsStatus status, SaveStatus saveStatus, List<Job> items, String? error
});




}
/// @nodoc
class _$EmployerJobsStateCopyWithImpl<$Res>
    implements $EmployerJobsStateCopyWith<$Res> {
  _$EmployerJobsStateCopyWithImpl(this._self, this._then);

  final EmployerJobsState _self;
  final $Res Function(EmployerJobsState) _then;

/// Create a copy of EmployerJobsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? saveStatus = null,Object? items = null,Object? error = freezed,}) {
  return _then(EmployerJobsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EmployerJobsStatus,saveStatus: null == saveStatus ? _self.saveStatus : saveStatus // ignore: cast_nullable_to_non_nullable
as SaveStatus,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Job>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EmployerJobsState].
extension EmployerJobsStatePatterns on EmployerJobsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EmployerJobsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EmployerJobsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EmployerJobsState value)  $default,){
final _that = this;
switch (_that) {
case _EmployerJobsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EmployerJobsState value)?  $default,){
final _that = this;
switch (_that) {
case _EmployerJobsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EmployerJobsStatus status,  SaveStatus saveStatus,  List<Job> items,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EmployerJobsState() when $default != null:
return $default(_that.status,_that.saveStatus,_that.items,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EmployerJobsStatus status,  SaveStatus saveStatus,  List<Job> items,  String? error)  $default,) {final _that = this;
switch (_that) {
case _EmployerJobsState():
return $default(_that.status,_that.saveStatus,_that.items,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EmployerJobsStatus status,  SaveStatus saveStatus,  List<Job> items,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _EmployerJobsState() when $default != null:
return $default(_that.status,_that.saveStatus,_that.items,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _EmployerJobsState implements EmployerJobsState {
  const _EmployerJobsState({this.status = EmployerJobsStatus.initial, this.saveStatus = SaveStatus.idle,  List<Job> items = const <Job>[], this.error}): _items = items;
  

@override@JsonKey() final  EmployerJobsStatus status;
@override@JsonKey() final  SaveStatus saveStatus;
 final  List<Job> _items;
@override@JsonKey() List<Job> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String? error;

/// Create a copy of EmployerJobsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmployerJobsStateCopyWith<_EmployerJobsState> get copyWith => __$EmployerJobsStateCopyWithImpl<_EmployerJobsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmployerJobsState&&(identical(other.status, status) || other.status == status)&&(identical(other.saveStatus, saveStatus) || other.saveStatus == saveStatus)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,saveStatus,const DeepCollectionEquality().hash(_items),error);
}

@override
String toString() {
    return 'EmployerJobsState(status: $status, saveStatus: $saveStatus, items: $items, error: $error)';
}


}

/// @nodoc
abstract mixin class _$EmployerJobsStateCopyWith<$Res> implements $EmployerJobsStateCopyWith<$Res> {
  factory _$EmployerJobsStateCopyWith(_EmployerJobsState value, $Res Function(_EmployerJobsState) _then) = __$EmployerJobsStateCopyWithImpl;
@override @useResult
$Res call({
 EmployerJobsStatus status, SaveStatus saveStatus, List<Job> items, String? error
});




}
/// @nodoc
class __$EmployerJobsStateCopyWithImpl<$Res>
    implements _$EmployerJobsStateCopyWith<$Res> {
  __$EmployerJobsStateCopyWithImpl(this._self, this._then);

  final _EmployerJobsState _self;
  final $Res Function(_EmployerJobsState) _then;

/// Create a copy of EmployerJobsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? saveStatus = null,Object? items = null,Object? error = freezed,}) {
  return _then(_EmployerJobsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EmployerJobsStatus,saveStatus: null == saveStatus ? _self.saveStatus : saveStatus // ignore: cast_nullable_to_non_nullable
as SaveStatus,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Job>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
