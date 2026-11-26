import '../../domain/entities/candidate_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_datasource.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._remote);
  final ProfileRemoteDataSource _remote;

  @override
  Future<CandidateProfile> get() async => (await _remote.get()).toEntity();

  @override
  Future<CandidateProfile> save(CandidateProfile profile) async =>
      (await _remote.save(profile)).toEntity();

  @override
  Future<CandidateProfile> uploadCv({required String path, required String filename}) async =>
      (await _remote.uploadCv(path, filename)).toEntity();
}
