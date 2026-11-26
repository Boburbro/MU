import '../entities/candidate_profile.dart';
import '../repositories/profile_repository.dart';

class GetProfileUseCase {
  const GetProfileUseCase(this._repo);
  final ProfileRepository _repo;

  Future<CandidateProfile> call() => _repo.get();
}

class SaveProfileUseCase {
  const SaveProfileUseCase(this._repo);
  final ProfileRepository _repo;

  /// Ko'nikmalar tozalanadi: bo'shlar olib tashlanadi, takrorlar (katta-kichik harfsiz) birlashtiriladi.
  Future<CandidateProfile> call(CandidateProfile profile) {
    final seen = <String, String>{};
    for (final raw in profile.skills) {
      final skill = raw.trim();
      if (skill.isNotEmpty) seen.putIfAbsent(skill.toLowerCase(), () => skill);
    }
    return _repo.save(profile.copyWith(skills: seen.values.toList()));
  }
}

class UploadCvUseCase {
  const UploadCvUseCase(this._repo);
  final ProfileRepository _repo;

  static const allowedExtensions = ['pdf', 'doc', 'docx'];

  Future<CandidateProfile> call({required String path, required String filename}) {
    final ext = filename.split('.').last.toLowerCase();
    if (!allowedExtensions.contains(ext)) {
      throw ArgumentError('Faqat PDF, DOC yoki DOCX fayl yuklash mumkin');
    }
    return _repo.uploadCv(path: path, filename: filename);
  }
}
