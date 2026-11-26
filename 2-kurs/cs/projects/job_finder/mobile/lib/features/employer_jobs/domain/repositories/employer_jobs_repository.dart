import '../../../jobs/domain/entities/job.dart';
import '../../../jobs/domain/entities/job_enums.dart';
import '../entities/job_draft.dart';

abstract class EmployerJobsRepository {
  Future<List<Job>> mine();
  Future<Job> create(JobDraft draft);
  Future<Job> update(int id, JobDraft draft);
  Future<Job> setStatus(int id, JobStatus status);
}
