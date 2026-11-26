import '../entities/candidate_profile.dart';

abstract class ProfileRepository {
  Future<CandidateProfile> get();
  Future<CandidateProfile> save(CandidateProfile profile);
  Future<CandidateProfile> uploadCv({required String path, required String filename});
}
