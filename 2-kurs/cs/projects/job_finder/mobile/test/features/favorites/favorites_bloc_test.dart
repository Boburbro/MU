import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/core/error/failure.dart';
import 'package:job_finder_app/features/favorites/data/datasources/favorites_remote_datasource.dart';
import 'package:job_finder_app/features/favorites/data/repositories/favorites_repository_impl.dart';
import 'package:job_finder_app/features/favorites/domain/usecases/favorites_usecases.dart';
import 'package:job_finder_app/features/favorites/presentation/bloc/favorites_bloc.dart';
import 'package:job_finder_app/features/jobs/data/models/job_model.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/fixtures.dart';

class _Get extends Mock implements GetFavoritesUseCase {}

class _Add extends Mock implements AddFavoriteUseCase {}

class _Remove extends Mock implements RemoveFavoriteUseCase {}

class _Remote extends Mock implements FavoritesRemoteDataSource {}

void main() {
  late _Get get;
  late _Add add;
  late _Remove remove;

  setUp(() {
    get = _Get();
    add = _Add();
    remove = _Remove();
  });

  FavoritesBloc build() => FavoritesBloc(getFavorites: get, addFavorite: add, removeFavorite: remove);

  blocTest<FavoritesBloc, FavoritesState>(
    'started loads list',
    setUp: () => when(() => get()).thenAnswer((_) async => [job(id: 1), job(id: 2)]),
    build: build,
    act: (b) => b.add(const FavoritesEvent.started()),
    verify: (b) {
      expect(b.state.status, FavoritesStatus.success);
      expect(b.state.isFavorite(2), isTrue);
      expect(b.state.isFavorite(3), isFalse);
    },
  );

  blocTest<FavoritesBloc, FavoritesState>(
    'started failure',
    setUp: () => when(() => get()).thenThrow(const Failure('Offline')),
    build: build,
    act: (b) => b.add(const FavoritesEvent.started()),
    verify: (b) => expect(b.state.status, FavoritesStatus.failure),
  );

  blocTest<FavoritesBloc, FavoritesState>(
    'toggle adds optimistically to the front',
    setUp: () => when(() => add(5)).thenAnswer((_) async {}),
    build: build,
    seed: () => FavoritesState(items: [job(id: 1)]),
    act: (b) => b.add(FavoritesEvent.toggled(job(id: 5))),
    verify: (b) {
      expect(b.state.items.map((j) => j.id), [5, 1]);
      verify(() => add(5)).called(1);
    },
  );

  blocTest<FavoritesBloc, FavoritesState>(
    'toggle removes an existing favorite',
    setUp: () => when(() => remove(1)).thenAnswer((_) async {}),
    build: build,
    seed: () => FavoritesState(items: [job(id: 1), job(id: 2)]),
    act: (b) => b.add(FavoritesEvent.toggled(job(id: 1))),
    verify: (b) {
      expect(b.state.items.map((j) => j.id), [2]);
      verify(() => remove(1)).called(1);
    },
  );

  blocTest<FavoritesBloc, FavoritesState>(
    'failed toggle is rolled back',
    setUp: () => when(() => add(any())).thenThrow(const Failure('Xato')),
    build: build,
    seed: () => FavoritesState(items: [job(id: 1)]),
    act: (b) => b.add(FavoritesEvent.toggled(job(id: 9))),
    verify: (b) {
      expect(b.state.items.map((j) => j.id), [1]);
      expect(b.state.error, 'Xato');
    },
  );

  test('repository maps models and delegates add/remove', () async {
    final remote = _Remote();
    when(() => remote.list()).thenAnswer((_) async => [JobModel.fromJson(jobJson)]);
    when(() => remote.add(7)).thenAnswer((_) async {});
    when(() => remote.remove(7)).thenAnswer((_) async {});
    final repo = FavoritesRepositoryImpl(remote);
    expect((await repo.list()).single.id, 7);
    await repo.add(7);
    await repo.remove(7);
    verify(() => remote.add(7)).called(1);
    verify(() => remote.remove(7)).called(1);
  });
}
