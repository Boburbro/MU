import 'package:get_it/get_it.dart';

import 'data/datasources/profile_remote_datasource.dart';
import 'data/repositories/profile_repository_impl.dart';
import 'domain/repositories/profile_repository.dart';
import 'domain/usecases/profile_usecases.dart';
import 'presentation/bloc/profile_bloc.dart';

void registerProfileModule(GetIt g) {
  g
    ..registerLazySingleton(() => ProfileRemoteDataSource(g()))
    ..registerLazySingleton<ProfileRepository>(() => ProfileRepositoryImpl(g()))
    ..registerLazySingleton(() => GetProfileUseCase(g()))
    ..registerLazySingleton(() => SaveProfileUseCase(g()))
    ..registerLazySingleton(() => UploadCvUseCase(g()))
    ..registerFactory(() => ProfileBloc(getProfile: g(), saveProfile: g(), uploadCv: g()));
}
