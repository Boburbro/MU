import 'package:dio/dio.dart';

import '../../../../core/network/guard.dart';
import '../models/application_model.dart';

class ApplicationsRemoteDataSource {
  const ApplicationsRemoteDataSource(this._dio);
  final Dio _dio;

  Future<ApplicationModel> apply(int jobId, String coverLetter) => guard(() async {
    final res = await _dio.post<Map<String, dynamic>>(
      '/candidate/applications',
      data: {'job_id': jobId, 'cover_letter': coverLetter},
    );
    return ApplicationModel.fromJson(res.data!);
  });

  Future<List<ApplicationModel>> mine() => guard(() async {
    final res = await _dio.get<List<dynamic>>('/candidate/applications', queryParameters: {'limit': 50});
    return _parse(res.data!);
  });

  Future<List<ApplicationModel>> forJob(int jobId) => guard(() async {
    final res = await _dio.get<List<dynamic>>('/employer/jobs/$jobId/applications', queryParameters: {'limit': 100});
    return _parse(res.data!);
  });

  Future<ApplicationModel> setStatus(int id, String status) => guard(() async {
    final res = await _dio.patch<Map<String, dynamic>>(
      '/employer/applications/$id/status',
      data: {'status': status},
    );
    return ApplicationModel.fromJson(res.data!);
  });

  List<ApplicationModel> _parse(List<dynamic> data) =>
      data.map((e) => ApplicationModel.fromJson(e as Map<String, dynamic>)).toList();
}
