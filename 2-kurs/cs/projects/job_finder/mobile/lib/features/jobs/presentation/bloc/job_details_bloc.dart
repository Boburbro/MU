import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../../applications/domain/usecases/applications_usecases.dart';
import '../../domain/entities/job.dart';
import '../../domain/usecases/jobs_usecases.dart';

part 'job_details_bloc.freezed.dart';

enum JobDetailsStatus { loading, ready, failure }

@freezed
sealed class JobDetailsEvent with _$JobDetailsEvent {
  const factory JobDetailsEvent.started() = JobDetailsStarted;
  const factory JobDetailsEvent.applyRequested({@Default('') String coverLetter}) = JobDetailsApplyRequested;
}

@freezed
abstract class JobDetailsState with _$JobDetailsState {
  const factory JobDetailsState({
    @Default(JobDetailsStatus.loading) JobDetailsStatus status,
    Job? job,
    @Default(false) bool applying,
    @Default(false) bool applied,
    String? error,
    String? message,
  }) = _JobDetailsState;
}

class JobDetailsBloc extends Bloc<JobDetailsEvent, JobDetailsState> {
  JobDetailsBloc({
    required this.jobId,
    required GetJobUseCase getJob,
    required ApplyToJobUseCase applyToJob,
  }) : _getJob = getJob,
       _apply = applyToJob,
       super(const JobDetailsState()) {
    on<JobDetailsStarted>(_onStarted);
    on<JobDetailsApplyRequested>(_onApply);
  }

  final int jobId;
  final GetJobUseCase _getJob;
  final ApplyToJobUseCase _apply;

  Future<void> _onStarted(JobDetailsStarted event, Emitter<JobDetailsState> emit) async {
    emit(state.copyWith(status: JobDetailsStatus.loading, error: null));
    try {
      emit(state.copyWith(status: JobDetailsStatus.ready, job: await _getJob(jobId)));
    } on Failure catch (e) {
      emit(state.copyWith(status: JobDetailsStatus.failure, error: e.message));
    }
  }

  Future<void> _onApply(JobDetailsApplyRequested event, Emitter<JobDetailsState> emit) async {
    emit(state.copyWith(applying: true, error: null, message: null));
    try {
      await _apply(jobId, coverLetter: event.coverLetter);
      emit(state.copyWith(applying: false, applied: true, message: 'Ariza yuborildi'));
    } on Failure catch (e) {
      // 409 = allaqachon yuborilgan: foydalanuvchiga holatni to'g'ri ko'rsatamiz.
      emit(state.copyWith(applying: false, applied: e.code == 'conflict' || state.applied, error: e.message));
    }
  }
}
