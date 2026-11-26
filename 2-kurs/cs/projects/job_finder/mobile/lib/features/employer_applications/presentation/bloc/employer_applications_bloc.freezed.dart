// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'employer_applications_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EmployerApplicationsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployerApplicationsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EmployerApplicationsEvent()';
}


}

/// @nodoc
class $EmployerApplicationsEventCopyWith<$Res>  {
$EmployerApplicationsEventCopyWith(EmployerApplicationsEvent _, $Res Function(EmployerApplicationsEvent) __);
}


/// Adds pattern-matching-related methods to [EmployerApplicationsEvent].
extension EmployerApplicationsEventPatterns on EmployerApplicationsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EmployerApplicationsStarted value)?  started,TResult Function( EmployerApplicationStatusChanged value)?  statusChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EmployerApplicationsStarted() when started != null:
return started(_that);case EmployerApplicationStatusChanged() when statusChanged != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EmployerApplicationsStarted value)  started,required TResult Function( EmployerApplicationStatusChanged value)  statusChanged,}){
final _that = this;
switch (_that) {
case EmployerApplicationsStarted():
return started(_that);case EmployerApplicationStatusChanged():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EmployerApplicationsStarted value)?  started,TResult? Function( EmployerApplicationStatusChanged value)?  statusChanged,}){
final _that = this;
switch (_that) {
case EmployerApplicationsStarted() when started != null:
return started(_that);case EmployerApplicationStatusChanged() when statusChanged != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( int applicationId,  ApplicationStatus status)?  statusChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EmployerApplicationsStarted() when started != null:
return started();case EmployerApplicationStatusChanged() when statusChanged != null:
return statusChanged(_that.applicationId,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( int applicationId,  ApplicationStatus status)  statusChanged,}) {final _that = this;
switch (_that) {
case EmployerApplicationsStarted():
return started();case EmployerApplicationStatusChanged():
return statusChanged(_that.applicationId,_that.status);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( int applicationId,  ApplicationStatus status)?  statusChanged,}) {final _that = this;
switch (_that) {
case EmployerApplicationsStarted() when started != null:
return started();case EmployerApplicationStatusChanged() when statusChanged != null:
return statusChanged(_that.applicationId,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class EmployerApplicationsStarted implements EmployerApplicationsEvent {
  const EmployerApplicationsStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployerApplicationsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EmployerApplicationsEvent.started()';
}


}




/// @nodoc


class EmployerApplicationStatusChanged implements EmployerApplicationsEvent {
  const EmployerApplicationStatusChanged(this.applicationId, this.status);
  

 final  int applicationId;
 final  ApplicationStatus status;

/// Create a copy of EmployerApplicationsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployerApplicationStatusChangedCopyWith<EmployerApplicationStatusChanged> get copyWith => _$EmployerApplicationStatusChangedCopyWithImpl<EmployerApplicationStatusChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployerApplicationStatusChanged&&(identical(other.applicationId, applicationId) || other.applicationId == applicationId)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,applicationId,status);
}

@override
String toString() {
    return 'EmployerApplicationsEvent.statusChanged(applicationId: $applicationId, status: $status)';
}


}

/// @nodoc
abstract mixin class $EmployerApplicationStatusChangedCopyWith<$Res> implements $EmployerApplicationsEventCopyWith<$Res> {
  factory $EmployerApplicationStatusChangedCopyWith(EmployerApplicationStatusChanged value, $Res Function(EmployerApplicationStatusChanged) _then) = _$EmployerApplicationStatusChangedCopyWithImpl;
@useResult
$Res call({
 int applicationId, ApplicationStatus status
});




}
/// @nodoc
class _$EmployerApplicationStatusChangedCopyWithImpl<$Res>
    implements $EmployerApplicationStatusChangedCopyWith<$Res> {
  _$EmployerApplicationStatusChangedCopyWithImpl(this._self, this._then);

  final EmployerApplicationStatusChanged _self;
  final $Res Function(EmployerApplicationStatusChanged) _then;

/// Create a copy of EmployerApplicationsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? applicationId = null,Object? status = null,}) {
  return _then(EmployerApplicationStatusChanged(
null == applicationId ? _self.applicationId : applicationId // ignore: cast_nullable_to_non_nullable
as int,null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApplicationStatus,
  ));
}


}

/// @nodoc
mixin _$EmployerApplicationsState {

 EmployerApplicationsStatus get status; List<Application> get items; String? get error;
/// Create a copy of EmployerApplicationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployerApplicationsStateCopyWith<EmployerApplicationsState> get copyWith => _$EmployerApplicationsStateCopyWithImpl<EmployerApplicationsState>(this as EmployerApplicationsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EmployerApplicationsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmployerApplicationsState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as EmployerApplicationsState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.items),_this.error);
}

@override
String toString() {
  final _this = this as EmployerApplicationsState;
  return 'EmployerApplicationsState(status: ${_this.status}, items: ${_this.items}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $EmployerApplicationsStateCopyWith<$Res>  {
  factory $EmployerApplicationsStateCopyWith(EmployerApplicationsState value, $Res Function(EmployerApplicationsState) _then) = _$EmployerApplicationsStateCopyWithImpl;
@useResult
$Res call({
 EmployerApplicationsStatus status, List<Application> items, String? error
});




}
/// @nodoc
class _$EmployerApplicationsStateCopyWithImpl<$Res>
    implements $EmployerApplicationsStateCopyWith<$Res> {
  _$EmployerApplicationsStateCopyWithImpl(this._self, this._then);

  final EmployerApplicationsState _self;
  final $Res Function(EmployerApplicationsState) _then;

/// Create a copy of EmployerApplicationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? items = null,Object? error = freezed,}) {
  return _then(EmployerApplicationsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EmployerApplicationsStatus,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Application>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EmployerApplicationsState].
extension EmployerApplicationsStatePatterns on EmployerApplicationsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EmployerApplicationsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EmployerApplicationsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EmployerApplicationsState value)  $default,){
final _that = this;
switch (_that) {
case _EmployerApplicationsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EmployerApplicationsState value)?  $default,){
final _that = this;
switch (_that) {
case _EmployerApplicationsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EmployerApplicationsStatus status,  List<Application> items,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EmployerApplicationsState() when $default != null:
return $default(_that.status,_that.items,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EmployerApplicationsStatus status,  List<Application> items,  String? error)  $default,) {final _that = this;
switch (_that) {
case _EmployerApplicationsState():
return $default(_that.status,_that.items,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EmployerApplicationsStatus status,  List<Application> items,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _EmployerApplicationsState() when $default != null:
return $default(_that.status,_that.items,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _EmployerApplicationsState implements EmployerApplicationsState {
  const _EmployerApplicationsState({this.status = EmployerApplicationsStatus.initial,  List<Application> items = const <Application>[], this.error}): _items = items;
  

@override@JsonKey() final  EmployerApplicationsStatus status;
 final  List<Application> _items;
@override@JsonKey() List<Application> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String? error;

/// Create a copy of EmployerApplicationsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmployerApplicationsStateCopyWith<_EmployerApplicationsState> get copyWith => __$EmployerApplicationsStateCopyWithImpl<_EmployerApplicationsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmployerApplicationsState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_items),error);
}

@override
String toString() {
    return 'EmployerApplicationsState(status: $status, items: $items, error: $error)';
}


}

/// @nodoc
abstract mixin class _$EmployerApplicationsStateCopyWith<$Res> implements $EmployerApplicationsStateCopyWith<$Res> {
  factory _$EmployerApplicationsStateCopyWith(_EmployerApplicationsState value, $Res Function(_EmployerApplicationsState) _then) = __$EmployerApplicationsStateCopyWithImpl;
@override @useResult
$Res call({
 EmployerApplicationsStatus status, List<Application> items, String? error
});




}
/// @nodoc
class __$EmployerApplicationsStateCopyWithImpl<$Res>
    implements _$EmployerApplicationsStateCopyWith<$Res> {
  __$EmployerApplicationsStateCopyWithImpl(this._self, this._then);

  final _EmployerApplicationsState _self;
  final $Res Function(_EmployerApplicationsState) _then;

/// Create a copy of EmployerApplicationsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? items = null,Object? error = freezed,}) {
  return _then(_EmployerApplicationsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EmployerApplicationsStatus,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Application>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
