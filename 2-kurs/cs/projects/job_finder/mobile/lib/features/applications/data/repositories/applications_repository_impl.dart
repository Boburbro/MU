import '../../domain/entities/application.dart';
import '../../domain/entities/application_status.dart';
import '../../domain/repositories/applications_repository.dart';
import '../datasources/applications_remote_datasource.dart';

class ApplicationsRepositoryImpl implements ApplicationsRepository {
  const ApplicationsRepositoryImpl(this._remote);
  final ApplicationsRemoteDataSource _remote;

  @override
  Future<Application> apply(int jobId, String coverLetter) async =>
      (await _remote.apply(jobId, coverLetter)).toEntity();

  @override
  Future<List<Application>> mine() async => (await _remote.mine()).map((e) => e.toEntity()).toList();

  @override
  Future<List<Application>> forJob(int jobId) async =>
      (await _remote.forJob(jobId)).map((e) => e.toEntity()).toList();

  @override
  Future<Application> setStatus(int applicationId, ApplicationStatus status) async =>
      (await _remote.setStatus(applicationId, status.apiValue)).toEntity();
}
