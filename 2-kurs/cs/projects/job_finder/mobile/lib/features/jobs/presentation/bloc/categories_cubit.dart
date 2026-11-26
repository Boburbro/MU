import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/category.dart';
import '../../domain/usecases/jobs_usecases.dart';

part 'categories_cubit.freezed.dart';

@freezed
abstract class CategoriesState with _$CategoriesState {
  const factory CategoriesState({
    @Default(false) bool loading,
    @Default(<Category>[]) List<Category> items,
    String? error,
  }) = _CategoriesState;
}

/// Kategoriyalar ro'yxati (vakansiya yaratish formasi uchun).
class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit(this._getCategories) : super(const CategoriesState());

  final GetCategoriesUseCase _getCategories;

  Future<void> load() async {
    emit(state.copyWith(loading: true, error: null));
    try {
      emit(CategoriesState(items: await _getCategories()));
    } on Failure catch (e) {
      emit(CategoriesState(error: e.message));
    }
  }
}
