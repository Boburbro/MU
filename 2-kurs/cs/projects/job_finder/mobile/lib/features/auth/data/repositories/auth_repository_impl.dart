import '../../../../core/error/failure.dart';
import '../../../../core/storage/token_storage.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remote, this._tokens);

  final AuthRemoteDataSource _remote;
  final TokenStorage _tokens;

  @override
  Future<User> login({required String username, required String password}) async {
    final res = await _remote.login(username, password);
    await _tokens.write(res.accessToken);
    return res.user.toEntity();
  }

  @override
  Future<User> register({
    required String username,
    required String password,
    required UserRole role,
  }) async {
    final res = await _remote.register(username, password, role.name);
    await _tokens.write(res.accessToken);
    return res.user.toEntity();
  }

  @override
  Future<User?> restoreSession() async {
    final token = await _tokens.read();
    if (token == null || token.isEmpty) return null;
    try {
      return (await _remote.me()).toEntity();
    } on Failure catch (e) {
      if (e.isUnauthorized) await _tokens.clear();
      return null;
    }
  }

  @override
  Future<void> logout() => _tokens.clear();
}
