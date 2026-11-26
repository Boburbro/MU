import 'package:dio/dio.dart';

import '../../../../core/network/guard.dart';
import '../../domain/entities/job_search_params.dart';
import '../models/category_model.dart';
import '../models/job_model.dart';
import '../models/job_page_model.dart';

class JobsRemoteDataSource {
  const JobsRemoteDataSource(this._dio);
  final Dio _dio;

  Future<JobPageModel> search(JobSearchParams p) => guard(() async {
    final res = await _dio.get<Map<String, dynamic>>(
      '/jobs',
      queryParameters: {
        if (p.query.isNotEmpty) 'q': p.query,
        if (p.categoryId != null) 'category_id': p.categoryId,
        if (p.city.isNotEmpty) 'city': p.city,
        if (p.jobType != null) 'job_type': p.jobType!.apiValue,
        if (p.salaryMin != null) 'salary_min': p.salaryMin,
        'offset': p.offset,
        'limit': p.limit,
      },
    );
    return JobPageModel.fromJson(res.data!);
  });

  Future<JobModel> getJob(int id) => guard(() async {
    final res = await _dio.get<Map<String, dynamic>>('/jobs/$id');
    return JobModel.fromJson(res.data!);
  });

  Future<List<CategoryModel>> categories() => guard(() async {
    final res = await _dio.get<List<dynamic>>('/categories');
    return res.data!.map((e) => CategoryModel.fromJson(e as Map<String, dynamic>)).toList();
  });
}
