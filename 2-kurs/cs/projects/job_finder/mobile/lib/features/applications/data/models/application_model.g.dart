// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'application_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ApplicationModel _$ApplicationModelFromJson(Map<String, dynamic> json) =>
    _ApplicationModel(
      id: (json['id'] as num).toInt(),
      jobId: (json['job_id'] as num).toInt(),
      jobTitle: json['job_title'] as String? ?? '',
      companyName: json['company_name'] as String? ?? '',
      candidateId: (json['candidate_id'] as num).toInt(),
      candidateUsername: json['candidate_username'] as String? ?? '',
      coverLetter: json['cover_letter'] as String? ?? '',
      status: json['status'] as String? ?? 'applied',
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$ApplicationModelToJson(_ApplicationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'job_id': instance.jobId,
      'job_title': instance.jobTitle,
      'company_name': instance.companyName,
      'candidate_id': instance.candidateId,
      'candidate_username': instance.candidateUsername,
      'cover_letter': instance.coverLetter,
      'status': instance.status,
      'created_at': instance.createdAt?.toIso8601String(),
    };
