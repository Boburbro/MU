import 'package:freezed_annotation/freezed_annotation.dart';

import 'application_status.dart';

part 'application.freezed.dart';

@freezed
abstract class Application with _$Application {
  const factory Application({
    required int id,
    required int jobId,
    @Default('') String jobTitle,
    @Default('') String companyName,
    required int candidateId,
    @Default('') String candidateUsername,
    @Default('') String coverLetter,
    @Default(ApplicationStatus.applied) ApplicationStatus status,
    DateTime? createdAt,
  }) = _Application;
}
