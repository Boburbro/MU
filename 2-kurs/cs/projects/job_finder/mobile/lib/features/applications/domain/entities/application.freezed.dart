// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'application.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Application {

 int get id; int get jobId; String get jobTitle; String get companyName; int get candidateId; String get candidateUsername; String get coverLetter; ApplicationStatus get status; DateTime? get createdAt;
/// Create a copy of Application
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplicationCopyWith<Application> get copyWith => _$ApplicationCopyWithImpl<Application>(this as Application, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Application;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Application&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.jobId, _this.jobId) || other.jobId == _this.jobId)&&(identical(other.jobTitle, _this.jobTitle) || other.jobTitle == _this.jobTitle)&&(identical(other.companyName, _this.companyName) || other.companyName == _this.companyName)&&(identical(other.candidateId, _this.candidateId) || other.candidateId == _this.candidateId)&&(identical(other.candidateUsername, _this.candidateUsername) || other.candidateUsername == _this.candidateUsername)&&(identical(other.coverLetter, _this.coverLetter) || other.coverLetter == _this.coverLetter)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt));
}


@override
int get hashCode {
  final _this = this as Application;
  return Object.hash(runtimeType,_this.id,_this.jobId,_this.jobTitle,_this.companyName,_this.candidateId,_this.candidateUsername,_this.coverLetter,_this.status,_this.createdAt);
}

@override
String toString() {
  final _this = this as Application;
  return 'Application(id: ${_this.id}, jobId: ${_this.jobId}, jobTitle: ${_this.jobTitle}, companyName: ${_this.companyName}, candidateId: ${_this.candidateId}, candidateUsername: ${_this.candidateUsername}, coverLetter: ${_this.coverLetter}, status: ${_this.status}, createdAt: ${_this.createdAt})';
}


}

/// @nodoc
abstract mixin class $ApplicationCopyWith<$Res>  {
  factory $ApplicationCopyWith(Application value, $Res Function(Application) _then) = _$ApplicationCopyWithImpl;
@useResult
$Res call({
 int id, int jobId, String jobTitle, String companyName, int candidateId, String candidateUsername, String coverLetter, ApplicationStatus status, DateTime? createdAt
});




}
/// @nodoc
class _$ApplicationCopyWithImpl<$Res>
    implements $ApplicationCopyWith<$Res> {
  _$ApplicationCopyWithImpl(this._self, this._then);

  final Application _self;
  final $Res Function(Application) _then;

/// Create a copy of Application
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? jobId = null,Object? jobTitle = null,Object? companyName = null,Object? candidateId = null,Object? candidateUsername = null,Object? coverLetter = null,Object? status = null,Object? createdAt = freezed,}) {
  return _then(Application(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,jobId: null == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as int,jobTitle: null == jobTitle ? _self.jobTitle : jobTitle // ignore: cast_nullable_to_non_nullable
as String,companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,candidateId: null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as int,candidateUsername: null == candidateUsername ? _self.candidateUsername : candidateUsername // ignore: cast_nullable_to_non_nullable
as String,coverLetter: null == coverLetter ? _self.coverLetter : coverLetter // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApplicationStatus,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Application].
extension ApplicationPatterns on Application {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Application value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Application() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Application value)  $default,){
final _that = this;
switch (_that) {
case _Application():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Application value)?  $default,){
final _that = this;
switch (_that) {
case _Application() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int jobId,  String jobTitle,  String companyName,  int candidateId,  String candidateUsername,  String coverLetter,  ApplicationStatus status,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Application() when $default != null:
return $default(_that.id,_that.jobId,_that.jobTitle,_that.companyName,_that.candidateId,_that.candidateUsername,_that.coverLetter,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int jobId,  String jobTitle,  String companyName,  int candidateId,  String candidateUsername,  String coverLetter,  ApplicationStatus status,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Application():
return $default(_that.id,_that.jobId,_that.jobTitle,_that.companyName,_that.candidateId,_that.candidateUsername,_that.coverLetter,_that.status,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int jobId,  String jobTitle,  String companyName,  int candidateId,  String candidateUsername,  String coverLetter,  ApplicationStatus status,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Application() when $default != null:
return $default(_that.id,_that.jobId,_that.jobTitle,_that.companyName,_that.candidateId,_that.candidateUsername,_that.coverLetter,_that.status,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc


class _Application implements Application {
  const _Application({required this.id, required this.jobId, this.jobTitle = '', this.companyName = '', required this.candidateId, this.candidateUsername = '', this.coverLetter = '', this.status = ApplicationStatus.applied, this.createdAt});
  

@override final  int id;
@override final  int jobId;
@override@JsonKey() final  String jobTitle;
@override@JsonKey() final  String companyName;
@override final  int candidateId;
@override@JsonKey() final  String candidateUsername;
@override@JsonKey() final  String coverLetter;
@override@JsonKey() final  ApplicationStatus status;
@override final  DateTime? createdAt;

/// Create a copy of Application
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplicationCopyWith<_Application> get copyWith => __$ApplicationCopyWithImpl<_Application>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Application&&(identical(other.id, id) || other.id == id)&&(identical(other.jobId, jobId) || other.jobId == jobId)&&(identical(other.jobTitle, jobTitle) || other.jobTitle == jobTitle)&&(identical(other.companyName, companyName) || other.companyName == companyName)&&(identical(other.candidateId, candidateId) || other.candidateId == candidateId)&&(identical(other.candidateUsername, candidateUsername) || other.candidateUsername == candidateUsername)&&(identical(other.coverLetter, coverLetter) || other.coverLetter == coverLetter)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,jobId,jobTitle,companyName,candidateId,candidateUsername,coverLetter,status,createdAt);
}

@override
String toString() {
    return 'Application(id: $id, jobId: $jobId, jobTitle: $jobTitle, companyName: $companyName, candidateId: $candidateId, candidateUsername: $candidateUsername, coverLetter: $coverLetter, status: $status, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ApplicationCopyWith<$Res> implements $ApplicationCopyWith<$Res> {
  factory _$ApplicationCopyWith(_Application value, $Res Function(_Application) _then) = __$ApplicationCopyWithImpl;
@override @useResult
$Res call({
 int id, int jobId, String jobTitle, String companyName, int candidateId, String candidateUsername, String coverLetter, ApplicationStatus status, DateTime? createdAt
});




}
/// @nodoc
class __$ApplicationCopyWithImpl<$Res>
    implements _$ApplicationCopyWith<$Res> {
  __$ApplicationCopyWithImpl(this._self, this._then);

  final _Application _self;
  final $Res Function(_Application) _then;

/// Create a copy of Application
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? jobId = null,Object? jobTitle = null,Object? companyName = null,Object? candidateId = null,Object? candidateUsername = null,Object? coverLetter = null,Object? status = null,Object? createdAt = freezed,}) {
  return _then(_Application(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,jobId: null == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as int,jobTitle: null == jobTitle ? _self.jobTitle : jobTitle // ignore: cast_nullable_to_non_nullable
as String,companyName: null == companyName ? _self.companyName : companyName // ignore: cast_nullable_to_non_nullable
as String,candidateId: null == candidateId ? _self.candidateId : candidateId // ignore: cast_nullable_to_non_nullable
as int,candidateUsername: null == candidateUsername ? _self.candidateUsername : candidateUsername // ignore: cast_nullable_to_non_nullable
as String,coverLetter: null == coverLetter ? _self.coverLetter : coverLetter // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApplicationStatus,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
