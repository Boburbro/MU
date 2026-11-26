import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/job.dart';
import '../../domain/entities/job_enums.dart';

part 'job_model.freezed.dart';
part 'job_model.g.dart';

@freezed
abstract class JobModel with _$JobModel {
  const JobModel._();

  const factory JobModel({
    required int id,
    required int companyId,
    @Default('') String companyName,
    int? categoryId,
    @Default('') String categoryName,
    required String title,
    required String description,
    @Default('') String requirements,
    @Default('') String city,
    @Default('full_time') String jobType,
    int? salaryMin,
    int? salaryMax,
    @Default('open') String status,
    DateTime? createdAt,
  }) = _JobModel;

  factory JobModel.fromJson(Map<String, dynamic> json) => _$JobModelFromJson(json);

  Job toEntity() => Job(
    id: id,
    companyId: companyId,
    companyName: companyName,
    categoryId: categoryId,
    categoryName: categoryName,
    title: title,
    description: description,
    requirements: requirements,
    city: city,
    jobType: JobType.parse(jobType),
    salaryMin: salaryMin,
    salaryMax: salaryMax,
    status: JobStatus.parse(status),
    createdAt: createdAt,
  );
}
