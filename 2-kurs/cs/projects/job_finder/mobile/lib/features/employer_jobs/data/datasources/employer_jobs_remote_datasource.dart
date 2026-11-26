import 'package:dio/dio.dart';

import '../../../../core/network/guard.dart';
import '../../../jobs/data/models/job_model.dart';
import '../../../jobs/data/models/job_page_model.dart';
import '../../domain/entities/job_draft.dart';

class EmployerJobsRemoteDataSource {
  const EmployerJobsRemoteDataSource(this._dio);
  final Dio _dio;

  Future<JobPageModel> mine() => guard(() async {
    final res = await _dio.get<Map<String, dynamic>>('/employer/jobs', queryParameters: {'limit': 50});
    return JobPageModel.fromJson(res.data!);
  });

  Future<JobModel> create(JobDraft d) => guard(() async {
    final res = await _dio.post<Map<String, dynamic>>('/employer/jobs', data: _body(d));
    return JobModel.fromJson(res.data!);
  });

  Future<JobModel> update(int id, JobDraft d) => guard(() async {
    final res = await _dio.put<Map<String, dynamic>>('/employer/jobs/$id', data: _body(d));
    return JobModel.fromJson(res.data!);
  });

  Future<JobModel> setStatus(int id, String status) => guard(() async {
    final res = await _dio.patch<Map<String, dynamic>>('/employer/jobs/$id/status', data: {'status': status});
    return JobModel.fromJson(res.data!);
  });

  Map<String, dynamic> _body(JobDraft d) => {
    'title': d.title,
    'description': d.description,
    'requirements': d.requirements,
    'category_id': d.categoryId,
    'city': d.city,
    'job_type': d.jobType.apiValue,
    'salary_min': d.salaryMin,
    'salary_max': d.salaryMax,
  };
}
