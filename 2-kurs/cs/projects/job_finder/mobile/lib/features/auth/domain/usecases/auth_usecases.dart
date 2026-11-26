import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class LoginUseCase {
  const LoginUseCase(this._repo);
  final AuthRepository _repo;

  Future<User> call({required String username, required String password}) =>
      _repo.login(username: username.trim(), password: password);
}

class RegisterUseCase {
  const RegisterUseCase(this._repo);
  final AuthRepository _repo;

  Future<User> call({
    required String username,
    required String password,
    required UserRole role,
  }) => _repo.register(username: username.trim(), password: password, role: role);
}

class RestoreSessionUseCase {
  const RestoreSessionUseCase(this._repo);
  final AuthRepository _repo;

  Future<User?> call() => _repo.restoreSession();
}

class LogoutUseCase {
  const LogoutUseCase(this._repo);
  final AuthRepository _repo;

  Future<void> call() => _repo.logout();
}
