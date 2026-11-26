import 'package:dio/dio.dart';

import '../../../../core/network/guard.dart';
import '../../../jobs/data/models/job_model.dart';

class FavoritesRemoteDataSource {
  const FavoritesRemoteDataSource(this._dio);
  final Dio _dio;

  Future<List<JobModel>> list() => guard(() async {
    final res = await _dio.get<List<dynamic>>('/candidate/favorites', queryParameters: {'limit': 50});
    return res.data!.map((e) => JobModel.fromJson(e as Map<String, dynamic>)).toList();
  });

  Future<void> add(int jobId) => guard(() => _dio.put<void>('/candidate/favorites/$jobId'));

  Future<void> remove(int jobId) => guard(() => _dio.delete<void>('/candidate/favorites/$jobId'));
}
