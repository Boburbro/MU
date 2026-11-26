import 'package:dio/dio.dart';

import '../../../../core/network/guard.dart';
import '../models/auth_response_model.dart';
import '../models/user_model.dart';

class AuthRemoteDataSource {
  const AuthRemoteDataSource(this._dio);
  final Dio _dio;

  Future<AuthResponseModel> login(String username, String password) => guard(() async {
    final res = await _dio.post<Map<String, dynamic>>(
      '/auth/login',
      data: {'username': username, 'password': password},
    );
    return AuthResponseModel.fromJson(res.data!);
  });

  Future<AuthResponseModel> register(String username, String password, String role) =>
      guard(() async {
        final res = await _dio.post<Map<String, dynamic>>(
          '/auth/register',
          data: {'username': username, 'password': password, 'role': role},
        );
        return AuthResponseModel.fromJson(res.data!);
      });

  Future<UserModel> me() => guard(() async {
    final res = await _dio.get<Map<String, dynamic>>('/auth/me');
    return UserModel.fromJson(res.data!);
  });
}
