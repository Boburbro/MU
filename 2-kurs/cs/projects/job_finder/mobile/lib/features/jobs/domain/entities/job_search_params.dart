import 'package:freezed_annotation/freezed_annotation.dart';

import 'job_enums.dart';

part 'job_search_params.freezed.dart';

@freezed
abstract class JobSearchParams with _$JobSearchParams {
  const JobSearchParams._();

  const factory JobSearchParams({
    @Default('') String query,
    int? categoryId,
    @Default('') String city,
    JobType? jobType,
    int? salaryMin,
    @Default(0) int offset,
    @Default(20) int limit,
  }) = _JobSearchParams;

  /// Qidiruv/filtr o'rnatilganmi (bo'sh holat matni uchun).
  bool get hasFilters =>
      query.isNotEmpty || categoryId != null || city.isNotEmpty || jobType != null || salaryMin != null;
}
