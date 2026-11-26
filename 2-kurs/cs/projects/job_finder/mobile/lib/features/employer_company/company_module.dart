import 'package:get_it/get_it.dart';

import 'data/datasources/company_remote_datasource.dart';
import 'data/repositories/company_repository_impl.dart';
import 'domain/repositories/company_repository.dart';
import 'domain/usecases/company_usecases.dart';
import 'presentation/bloc/company_bloc.dart';

void registerCompanyModule(GetIt g) {
  g
    ..registerLazySingleton(() => CompanyRemoteDataSource(g()))
    ..registerLazySingleton<CompanyRepository>(() => CompanyRepositoryImpl(g()))
    ..registerLazySingleton(() => GetMyCompanyUseCase(g()))
    ..registerLazySingleton(() => SaveMyCompanyUseCase(g()))
    ..registerFactory(() => CompanyBloc(getCompany: g(), saveCompany: g()));
}
