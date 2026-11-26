import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../../jobs/domain/entities/job.dart';
import '../../../jobs/domain/entities/job_enums.dart';
import '../../domain/entities/job_draft.dart';
import '../../domain/usecases/employer_jobs_usecases.dart';

part 'employer_jobs_bloc.freezed.dart';

enum EmployerJobsStatus { initial, loading, success, failure }

/// Forma yuborilishi holati (sahifa `saved` bo'lganda yopiladi).
enum SaveStatus { idle, saving, saved, failed }

@freezed
sealed class EmployerJobsEvent with _$EmployerJobsEvent {
  const factory EmployerJobsEvent.started() = EmployerJobsStarted;
  const factory EmployerJobsEvent.created(JobDraft draft) = EmployerJobCreated;
  const factory EmployerJobsEvent.updated(int id, JobDraft draft) = EmployerJobUpdated;
  const factory EmployerJobsEvent.statusChanged(int id, JobStatus status) = EmployerJobStatusChanged;
}

@freezed
abstract class EmployerJobsState with _$EmployerJobsState {
  const factory EmployerJobsState({
    @Default(EmployerJobsStatus.initial) EmployerJobsStatus status,
    @Default(SaveStatus.idle) SaveStatus saveStatus,
    @Default(<Job>[]) List<Job> items,
    String? error,
  }) = _EmployerJobsState;
}

class EmployerJobsBloc extends Bloc<EmployerJobsEvent, EmployerJobsState> {
  EmployerJobsBloc({
    required GetMyJobsUseCase getMyJobs,
    required CreateJobUseCase createJob,
    required UpdateJobUseCase updateJob,
    required SetJobStatusUseCase setJobStatus,
  }) : _getMine = getMyJobs,
       _create = createJob,
       _update = updateJob,
       _setStatus = setJobStatus,
       super(const EmployerJobsState()) {
    on<EmployerJobsStarted>(_onStarted);
    on<EmployerJobCreated>(_onCreated);
    on<EmployerJobUpdated>(_onUpdated);
    on<EmployerJobStatusChanged>(_onStatus);
  }

  final GetMyJobsUseCase _getMine;
  final CreateJobUseCase _create;
  final UpdateJobUseCase _update;
  final SetJobStatusUseCase _setStatus;

  Future<void> _onStarted(EmployerJobsStarted event, Emitter<EmployerJobsState> emit) async {
    emit(state.copyWith(status: EmployerJobsStatus.loading, error: null));
    try {
      emit(state.copyWith(status: EmployerJobsStatus.success, items: await _getMine()));
    } on Failure catch (e) {
      emit(state.copyWith(status: EmployerJobsStatus.failure, error: e.message));
    }
  }

  Future<void> _onCreated(EmployerJobCreated event, Emitter<EmployerJobsState> emit) => _save(
    emit,
    () async => [await _create(event.draft), ...state.items],
  );

  Future<void> _onUpdated(EmployerJobUpdated event, Emitter<EmployerJobsState> emit) => _save(emit, () async {
    final updated = await _update(event.id, event.draft);
    return [for (final j in state.items) j.id == updated.id ? updated : j];
  });

  Future<void> _save(Emitter<EmployerJobsState> emit, Future<List<Job>> Function() run) async {
    emit(state.copyWith(saveStatus: SaveStatus.saving, error: null));
    try {
      emit(state.copyWith(saveStatus: SaveStatus.saved, items: await run()));
    } on Failure catch (e) {
      emit(state.copyWith(saveStatus: SaveStatus.failed, error: e.message));
    }
  }

  Future<void> _onStatus(EmployerJobStatusChanged event, Emitter<EmployerJobsState> emit) async {
    try {
      final updated = await _setStatus(event.id, event.status);
      emit(state.copyWith(items: [for (final j in state.items) j.id == updated.id ? updated : j], error: null));
    } on Failure catch (e) {
      emit(state.copyWith(error: e.message));
    }
  }
}
