// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_page_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JobPageModel {

 List<JobModel> get items; int get total;
/// Create a copy of JobPageModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobPageModelCopyWith<JobPageModel> get copyWith => _$JobPageModelCopyWithImpl<JobPageModel>(this as JobPageModel, _$identity);

  /// Serializes this JobPageModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as JobPageModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobPageModel&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as JobPageModel;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.total);
}

@override
String toString() {
  final _this = this as JobPageModel;
  return 'JobPageModel(items: ${_this.items}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $JobPageModelCopyWith<$Res>  {
  factory $JobPageModelCopyWith(JobPageModel value, $Res Function(JobPageModel) _then) = _$JobPageModelCopyWithImpl;
@useResult
$Res call({
 List<JobModel> items, int total
});




}
/// @nodoc
class _$JobPageModelCopyWithImpl<$Res>
    implements $JobPageModelCopyWith<$Res> {
  _$JobPageModelCopyWithImpl(this._self, this._then);

  final JobPageModel _self;
  final $Res Function(JobPageModel) _then;

/// Create a copy of JobPageModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? total = null,}) {
  return _then(JobPageModel(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<JobModel>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [JobPageModel].
extension JobPageModelPatterns on JobPageModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JobPageModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JobPageModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JobPageModel value)  $default,){
final _that = this;
switch (_that) {
case _JobPageModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JobPageModel value)?  $default,){
final _that = this;
switch (_that) {
case _JobPageModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<JobModel> items,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JobPageModel() when $default != null:
return $default(_that.items,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<JobModel> items,  int total)  $default,) {final _that = this;
switch (_that) {
case _JobPageModel():
return $default(_that.items,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<JobModel> items,  int total)?  $default,) {final _that = this;
switch (_that) {
case _JobPageModel() when $default != null:
return $default(_that.items,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JobPageModel extends JobPageModel {
  const _JobPageModel({ List<JobModel> items = const <JobModel>[], this.total = 0}): _items = items,super._();
  factory _JobPageModel.fromJson(Map<String, dynamic> json) => _$JobPageModelFromJson(json);

 final  List<JobModel> _items;
@override@JsonKey() List<JobModel> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int total;

/// Create a copy of JobPageModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobPageModelCopyWith<_JobPageModel> get copyWith => __$JobPageModelCopyWithImpl<_JobPageModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JobPageModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobPageModel&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),total);
}

@override
String toString() {
    return 'JobPageModel(items: $items, total: $total)';
}


}

/// @nodoc
abstract mixin class _$JobPageModelCopyWith<$Res> implements $JobPageModelCopyWith<$Res> {
  factory _$JobPageModelCopyWith(_JobPageModel value, $Res Function(_JobPageModel) _then) = __$JobPageModelCopyWithImpl;
@override @useResult
$Res call({
 List<JobModel> items, int total
});




}
/// @nodoc
class __$JobPageModelCopyWithImpl<$Res>
    implements _$JobPageModelCopyWith<$Res> {
  __$JobPageModelCopyWithImpl(this._self, this._then);

  final _JobPageModel _self;
  final $Res Function(_JobPageModel) _then;

/// Create a copy of JobPageModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? total = null,}) {
  return _then(_JobPageModel(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<JobModel>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
