import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/application.dart';
import '../../domain/usecases/applications_usecases.dart';

part 'applications_bloc.freezed.dart';

enum ApplicationsStatus { initial, loading, success, failure }

@freezed
sealed class ApplicationsEvent with _$ApplicationsEvent {
  const factory ApplicationsEvent.started() = ApplicationsStarted;
  const factory ApplicationsEvent.refreshed() = ApplicationsRefreshed;
}

@freezed
abstract class ApplicationsState with _$ApplicationsState {
  const ApplicationsState._();

  const factory ApplicationsState({
    @Default(ApplicationsStatus.initial) ApplicationsStatus status,
    @Default(<Application>[]) List<Application> items,
    String? error,
  }) = _ApplicationsState;

  bool hasApplied(int jobId) => items.any((a) => a.jobId == jobId);
}

class ApplicationsBloc extends Bloc<ApplicationsEvent, ApplicationsState> {
  ApplicationsBloc({required GetMyApplicationsUseCase getMine})
    : _getMine = getMine,
      super(const ApplicationsState()) {
    on<ApplicationsStarted>(_load, transformer: restartable());
    on<ApplicationsRefreshed>(_load, transformer: restartable());
  }

  final GetMyApplicationsUseCase _getMine;

  Future<void> _load(ApplicationsEvent event, Emitter<ApplicationsState> emit) async {
    emit(state.copyWith(status: ApplicationsStatus.loading, error: null));
    try {
      emit(state.copyWith(status: ApplicationsStatus.success, items: await _getMine()));
    } on Failure catch (e) {
      emit(state.copyWith(status: ApplicationsStatus.failure, error: e.message));
    }
  }
}
