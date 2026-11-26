import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/candidate_profile.dart';

part 'profile_model.freezed.dart';
part 'profile_model.g.dart';

@freezed
abstract class ProfileModel with _$ProfileModel {
  const ProfileModel._();

  const factory ProfileModel({
    required int userId,
    @Default('') String fullName,
    @Default('') String city,
    @Default('') String about,
    @Default(<String>[]) List<String> skills,
    String? cvPath,
  }) = _ProfileModel;

  factory ProfileModel.fromJson(Map<String, dynamic> json) => _$ProfileModelFromJson(json);

  CandidateProfile toEntity() => CandidateProfile(
    userId: userId,
    fullName: fullName,
    city: city,
    about: about,
    skills: skills,
    cvPath: cvPath,
  );
}
