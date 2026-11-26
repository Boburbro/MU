import 'package:dio/dio.dart';

import '../../../../core/network/guard.dart';
import '../models/company_model.dart';

class CompanyRemoteDataSource {
  const CompanyRemoteDataSource(this._dio);
  final Dio _dio;

  Future<CompanyModel> get() => guard(() async {
    final res = await _dio.get<Map<String, dynamic>>('/employer/company');
    return CompanyModel.fromJson(res.data!);
  });

  Future<CompanyModel> save(Map<String, String> body) => guard(() async {
    final res = await _dio.put<Map<String, dynamic>>('/employer/company', data: body);
    return CompanyModel.fromJson(res.data!);
  });
}
