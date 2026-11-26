// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_page_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JobPageModel _$JobPageModelFromJson(Map<String, dynamic> json) =>
    _JobPageModel(
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => JobModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <JobModel>[],
      total: (json['total'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$JobPageModelToJson(_JobPageModel instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'total': instance.total,
    };
