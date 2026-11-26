import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/features/auth/domain/entities/user.dart';
import 'package:job_finder_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:job_finder_app/features/auth/domain/usecases/auth_usecases.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements AuthRepository {}

const _user = User(id: 1, username: 'ali', role: UserRole.candidate);

void main() {
  late _MockRepo repo;
  setUp(() => repo = _MockRepo());

  test('LoginUseCase trims username', () async {
    when(() => repo.login(username: 'ali', password: 'secret1')).thenAnswer((_) async => _user);
    expect(await LoginUseCase(repo)(username: '  ali ', password: 'secret1'), _user);
  });

  test('RegisterUseCase trims username and forwards role', () async {
    when(() => repo.register(username: 'ali', password: 'secret1', role: UserRole.employer))
        .thenAnswer((_) async => _user);
    await RegisterUseCase(repo)(username: ' ali', password: 'secret1', role: UserRole.employer);
    verify(() => repo.register(username: 'ali', password: 'secret1', role: UserRole.employer)).called(1);
  });

  test('RestoreSessionUseCase and LogoutUseCase delegate', () async {
    when(() => repo.restoreSession()).thenAnswer((_) async => null);
    when(() => repo.logout()).thenAnswer((_) async {});
    expect(await RestoreSessionUseCase(repo)(), isNull);
    await LogoutUseCase(repo)();
    verify(() => repo.logout()).called(1);
  });
}
