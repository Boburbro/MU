import 'package:freezed_annotation/freezed_annotation.dart';

import 'job.dart';

part 'job_page.freezed.dart';

@freezed
abstract class JobPage with _$JobPage {
  const factory JobPage({
    @Default(<Job>[]) List<Job> items,
    @Default(0) int total,
  }) = _JobPage;
}
