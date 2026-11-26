// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfileModel _$ProfileModelFromJson(Map<String, dynamic> json) =>
    _ProfileModel(
      userId: (json['user_id'] as num).toInt(),
      fullName: json['full_name'] as String? ?? '',
      city: json['city'] as String? ?? '',
      about: json['about'] as String? ?? '',
      skills:
          (json['skills'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      cvPath: json['cv_path'] as String?,
    );

Map<String, dynamic> _$ProfileModelToJson(_ProfileModel instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'full_name': instance.fullName,
      'city': instance.city,
      'about': instance.about,
      'skills': instance.skills,
      'cv_path': instance.cvPath,
    };
