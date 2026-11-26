import 'package:get_it/get_it.dart';

import 'data/datasources/jobs_remote_datasource.dart';
import 'data/repositories/jobs_repository_impl.dart';
import 'domain/repositories/jobs_repository.dart';
import 'domain/usecases/jobs_usecases.dart';
import 'presentation/bloc/categories_cubit.dart';
import 'presentation/bloc/job_details_bloc.dart';
import 'presentation/bloc/jobs_bloc.dart';

void registerJobsModule(GetIt g) {
  g
    ..registerLazySingleton(() => JobsRemoteDataSource(g()))
    ..registerLazySingleton<JobsRepository>(() => JobsRepositoryImpl(g()))
    ..registerLazySingleton(() => SearchJobsUseCase(g()))
    ..registerLazySingleton(() => GetJobUseCase(g()))
    ..registerLazySingleton(() => GetCategoriesUseCase(g()))
    ..registerFactory(() => JobsBloc(searchJobs: g(), getCategories: g()))
    ..registerFactory(() => CategoriesCubit(g()))
    ..registerFactoryParam<JobDetailsBloc, int, void>(
      (jobId, _) => JobDetailsBloc(jobId: jobId, getJob: g(), applyToJob: g()),
    );
}
