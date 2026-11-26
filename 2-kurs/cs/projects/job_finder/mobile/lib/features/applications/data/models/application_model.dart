import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/application.dart';
import '../../domain/entities/application_status.dart';

part 'application_model.freezed.dart';
part 'application_model.g.dart';

@freezed
abstract class ApplicationModel with _$ApplicationModel {
  const ApplicationModel._();

  const factory ApplicationModel({
    required int id,
    required int jobId,
    @Default('') String jobTitle,
    @Default('') String companyName,
    required int candidateId,
    @Default('') String candidateUsername,
    @Default('') String coverLetter,
    @Default('applied') String status,
    DateTime? createdAt,
  }) = _ApplicationModel;

  factory ApplicationModel.fromJson(Map<String, dynamic> json) => _$ApplicationModelFromJson(json);

  Application toEntity() => Application(
    id: id,
    jobId: jobId,
    jobTitle: jobTitle,
    companyName: companyName,
    candidateId: candidateId,
    candidateUsername: candidateUsername,
    coverLetter: coverLetter,
    status: ApplicationStatus.parse(status),
    createdAt: createdAt,
  );
}
