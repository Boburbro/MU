import '../entities/application.dart';
import '../entities/application_status.dart';

abstract class ApplicationsRepository {
  Future<Application> apply(int jobId, String coverLetter);
  Future<List<Application>> mine();
  Future<List<Application>> forJob(int jobId);
  Future<Application> setStatus(int applicationId, ApplicationStatus status);
}
