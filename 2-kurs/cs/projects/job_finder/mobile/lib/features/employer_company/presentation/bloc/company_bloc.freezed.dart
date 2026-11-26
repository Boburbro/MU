// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'company_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CompanyEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CompanyEvent()';
}


}

/// @nodoc
class $CompanyEventCopyWith<$Res>  {
$CompanyEventCopyWith(CompanyEvent _, $Res Function(CompanyEvent) __);
}


/// Adds pattern-matching-related methods to [CompanyEvent].
extension CompanyEventPatterns on CompanyEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CompanyStarted value)?  started,TResult Function( CompanySaved value)?  saved,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CompanyStarted() when started != null:
return started(_that);case CompanySaved() when saved != null:
return saved(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CompanyStarted value)  started,required TResult Function( CompanySaved value)  saved,}){
final _that = this;
switch (_that) {
case CompanyStarted():
return started(_that);case CompanySaved():
return saved(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CompanyStarted value)?  started,TResult? Function( CompanySaved value)?  saved,}){
final _that = this;
switch (_that) {
case CompanyStarted() when started != null:
return started(_that);case CompanySaved() when saved != null:
return saved(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String name,  String description,  String city,  String website)?  saved,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CompanyStarted() when started != null:
return started();case CompanySaved() when saved != null:
return saved(_that.name,_that.description,_that.city,_that.website);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String name,  String description,  String city,  String website)  saved,}) {final _that = this;
switch (_that) {
case CompanyStarted():
return started();case CompanySaved():
return saved(_that.name,_that.description,_that.city,_that.website);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String name,  String description,  String city,  String website)?  saved,}) {final _that = this;
switch (_that) {
case CompanyStarted() when started != null:
return started();case CompanySaved() when saved != null:
return saved(_that.name,_that.description,_that.city,_that.website);case _:
  return null;

}
}

}

/// @nodoc


class CompanyStarted implements CompanyEvent {
  const CompanyStarted();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CompanyEvent.started()';
}


}




/// @nodoc


class CompanySaved implements CompanyEvent {
  const CompanySaved({required this.name, this.description = '', this.city = '', this.website = ''});
  

 final  String name;
@JsonKey() final  String description;
@JsonKey() final  String city;
@JsonKey() final  String website;

/// Create a copy of CompanyEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompanySavedCopyWith<CompanySaved> get copyWith => _$CompanySavedCopyWithImpl<CompanySaved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanySaved&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.city, city) || other.city == city)&&(identical(other.website, website) || other.website == website));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,description,city,website);
}

@override
String toString() {
    return 'CompanyEvent.saved(name: $name, description: $description, city: $city, website: $website)';
}


}

/// @nodoc
abstract mixin class $CompanySavedCopyWith<$Res> implements $CompanyEventCopyWith<$Res> {
  factory $CompanySavedCopyWith(CompanySaved value, $Res Function(CompanySaved) _then) = _$CompanySavedCopyWithImpl;
@useResult
$Res call({
 String name, String description, String city, String website
});




}
/// @nodoc
class _$CompanySavedCopyWithImpl<$Res>
    implements $CompanySavedCopyWith<$Res> {
  _$CompanySavedCopyWithImpl(this._self, this._then);

  final CompanySaved _self;
  final $Res Function(CompanySaved) _then;

/// Create a copy of CompanyEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? city = null,Object? website = null,}) {
  return _then(CompanySaved(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,website: null == website ? _self.website : website // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CompanyState {

 CompanyStatus get status; Company? get company; String? get error; String? get message;
/// Create a copy of CompanyState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompanyStateCopyWith<CompanyState> get copyWith => _$CompanyStateCopyWithImpl<CompanyState>(this as CompanyState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CompanyState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompanyState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.company, _this.company) || other.company == _this.company)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.message, _this.message) || other.message == _this.message));
}


@override
int get hashCode {
  final _this = this as CompanyState;
  return Object.hash(runtimeType,_this.status,_this.company,_this.error,_this.message);
}

@override
String toString() {
  final _this = this as CompanyState;
  return 'CompanyState(status: ${_this.status}, company: ${_this.company}, error: ${_this.error}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $CompanyStateCopyWith<$Res>  {
  factory $CompanyStateCopyWith(CompanyState value, $Res Function(CompanyState) _then) = _$CompanyStateCopyWithImpl;
@useResult
$Res call({
 CompanyStatus status, Company? company, String? error, String? message
});


$CompanyCopyWith<$Res>? get company;

}
/// @nodoc
class _$CompanyStateCopyWithImpl<$Res>
    implements $CompanyStateCopyWith<$Res> {
  _$CompanyStateCopyWithImpl(this._self, this._then);

  final CompanyState _self;
  final $Res Function(CompanyState) _then;

/// Create a copy of CompanyState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? company = freezed,Object? error = freezed,Object? message = freezed,}) {
  return _then(CompanyState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CompanyStatus,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as Company?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of CompanyState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CompanyCopyWith<$Res>? get company {
    if (_self.company == null) {
    return null;
  }

  return $CompanyCopyWith<$Res>(_self.company!, (value) {
    return _then(_self.copyWith(company: value));
  });
}
}


/// Adds pattern-matching-related methods to [CompanyState].
extension CompanyStatePatterns on CompanyState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompanyState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompanyState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompanyState value)  $default,){
final _that = this;
switch (_that) {
case _CompanyState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompanyState value)?  $default,){
final _that = this;
switch (_that) {
case _CompanyState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CompanyStatus status,  Company? company,  String? error,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompanyState() when $default != null:
return $default(_that.status,_that.company,_that.error,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CompanyStatus status,  Company? company,  String? error,  String? message)  $default,) {final _that = this;
switch (_that) {
case _CompanyState():
return $default(_that.status,_that.company,_that.error,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CompanyStatus status,  Company? company,  String? error,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _CompanyState() when $default != null:
return $default(_that.status,_that.company,_that.error,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _CompanyState extends CompanyState {
  const _CompanyState({this.status = CompanyStatus.initial, this.company, this.error, this.message}): super._();
  

@override@JsonKey() final  CompanyStatus status;
@override final  Company? company;
@override final  String? error;
@override final  String? message;

/// Create a copy of CompanyState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompanyStateCopyWith<_CompanyState> get copyWith => __$CompanyStateCopyWithImpl<_CompanyState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompanyState&&(identical(other.status, status) || other.status == status)&&(identical(other.company, company) || other.company == company)&&(identical(other.error, error) || other.error == error)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,company,error,message);
}

@override
String toString() {
    return 'CompanyState(status: $status, company: $company, error: $error, message: $message)';
}


}

/// @nodoc
abstract mixin class _$CompanyStateCopyWith<$Res> implements $CompanyStateCopyWith<$Res> {
  factory _$CompanyStateCopyWith(_CompanyState value, $Res Function(_CompanyState) _then) = __$CompanyStateCopyWithImpl;
@override @useResult
$Res call({
 CompanyStatus status, Company? company, String? error, String? message
});


@override $CompanyCopyWith<$Res>? get company;

}
/// @nodoc
class __$CompanyStateCopyWithImpl<$Res>
    implements _$CompanyStateCopyWith<$Res> {
  __$CompanyStateCopyWithImpl(this._self, this._then);

  final _CompanyState _self;
  final $Res Function(_CompanyState) _then;

/// Create a copy of CompanyState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? company = freezed,Object? error = freezed,Object? message = freezed,}) {
  return _then(_CompanyState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CompanyStatus,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as Company?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of CompanyState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CompanyCopyWith<$Res>? get company {
    if (_self.company == null) {
    return null;
  }

  return $CompanyCopyWith<$Res>(_self.company!, (value) {
    return _then(_self.copyWith(company: value));
  });
}
}

// dart format on
