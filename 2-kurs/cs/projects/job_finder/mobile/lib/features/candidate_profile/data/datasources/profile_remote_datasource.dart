import 'package:dio/dio.dart';

import '../../../../core/network/guard.dart';
import '../../domain/entities/candidate_profile.dart';
import '../models/profile_model.dart';

class ProfileRemoteDataSource {
  const ProfileRemoteDataSource(this._dio);
  final Dio _dio;

  Future<ProfileModel> get() => guard(() async {
    final res = await _dio.get<Map<String, dynamic>>('/candidate/profile');
    return ProfileModel.fromJson(res.data!);
  });

  Future<ProfileModel> save(CandidateProfile p) => guard(() async {
    final res = await _dio.put<Map<String, dynamic>>(
      '/candidate/profile',
      data: {'full_name': p.fullName, 'city': p.city, 'about': p.about, 'skills': p.skills},
    );
    return ProfileModel.fromJson(res.data!);
  });

  Future<ProfileModel> uploadCv(String path, String filename) => guard(() async {
    final form = FormData.fromMap({'file': await MultipartFile.fromFile(path, filename: filename)});
    final res = await _dio.post<Map<String, dynamic>>('/candidate/profile/cv', data: form);
    return ProfileModel.fromJson(res.data!);
  });
}
