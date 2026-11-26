import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/candidate_profile.dart';
import '../../domain/usecases/profile_usecases.dart';

part 'profile_bloc.freezed.dart';

enum ProfileStatus { initial, loading, ready, saving, failure }

@freezed
sealed class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.started() = ProfileStarted;
  const factory ProfileEvent.saved(CandidateProfile profile) = ProfileSaved;
  const factory ProfileEvent.cvSelected({required String path, required String filename}) = ProfileCvSelected;
}

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(ProfileStatus.initial) ProfileStatus status,
    CandidateProfile? profile,
    String? error,
    String? message,
  }) = _ProfileState;
}

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc({
    required GetProfileUseCase getProfile,
    required SaveProfileUseCase saveProfile,
    required UploadCvUseCase uploadCv,
  }) : _get = getProfile,
       _save = saveProfile,
       _upload = uploadCv,
       super(const ProfileState()) {
    on<ProfileStarted>(_onStarted);
    on<ProfileSaved>(_onSaved);
    on<ProfileCvSelected>(_onCv);
  }

  final GetProfileUseCase _get;
  final SaveProfileUseCase _save;
  final UploadCvUseCase _upload;

  Future<void> _onStarted(ProfileStarted event, Emitter<ProfileState> emit) async {
    emit(state.copyWith(status: ProfileStatus.loading, error: null, message: null));
    try {
      emit(state.copyWith(status: ProfileStatus.ready, profile: await _get()));
    } on Failure catch (e) {
      emit(state.copyWith(status: ProfileStatus.failure, error: e.message));
    }
  }

  Future<void> _onSaved(ProfileSaved event, Emitter<ProfileState> emit) => _mutate(
    emit,
    () => _save(event.profile),
    'Profil saqlandi',
  );

  Future<void> _onCv(ProfileCvSelected event, Emitter<ProfileState> emit) => _mutate(
    emit,
    () => _upload(path: event.path, filename: event.filename),
    'Rezyume yuklandi',
  );

  Future<void> _mutate(
    Emitter<ProfileState> emit,
    Future<CandidateProfile> Function() run,
    String successMessage,
  ) async {
    emit(state.copyWith(status: ProfileStatus.saving, error: null, message: null));
    try {
      emit(state.copyWith(status: ProfileStatus.ready, profile: await run(), message: successMessage));
    } on Failure catch (e) {
      emit(state.copyWith(status: ProfileStatus.ready, error: e.message));
    } on ArgumentError catch (e) {
      emit(state.copyWith(status: ProfileStatus.ready, error: e.message.toString()));
    }
  }
}
