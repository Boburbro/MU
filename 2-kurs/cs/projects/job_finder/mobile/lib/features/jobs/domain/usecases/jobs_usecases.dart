import '../entities/category.dart';
import '../entities/job.dart';
import '../entities/job_page.dart';
import '../entities/job_search_params.dart';
import '../repositories/jobs_repository.dart';

class SearchJobsUseCase {
  const SearchJobsUseCase(this._repo);
  final JobsRepository _repo;

  Future<JobPage> call(JobSearchParams params) => _repo.search(params);
}

class GetJobUseCase {
  const GetJobUseCase(this._repo);
  final JobsRepository _repo;

  Future<Job> call(int id) => _repo.getJob(id);
}

class GetCategoriesUseCase {
  const GetCategoriesUseCase(this._repo);
  final JobsRepository _repo;

  Future<List<Category>> call() => _repo.getCategories();
}
