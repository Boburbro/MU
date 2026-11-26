import 'package:get_it/get_it.dart';

import 'data/datasources/applications_remote_datasource.dart';
import 'data/repositories/applications_repository_impl.dart';
import 'domain/repositories/applications_repository.dart';
import 'domain/usecases/applications_usecases.dart';
import 'presentation/bloc/applications_bloc.dart';

void registerApplicationsModule(GetIt g) {
  g
    ..registerLazySingleton(() => ApplicationsRemoteDataSource(g()))
    ..registerLazySingleton<ApplicationsRepository>(() => ApplicationsRepositoryImpl(g()))
    ..registerLazySingleton(() => ApplyToJobUseCase(g()))
    ..registerLazySingleton(() => GetMyApplicationsUseCase(g()))
    ..registerLazySingleton(() => GetJobApplicationsUseCase(g()))
    ..registerLazySingleton(() => UpdateApplicationStatusUseCase(g()))
    ..registerFactory(() => ApplicationsBloc(getMine: g()));
}
