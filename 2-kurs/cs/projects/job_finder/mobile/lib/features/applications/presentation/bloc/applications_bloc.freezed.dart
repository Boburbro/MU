// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'applications_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ApplicationsEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ApplicationsEvent()';
}


}

/// @nodoc
class $ApplicationsEventCopyWith<$Res>  {
$ApplicationsEventCopyWith(ApplicationsEvent _, $Res Function(ApplicationsEvent) __);
}


/// Adds pattern-matching-related methods to [ApplicationsEvent].
extension ApplicationsEventPatterns on ApplicationsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ApplicationsStarted value)?  started,TResult Function( ApplicationsRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ApplicationsStarted() when started != null:
return started(_that);case ApplicationsRefreshed() when refreshed != null:
return refreshed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ApplicationsStarted value)  started,required TResult Function( ApplicationsRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case ApplicationsStarted():
return started(_that);case ApplicationsRefreshed():
return refreshed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ApplicationsStarted value)?  started,TResult? Function( ApplicationsRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case ApplicationsStarted() when started != null:
return started(_that);case ApplicationsRefreshed() when refreshed != null:
return refreshed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ApplicationsStarted() when started != null:
return started();case ApplicationsRefreshed() when refreshed != null:
return refreshed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshed,}) {final _that = this;
switch (_that) {
case ApplicationsStarted():
return started();case ApplicationsRefreshed():
return refreshed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshed,}) {final _that = this;
switch (_that) {
case ApplicationsStarted() when started != null:
return started();case ApplicationsRefreshed() when refreshed != null:
return refreshed();case _:
  return null;

}
}

}

/// @nodoc


class ApplicationsStarted implements ApplicationsEvent {
  const ApplicationsStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ApplicationsEvent.started()';
}


}




/// @nodoc


class ApplicationsRefreshed implements ApplicationsEvent {
  const ApplicationsRefreshed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationsRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ApplicationsEvent.refreshed()';
}


}




/// @nodoc
mixin _$ApplicationsState {

 ApplicationsStatus get status; List<Application> get items; String? get error;
/// Create a copy of ApplicationsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplicationsStateCopyWith<ApplicationsState> get copyWith => _$ApplicationsStateCopyWithImpl<ApplicationsState>(this as ApplicationsState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ApplicationsState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationsState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as ApplicationsState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.items),_this.error);
}

@override
String toString() {
  final _this = this as ApplicationsState;
  return 'ApplicationsState(status: ${_this.status}, items: ${_this.items}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $ApplicationsStateCopyWith<$Res>  {
  factory $ApplicationsStateCopyWith(ApplicationsState value, $Res Function(ApplicationsState) _then) = _$ApplicationsStateCopyWithImpl;
@useResult
$Res call({
 ApplicationsStatus status, List<Application> items, String? error
});




}
/// @nodoc
class _$ApplicationsStateCopyWithImpl<$Res>
    implements $ApplicationsStateCopyWith<$Res> {
  _$ApplicationsStateCopyWithImpl(this._self, this._then);

  final ApplicationsState _self;
  final $Res Function(ApplicationsState) _then;

/// Create a copy of ApplicationsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? items = null,Object? error = freezed,}) {
  return _then(ApplicationsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApplicationsStatus,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Application>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ApplicationsState].
extension ApplicationsStatePatterns on ApplicationsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApplicationsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApplicationsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplicationsState value)  $default,){
final _that = this;
switch (_that) {
case _ApplicationsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplicationsState value)?  $default,){
final _that = this;
switch (_that) {
case _ApplicationsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ApplicationsStatus status,  List<Application> items,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApplicationsState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ApplicationsStatus status,  List<Application> items,  String? error)  $default,) {final _that = this;
switch (_that) {
case _ApplicationsState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ApplicationsStatus status,  List<Application> items,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _ApplicationsState() when $default != null:
return $default(_that.status,_that.items,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _ApplicationsState extends ApplicationsState {
  const _ApplicationsState({this.status = ApplicationsStatus.initial,  List<Application> items = const <Application>[], this.error}): _items = items,super._();
  

@override@JsonKey() final  ApplicationsStatus status;
 final  List<Application> _items;
@override@JsonKey() List<Application> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String? error;

/// Create a copy of ApplicationsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplicationsStateCopyWith<_ApplicationsState> get copyWith => __$ApplicationsStateCopyWithImpl<_ApplicationsState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplicationsState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_items),error);
}

@override
String toString() {
    return 'ApplicationsState(status: $status, items: $items, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ApplicationsStateCopyWith<$Res> implements $ApplicationsStateCopyWith<$Res> {
  factory _$ApplicationsStateCopyWith(_ApplicationsState value, $Res Function(_ApplicationsState) _then) = __$ApplicationsStateCopyWithImpl;
@override @useResult
$Res call({
 ApplicationsStatus status, List<Application> items, String? error
});




}
/// @nodoc
class __$ApplicationsStateCopyWithImpl<$Res>
    implements _$ApplicationsStateCopyWith<$Res> {
  __$ApplicationsStateCopyWithImpl(this._self, this._then);

  final _ApplicationsState _self;
  final $Res Function(_ApplicationsState) _then;

/// Create a copy of ApplicationsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? items = null,Object? error = freezed,}) {
  return _then(_ApplicationsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApplicationsStatus,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Application>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
