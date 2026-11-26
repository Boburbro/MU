import '../../../jobs/domain/entities/job.dart';
import '../../../jobs/domain/entities/job_enums.dart';
import '../../domain/entities/job_draft.dart';
import '../../domain/repositories/employer_jobs_repository.dart';
import '../datasources/employer_jobs_remote_datasource.dart';

class EmployerJobsRepositoryImpl implements EmployerJobsRepository {
  const EmployerJobsRepositoryImpl(this._remote);
  final EmployerJobsRemoteDataSource _remote;

  @override
  Future<List<Job>> mine() async => (await _remote.mine()).toEntity().items;

  @override
  Future<Job> create(JobDraft draft) async => (await _remote.create(draft)).toEntity();

  @override
  Future<Job> update(int id, JobDraft draft) async => (await _remote.update(id, draft)).toEntity();

  @override
  Future<Job> setStatus(int id, JobStatus status) async =>
      (await _remote.setStatus(id, status.apiValue)).toEntity();
}
