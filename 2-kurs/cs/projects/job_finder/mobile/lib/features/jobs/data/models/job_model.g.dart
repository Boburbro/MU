// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JobModel _$JobModelFromJson(Map<String, dynamic> json) => _JobModel(
  id: (json['id'] as num).toInt(),
  companyId: (json['company_id'] as num).toInt(),
  companyName: json['company_name'] as String? ?? '',
  categoryId: (json['category_id'] as num?)?.toInt(),
  categoryName: json['category_name'] as String? ?? '',
  title: json['title'] as String,
  description: json['description'] as String,
  requirements: json['requirements'] as String? ?? '',
  city: json['city'] as String? ?? '',
  jobType: json['job_type'] as String? ?? 'full_time',
  salaryMin: (json['salary_min'] as num?)?.toInt(),
  salaryMax: (json['salary_max'] as num?)?.toInt(),
  status: json['status'] as String? ?? 'open',
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$JobModelToJson(_JobModel instance) => <String, dynamic>{
  'id': instance.id,
  'company_id': instance.companyId,
  'company_name': instance.companyName,
  'category_id': instance.categoryId,
  'category_name': instance.categoryName,
  'title': instance.title,
  'description': instance.description,
  'requirements': instance.requirements,
  'city': instance.city,
  'job_type': instance.jobType,
  'salary_min': instance.salaryMin,
  'salary_max': instance.salaryMax,
  'status': instance.status,
  'created_at': instance.createdAt?.toIso8601String(),
};
