import '../../../jobs/domain/entities/job.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../datasources/favorites_remote_datasource.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  const FavoritesRepositoryImpl(this._remote);
  final FavoritesRemoteDataSource _remote;

  @override
  Future<List<Job>> list() async => (await _remote.list()).map((e) => e.toEntity()).toList();

  @override
  Future<void> add(int jobId) => _remote.add(jobId);

  @override
  Future<void> remove(int jobId) => _remote.remove(jobId);
}
