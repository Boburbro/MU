part of 'jobs_bloc.dart';

@freezed
sealed class JobsEvent with _$JobsEvent {
  const factory JobsEvent.started() = JobsStarted;
  const factory JobsEvent.refreshed() = JobsRefreshed;
  const factory JobsEvent.queryChanged(String query) = JobsQueryChanged;
  const factory JobsEvent.categorySelected(int? categoryId) = JobsCategorySelected;
  const factory JobsEvent.filtersApplied({String? city, JobType? jobType, int? salaryMin}) =
      JobsFiltersApplied;
  const factory JobsEvent.loadMore() = JobsLoadMore;
}
