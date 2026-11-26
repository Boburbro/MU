import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../../applications/domain/entities/application.dart';
import '../../../applications/domain/entities/application_status.dart';
import '../../../applications/domain/usecases/applications_usecases.dart';

part 'employer_applications_bloc.freezed.dart';

enum EmployerApplicationsStatus { initial, loading, success, failure }

@freezed
sealed class EmployerApplicationsEvent with _$EmployerApplicationsEvent {
  const factory EmployerApplicationsEvent.started() = EmployerApplicationsStarted;
  const factory EmployerApplicationsEvent.statusChanged(int applicationId, ApplicationStatus status) =
      EmployerApplicationStatusChanged;
}

@freezed
abstract class EmployerApplicationsState with _$EmployerApplicationsState {
  const factory EmployerApplicationsState({
    @Default(EmployerApplicationsStatus.initial) EmployerApplicationsStatus status,
    @Default(<Application>[]) List<Application> items,
    String? error,
  }) = _EmployerApplicationsState;
}

/// Bitta vakansiyaga kelgan arizalar. Har sahifa uchun o'z [jobId] si bilan yaratiladi.
class EmployerApplicationsBloc extends Bloc<EmployerApplicationsEvent, EmployerApplicationsState> {
  EmployerApplicationsBloc({
    required this.jobId,
    required GetJobApplicationsUseCase getApplications,
    required UpdateApplicationStatusUseCase updateStatus,
  }) : _get = getApplications,
       _update = updateStatus,
       super(const EmployerApplicationsState()) {
    on<EmployerApplicationsStarted>(_onStarted);
    on<EmployerApplicationStatusChanged>(_onStatus);
  }

  final int jobId;
  final GetJobApplicationsUseCase _get;
  final UpdateApplicationStatusUseCase _update;

  Future<void> _onStarted(
    EmployerApplicationsStarted event,
    Emitter<EmployerApplicationsState> emit,
  ) async {
    emit(state.copyWith(status: EmployerApplicationsStatus.loading, error: null));
    try {
      emit(state.copyWith(status: EmployerApplicationsStatus.success, items: await _get(jobId)));
    } on Failure catch (e) {
      emit(state.copyWith(status: EmployerApplicationsStatus.failure, error: e.message));
    }
  }

  Future<void> _onStatus(
    EmployerApplicationStatusChanged event,
    Emitter<EmployerApplicationsState> emit,
  ) async {
    try {
      final updated = await _update(event.applicationId, event.status);
      emit(
        state.copyWith(
          items: [for (final a in state.items) a.id == updated.id ? updated : a],
          error: null,
        ),
      );
    } on Failure catch (e) {
      emit(state.copyWith(error: e.message));
    }
  }
}
