import '../../../../core/error/failure.dart';
import '../../../jobs/domain/entities/job.dart';
import '../../../jobs/domain/entities/job_enums.dart';
import '../entities/job_draft.dart';
import '../repositories/employer_jobs_repository.dart';

class GetMyJobsUseCase {
  const GetMyJobsUseCase(this._repo);
  final EmployerJobsRepository _repo;

  Future<List<Job>> call() => _repo.mine();
}

class CreateJobUseCase {
  const CreateJobUseCase(this._repo);
  final EmployerJobsRepository _repo;

  Future<Job> call(JobDraft draft) {
    if (!draft.hasValidSalary) {
      throw const Failure('Minimal maosh maksimaldan katta bo\'lmasligi kerak');
    }
    return _repo.create(draft);
  }
}

class UpdateJobUseCase {
  const UpdateJobUseCase(this._repo);
  final EmployerJobsRepository _repo;

  Future<Job> call(int id, JobDraft draft) {
    if (!draft.hasValidSalary) {
      throw const Failure('Minimal maosh maksimaldan katta bo\'lmasligi kerak');
    }
    return _repo.update(id, draft);
  }
}

class SetJobStatusUseCase {
  const SetJobStatusUseCase(this._repo);
  final EmployerJobsRepository _repo;

  Future<Job> call(int id, JobStatus status) => _repo.setStatus(id, status);
}
