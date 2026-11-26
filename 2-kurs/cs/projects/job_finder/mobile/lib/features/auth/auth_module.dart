import 'package:get_it/get_it.dart';

import 'data/datasources/auth_remote_datasource.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/usecases/auth_usecases.dart';
import 'presentation/bloc/auth_bloc.dart';

void registerAuthModule(GetIt g) {
  g
    ..registerLazySingleton(() => AuthRemoteDataSource(g()))
    ..registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(g(), g()))
    ..registerLazySingleton(() => LoginUseCase(g()))
    ..registerLazySingleton(() => RegisterUseCase(g()))
    ..registerLazySingleton(() => RestoreSessionUseCase(g()))
    ..registerLazySingleton(() => LogoutUseCase(g()))
    // Sessiya butun ilova bo'ylab yagona.
    ..registerLazySingleton(
      () => AuthBloc(login: g(), register: g(), restoreSession: g(), logout: g()),
      dispose: (b) => b.close(),
    );
}
