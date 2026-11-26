import 'package:freezed_annotation/freezed_annotation.dart';

part 'candidate_profile.freezed.dart';

@freezed
abstract class CandidateProfile with _$CandidateProfile {
  const CandidateProfile._();

  const factory CandidateProfile({
    required int userId,
    @Default('') String fullName,
    @Default('') String city,
    @Default('') String about,
    @Default(<String>[]) List<String> skills,
    String? cvPath,
  }) = _CandidateProfile;

  bool get hasCv => cvPath != null && cvPath!.isNotEmpty;
  String? get cvFileName => hasCv ? cvPath!.split('/').last : null;
}
