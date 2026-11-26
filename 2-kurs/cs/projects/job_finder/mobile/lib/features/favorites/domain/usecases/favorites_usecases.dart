import '../../../jobs/domain/entities/job.dart';
import '../repositories/favorites_repository.dart';

class GetFavoritesUseCase {
  const GetFavoritesUseCase(this._repo);
  final FavoritesRepository _repo;

  Future<List<Job>> call() => _repo.list();
}

class AddFavoriteUseCase {
  const AddFavoriteUseCase(this._repo);
  final FavoritesRepository _repo;

  Future<void> call(int jobId) => _repo.add(jobId);
}

class RemoveFavoriteUseCase {
  const RemoveFavoriteUseCase(this._repo);
  final FavoritesRepository _repo;

  Future<void> call(int jobId) => _repo.remove(jobId);
}
