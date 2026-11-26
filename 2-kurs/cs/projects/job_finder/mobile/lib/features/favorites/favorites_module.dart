import 'package:get_it/get_it.dart';

import 'data/datasources/favorites_remote_datasource.dart';
import 'data/repositories/favorites_repository_impl.dart';
import 'domain/repositories/favorites_repository.dart';
import 'domain/usecases/favorites_usecases.dart';
import 'presentation/bloc/favorites_bloc.dart';

void registerFavoritesModule(GetIt g) {
  g
    ..registerLazySingleton(() => FavoritesRemoteDataSource(g()))
    ..registerLazySingleton<FavoritesRepository>(() => FavoritesRepositoryImpl(g()))
    ..registerLazySingleton(() => GetFavoritesUseCase(g()))
    ..registerLazySingleton(() => AddFavoriteUseCase(g()))
    ..registerLazySingleton(() => RemoveFavoriteUseCase(g()))
    ..registerFactory(
      () => FavoritesBloc(getFavorites: g(), addFavorite: g(), removeFavorite: g()),
    );
}
