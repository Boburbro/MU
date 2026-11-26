import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/job_page.dart';
import 'job_model.dart';

part 'job_page_model.freezed.dart';
part 'job_page_model.g.dart';

@freezed
abstract class JobPageModel with _$JobPageModel {
  const JobPageModel._();

  const factory JobPageModel({
    @Default(<JobModel>[]) List<JobModel> items,
    @Default(0) int total,
  }) = _JobPageModel;

  factory JobPageModel.fromJson(Map<String, dynamic> json) => _$JobPageModelFromJson(json);

  JobPage toEntity() => JobPage(items: items.map((e) => e.toEntity()).toList(), total: total);
}
