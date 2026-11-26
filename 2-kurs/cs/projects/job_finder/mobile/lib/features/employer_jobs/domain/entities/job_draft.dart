import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../jobs/domain/entities/job_enums.dart';

part 'job_draft.freezed.dart';

/// Ish beruvchi yaratayotgan/tahrirlayotgan vakansiya ma'lumoti.
@freezed
abstract class JobDraft with _$JobDraft {
  const JobDraft._();

  const factory JobDraft({
    required String title,
    required String description,
    @Default('') String requirements,
    int? categoryId,
    @Default('') String city,
    @Default(JobType.fullTime) JobType jobType,
    int? salaryMin,
    int? salaryMax,
  }) = _JobDraft;

  /// Maosh oralig'i to'g'rimi (min <= max).
  bool get hasValidSalary => salaryMin == null || salaryMax == null || salaryMin! <= salaryMax!;
}
