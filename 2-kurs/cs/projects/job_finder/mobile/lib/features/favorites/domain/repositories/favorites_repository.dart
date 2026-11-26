import '../../../jobs/domain/entities/job.dart';

abstract class FavoritesRepository {
  Future<List<Job>> list();
  Future<void> add(int jobId);
  Future<void> remove(int jobId);
}
