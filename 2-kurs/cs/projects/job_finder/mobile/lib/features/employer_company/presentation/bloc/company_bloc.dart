import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/company.dart';
import '../../domain/usecases/company_usecases.dart';

part 'company_bloc.freezed.dart';

enum CompanyStatus { initial, loading, ready, saving, failure }

@freezed
sealed class CompanyEvent with _$CompanyEvent {
  const factory CompanyEvent.started() = CompanyStarted;
  const factory CompanyEvent.saved({
    required String name,
    @Default('') String description,
    @Default('') String city,
    @Default('') String website,
  }) = CompanySaved;
}

@freezed
abstract class CompanyState with _$CompanyState {
  const CompanyState._();

  const factory CompanyState({
    @Default(CompanyStatus.initial) CompanyStatus status,
    Company? company,
    String? error,
    String? message,
  }) = _CompanyState;

  bool get hasCompany => company != null;
}

class CompanyBloc extends Bloc<CompanyEvent, CompanyState> {
  CompanyBloc({required GetMyCompanyUseCase getCompany, required SaveMyCompanyUseCase saveCompany})
    : _get = getCompany,
      _save = saveCompany,
      super(const CompanyState()) {
    on<CompanyStarted>(_onStarted);
    on<CompanySaved>(_onSaved);
  }

  final GetMyCompanyUseCase _get;
  final SaveMyCompanyUseCase _save;

  Future<void> _onStarted(CompanyStarted event, Emitter<CompanyState> emit) async {
    emit(state.copyWith(status: CompanyStatus.loading, error: null, message: null));
    try {
      emit(state.copyWith(status: CompanyStatus.ready, company: await _get()));
    } on Failure catch (e) {
      emit(state.copyWith(status: CompanyStatus.failure, error: e.message));
    }
  }

  Future<void> _onSaved(CompanySaved event, Emitter<CompanyState> emit) async {
    emit(state.copyWith(status: CompanyStatus.saving, error: null, message: null));
    try {
      final company = await _save(
        name: event.name,
        description: event.description,
        city: event.city,
        website: event.website,
      );
      emit(state.copyWith(status: CompanyStatus.ready, company: company, message: 'Kompaniya saqlandi'));
    } on Failure catch (e) {
      emit(state.copyWith(status: CompanyStatus.ready, error: e.message));
    }
  }
}
