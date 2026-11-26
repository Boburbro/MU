import 'package:freezed_annotation/freezed_annotation.dart';

import 'job_enums.dart';

part 'job.freezed.dart';

@freezed
abstract class Job with _$Job {
  const factory Job({
    required int id,
    required int companyId,
    required String companyName,
    int? categoryId,
    @Default('') String categoryName,
    required String title,
    required String description,
    @Default('') String requirements,
    @Default('') String city,
    @Default(JobType.fullTime) JobType jobType,
    int? salaryMin,
    int? salaryMax,
    @Default(JobStatus.open) JobStatus status,
    DateTime? createdAt,
  }) = _Job;
}
