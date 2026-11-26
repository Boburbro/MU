// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'candidate_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CandidateProfile {

 int get userId; String get fullName; String get city; String get about; List<String> get skills; String? get cvPath;
/// Create a copy of CandidateProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CandidateProfileCopyWith<CandidateProfile> get copyWith => _$CandidateProfileCopyWithImpl<CandidateProfile>(this as CandidateProfile, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CandidateProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CandidateProfile&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.about, _this.about) || other.about == _this.about)&&const DeepCollectionEquality().equals(other.skills, _this.skills)&&(identical(other.cvPath, _this.cvPath) || other.cvPath == _this.cvPath));
}


@override
int get hashCode {
  final _this = this as CandidateProfile;
  return Object.hash(runtimeType,_this.userId,_this.fullName,_this.city,_this.about,const DeepCollectionEquality().hash(_this.skills),_this.cvPath);
}

@override
String toString() {
  final _this = this as CandidateProfile;
  return 'CandidateProfile(userId: ${_this.userId}, fullName: ${_this.fullName}, city: ${_this.city}, about: ${_this.about}, skills: ${_this.skills}, cvPath: ${_this.cvPath})';
}


}

/// @nodoc
abstract mixin class $CandidateProfileCopyWith<$Res>  {
  factory $CandidateProfileCopyWith(CandidateProfile value, $Res Function(CandidateProfile) _then) = _$CandidateProfileCopyWithImpl;
@useResult
$Res call({
 int userId, String fullName, String city, String about, List<String> skills, String? cvPath
});




}
/// @nodoc
class _$CandidateProfileCopyWithImpl<$Res>
    implements $CandidateProfileCopyWith<$Res> {
  _$CandidateProfileCopyWithImpl(this._self, this._then);

  final CandidateProfile _self;
  final $Res Function(CandidateProfile) _then;

/// Create a copy of CandidateProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? fullName = null,Object? city = null,Object? about = null,Object? skills = null,Object? cvPath = freezed,}) {
  return _then(CandidateProfile(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,about: null == about ? _self.about : about // ignore: cast_nullable_to_non_nullable
as String,skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as List<String>,cvPath: freezed == cvPath ? _self.cvPath : cvPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CandidateProfile].
extension CandidateProfilePatterns on CandidateProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CandidateProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CandidateProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CandidateProfile value)  $default,){
final _that = this;
switch (_that) {
case _CandidateProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CandidateProfile value)?  $default,){
final _that = this;
switch (_that) {
case _CandidateProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int userId,  String fullName,  String city,  String about,  List<String> skills,  String? cvPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CandidateProfile() when $default != null:
return $default(_that.userId,_that.fullName,_that.city,_that.about,_that.skills,_that.cvPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int userId,  String fullName,  String city,  String about,  List<String> skills,  String? cvPath)  $default,) {final _that = this;
switch (_that) {
case _CandidateProfile():
return $default(_that.userId,_that.fullName,_that.city,_that.about,_that.skills,_that.cvPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int userId,  String fullName,  String city,  String about,  List<String> skills,  String? cvPath)?  $default,) {final _that = this;
switch (_that) {
case _CandidateProfile() when $default != null:
return $default(_that.userId,_that.fullName,_that.city,_that.about,_that.skills,_that.cvPath);case _:
  return null;

}
}

}

/// @nodoc


class _CandidateProfile extends CandidateProfile {
  const _CandidateProfile({required this.userId, this.fullName = '', this.city = '', this.about = '',  List<String> skills = const <String>[], this.cvPath}): _skills = skills,super._();
  

@override final  int userId;
@override@JsonKey() final  String fullName;
@override@JsonKey() final  String city;
@override@JsonKey() final  String about;
 final  List<String> _skills;
@override@JsonKey() List<String> get skills {
  if (_skills is EqualUnmodifiableListView) return _skills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skills);
}

@override final  String? cvPath;

/// Create a copy of CandidateProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CandidateProfileCopyWith<_CandidateProfile> get copyWith => __$CandidateProfileCopyWithImpl<_CandidateProfile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CandidateProfile&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.city, city) || other.city == city)&&(identical(other.about, about) || other.about == about)&&const DeepCollectionEquality().equals(other.skills, _skills)&&(identical(other.cvPath, cvPath) || other.cvPath == cvPath));
}


@override
int get hashCode {
    return Object.hash(runtimeType,userId,fullName,city,about,const DeepCollectionEquality().hash(_skills),cvPath);
}

@override
String toString() {
    return 'CandidateProfile(userId: $userId, fullName: $fullName, city: $city, about: $about, skills: $skills, cvPath: $cvPath)';
}


}

/// @nodoc
abstract mixin class _$CandidateProfileCopyWith<$Res> implements $CandidateProfileCopyWith<$Res> {
  factory _$CandidateProfileCopyWith(_CandidateProfile value, $Res Function(_CandidateProfile) _then) = __$CandidateProfileCopyWithImpl;
@override @useResult
$Res call({
 int userId, String fullName, String city, String about, List<String> skills, String? cvPath
});




}
/// @nodoc
class __$CandidateProfileCopyWithImpl<$Res>
    implements _$CandidateProfileCopyWith<$Res> {
  __$CandidateProfileCopyWithImpl(this._self, this._then);

  final _CandidateProfile _self;
  final $Res Function(_CandidateProfile) _then;

/// Create a copy of CandidateProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? fullName = null,Object? city = null,Object? about = null,Object? skills = null,Object? cvPath = freezed,}) {
  return _then(_CandidateProfile(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,about: null == about ? _self.about : about // ignore: cast_nullable_to_non_nullable
as String,skills: null == skills ? _self._skills : skills // ignore: cast_nullable_to_non_nullable
as List<String>,cvPath: freezed == cvPath ? _self.cvPath : cvPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
