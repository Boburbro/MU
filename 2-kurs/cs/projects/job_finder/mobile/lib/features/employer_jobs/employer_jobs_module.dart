import 'package:get_it/get_it.dart';

import 'data/datasources/employer_jobs_remote_datasource.dart';
import 'data/repositories/employer_jobs_repository_impl.dart';
import 'domain/repositories/employer_jobs_repository.dart';
import 'domain/usecases/employer_jobs_usecases.dart';
import 'presentation/bloc/employer_jobs_bloc.dart';

void registerEmployerJobsModule(GetIt g) {
  g
    ..registerLazySingleton(() => EmployerJobsRemoteDataSource(g()))
    ..registerLazySingleton<EmployerJobsRepository>(() => EmployerJobsRepositoryImpl(g()))
    ..registerLazySingleton(() => GetMyJobsUseCase(g()))
    ..registerLazySingleton(() => CreateJobUseCase(g()))
    ..registerLazySingleton(() => UpdateJobUseCase(g()))
    ..registerLazySingleton(() => SetJobStatusUseCase(g()))
    ..registerFactory(
      () => EmployerJobsBloc(getMyJobs: g(), createJob: g(), updateJob: g(), setJobStatus: g()),
    );
}
