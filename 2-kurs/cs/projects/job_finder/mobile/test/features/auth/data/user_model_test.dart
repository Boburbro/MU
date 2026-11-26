import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/features/auth/data/models/auth_response_model.dart';
import 'package:job_finder_app/features/auth/data/models/user_model.dart';
import 'package:job_finder_app/features/auth/domain/entities/user.dart';

void main() {
  test('UserModel parses snake_case json and maps to entity', () {
    final model = UserModel.fromJson({'id': 3, 'username': 'ali', 'role': 'employer', 'is_active': false});
    expect(model.isActive, isFalse);
    expect(model.toEntity(), const User(id: 3, username: 'ali', role: UserRole.employer));
  });

  test('unknown role falls back to candidate', () {
    expect(UserRole.parse('???'), UserRole.candidate);
  });

  test('AuthResponseModel parses nested user', () {
    final res = AuthResponseModel.fromJson({
      'access_token': 'tok',
      'token_type': 'bearer',
      'user': {'id': 1, 'username': 'boss', 'role': 'employer', 'is_active': true},
    });
    expect(res.accessToken, 'tok');
    expect(res.user.username, 'boss');
  });
}
