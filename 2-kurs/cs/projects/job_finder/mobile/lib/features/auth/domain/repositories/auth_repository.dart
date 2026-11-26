import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> login({required String username, required String password});
  Future<User> register({
    required String username,
    required String password,
    required UserRole role,
  });

  /// Saqlangan token bo'yicha foydalanuvchini tiklaydi; yo'q yoki yaroqsiz bo'lsa `null`.
  Future<User?> restoreSession();
  Future<void> logout();
}
