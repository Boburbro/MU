part of 'jobs_bloc.dart';

enum JobsStatus { initial, loading, success, failure }

@freezed
abstract class JobsState with _$JobsState {
  const JobsState._();

  const factory JobsState({
    @Default(JobsStatus.initial) JobsStatus status,
    @Default(<Job>[]) List<Job> items,
    @Default(<Category>[]) List<Category> categories,
    @Default(JobSearchParams()) JobSearchParams params,
    @Default(0) int total,
    @Default(false) bool loadingMore,
    String? error,
  }) = _JobsState;

  bool get hasReachedMax => items.length >= total;
}
