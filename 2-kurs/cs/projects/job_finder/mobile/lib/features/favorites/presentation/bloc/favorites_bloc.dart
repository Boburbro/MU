import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../../jobs/domain/entities/job.dart';
import '../../domain/usecases/favorites_usecases.dart';

part 'favorites_bloc.freezed.dart';

enum FavoritesStatus { initial, loading, success, failure }

@freezed
sealed class FavoritesEvent with _$FavoritesEvent {
  const factory FavoritesEvent.started() = FavoritesStarted;
  const factory FavoritesEvent.toggled(Job job) = FavoritesToggled;
}

@freezed
abstract class FavoritesState with _$FavoritesState {
  const FavoritesState._();

  const factory FavoritesState({
    @Default(FavoritesStatus.initial) FavoritesStatus status,
    @Default(<Job>[]) List<Job> items,
    String? error,
  }) = _FavoritesState;

  bool isFavorite(int jobId) => items.any((j) => j.id == jobId);
}

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  FavoritesBloc({
    required GetFavoritesUseCase getFavorites,
    required AddFavoriteUseCase addFavorite,
    required RemoveFavoriteUseCase removeFavorite,
  }) : _get = getFavorites,
       _add = addFavorite,
       _remove = removeFavorite,
       super(const FavoritesState()) {
    on<FavoritesStarted>(_onStarted);
    on<FavoritesToggled>(_onToggled);
  }

  final GetFavoritesUseCase _get;
  final AddFavoriteUseCase _add;
  final RemoveFavoriteUseCase _remove;

  Future<void> _onStarted(FavoritesStarted event, Emitter<FavoritesState> emit) async {
    emit(state.copyWith(status: FavoritesStatus.loading, error: null));
    try {
      emit(state.copyWith(status: FavoritesStatus.success, items: await _get()));
    } on Failure catch (e) {
      emit(state.copyWith(status: FavoritesStatus.failure, error: e.message));
    }
  }

  /// Optimistik yangilanish: avval UI o'zgaradi, xato bo'lsa qaytariladi.
  Future<void> _onToggled(FavoritesToggled event, Emitter<FavoritesState> emit) async {
    final before = state.items;
    final wasFavorite = state.isFavorite(event.job.id);
    final after = wasFavorite
        ? before.where((j) => j.id != event.job.id).toList()
        : [event.job, ...before];
    emit(state.copyWith(items: after, error: null));
    try {
      await (wasFavorite ? _remove(event.job.id) : _add(event.job.id));
    } on Failure catch (e) {
      emit(state.copyWith(items: before, error: e.message));
    }
  }
}
