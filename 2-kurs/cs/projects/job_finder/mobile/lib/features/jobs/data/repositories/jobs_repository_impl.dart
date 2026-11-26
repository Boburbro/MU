import '../../domain/entities/category.dart';
import '../../domain/entities/job.dart';
import '../../domain/entities/job_page.dart';
import '../../domain/entities/job_search_params.dart';
import '../../domain/repositories/jobs_repository.dart';
import '../datasources/jobs_remote_datasource.dart';

class JobsRepositoryImpl implements JobsRepository {
  const JobsRepositoryImpl(this._remote);
  final JobsRemoteDataSource _remote;

  @override
  Future<JobPage> search(JobSearchParams params) async => (await _remote.search(params)).toEntity();

  @override
  Future<Job> getJob(int id) async => (await _remote.getJob(id)).toEntity();

  @override
  Future<List<Category>> getCategories() async =>
      (await _remote.categories()).map((e) => e.toEntity()).toList();
}
