import '../entities/category.dart';
import '../entities/job.dart';
import '../entities/job_page.dart';
import '../entities/job_search_params.dart';

abstract class JobsRepository {
  Future<JobPage> search(JobSearchParams params);
  Future<Job> getJob(int id);
  Future<List<Category>> getCategories();
}
