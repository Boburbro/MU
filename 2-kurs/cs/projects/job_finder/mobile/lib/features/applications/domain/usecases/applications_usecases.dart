import '../entities/application.dart';
import '../entities/application_status.dart';
import '../repositories/applications_repository.dart';

class ApplyToJobUseCase {
  const ApplyToJobUseCase(this._repo);
  final ApplicationsRepository _repo;

  Future<Application> call(int jobId, {String coverLetter = ''}) => _repo.apply(jobId, coverLetter.trim());
}

class GetMyApplicationsUseCase {
  const GetMyApplicationsUseCase(this._repo);
  final ApplicationsRepository _repo;

  Future<List<Application>> call() => _repo.mine();
}

class GetJobApplicationsUseCase {
  const GetJobApplicationsUseCase(this._repo);
  final ApplicationsRepository _repo;

  Future<List<Application>> call(int jobId) => _repo.forJob(jobId);
}

class UpdateApplicationStatusUseCase {
  const UpdateApplicationStatusUseCase(this._repo);
  final ApplicationsRepository _repo;

  Future<Application> call(int applicationId, ApplicationStatus status) =>
      _repo.setStatus(applicationId, status);
}
