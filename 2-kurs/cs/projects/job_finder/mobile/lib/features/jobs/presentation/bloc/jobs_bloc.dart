import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_transform/stream_transform.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/job.dart';
import '../../domain/entities/job_enums.dart';
import '../../domain/entities/job_search_params.dart';
import '../../domain/usecases/jobs_usecases.dart';

part 'jobs_bloc.freezed.dart';
part 'jobs_event.dart';
part 'jobs_state.dart';

const searchDebounce = Duration(milliseconds: 400);

class JobsBloc extends Bloc<JobsEvent, JobsState> {
  JobsBloc({required SearchJobsUseCase searchJobs, required GetCategoriesUseCase getCategories})
    : _search = searchJobs,
      _getCategories = getCategories,
      super(const JobsState()) {
    on<JobsStarted>(_onStarted, transformer: restartable());
    on<JobsRefreshed>((e, emit) => _load(emit, state.params), transformer: restartable());
    on<JobsQueryChanged>(_onQuery, transformer: _debounced());
    on<JobsCategorySelected>(
      (e, emit) => _load(emit, state.params.copyWith(categoryId: e.categoryId, offset: 0)),
      transformer: restartable(),
    );
    on<JobsFiltersApplied>(_onFilters, transformer: restartable());
    on<JobsLoadMore>(_onLoadMore, transformer: droppable());
  }

  final SearchJobsUseCase _search;
  final GetCategoriesUseCase _getCategories;

  EventTransformer<E> _debounced<E>() =>
      (events, mapper) => restartable<E>().call(events.debounce(searchDebounce), mapper);

  Future<void> _onStarted(JobsStarted event, Emitter<JobsState> emit) async {
    try {
      final categories = await _getCategories();
      emit(state.copyWith(categories: categories));
    } on Failure {
      // Kategoriyalar bo'lmasa ham vakansiyalar ko'rsatiladi.
    }
    await _load(emit, state.params);
  }

  Future<void> _onQuery(JobsQueryChanged event, Emitter<JobsState> emit) =>
      _load(emit, state.params.copyWith(query: event.query.trim(), offset: 0));

  Future<void> _onFilters(JobsFiltersApplied event, Emitter<JobsState> emit) => _load(
    emit,
    state.params.copyWith(
      city: event.city?.trim() ?? '',
      jobType: event.jobType,
      salaryMin: event.salaryMin,
      offset: 0,
    ),
  );

  Future<void> _load(Emitter<JobsState> emit, JobSearchParams params) async {
    emit(state.copyWith(status: JobsStatus.loading, params: params.copyWith(offset: 0), error: null));
    try {
      final page = await _search(params.copyWith(offset: 0));
      emit(state.copyWith(status: JobsStatus.success, items: page.items, total: page.total));
    } on Failure catch (e) {
      emit(state.copyWith(status: JobsStatus.failure, error: e.message));
    }
  }

  Future<void> _onLoadMore(JobsLoadMore event, Emitter<JobsState> emit) async {
    if (state.hasReachedMax || state.status != JobsStatus.success) return;
    emit(state.copyWith(loadingMore: true));
    try {
      final page = await _search(state.params.copyWith(offset: state.items.length));
      emit(
        state.copyWith(
          loadingMore: false,
          items: [...state.items, ...page.items],
          total: page.total,
        ),
      );
    } on Failure catch (e) {
      emit(state.copyWith(loadingMore: false, error: e.message));
    }
  }
}
