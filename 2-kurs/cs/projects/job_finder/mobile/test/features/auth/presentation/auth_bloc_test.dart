import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/core/error/failure.dart';
import 'package:job_finder_app/features/auth/domain/entities/user.dart';
import 'package:job_finder_app/features/auth/domain/usecases/auth_usecases.dart';
import 'package:job_finder_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _Login extends Mock implements LoginUseCase {}

class _Register extends Mock implements RegisterUseCase {}

class _Restore extends Mock implements RestoreSessionUseCase {}

class _Logout extends Mock implements LogoutUseCase {}

const _candidate = User(id: 1, username: 'ali', role: UserRole.candidate);
const _admin = User(id: 9, username: 'admin', role: UserRole.admin);

void main() {
  late _Login login;
  late _Register register;
  late _Restore restore;
  late _Logout logout;

  setUp(() {
    login = _Login();
    register = _Register();
    restore = _Restore();
    logout = _Logout();
    when(() => logout()).thenAnswer((_) async {});
  });

  AuthBloc build() => AuthBloc(login: login, register: register, restoreSession: restore, logout: logout);

  blocTest<AuthBloc, AuthState>(
    'started without session -> unauthenticated',
    setUp: () => when(() => restore()).thenAnswer((_) async => null),
    build: build,
    act: (b) => b.add(const AuthEvent.started()),
    expect: () => [const AuthState(status: AuthStatus.unauthenticated)],
  );

  blocTest<AuthBloc, AuthState>(
    'started with session -> authenticated',
    setUp: () => when(() => restore()).thenAnswer((_) async => _candidate),
    build: build,
    act: (b) => b.add(const AuthEvent.started()),
    expect: () => [const AuthState(status: AuthStatus.authenticated, user: _candidate)],
  );

  blocTest<AuthBloc, AuthState>(
    'login success',
    setUp: () => when(() => login(username: 'ali', password: 'secret1')).thenAnswer((_) async => _candidate),
    build: build,
    act: (b) => b.add(const AuthEvent.loginRequested(username: 'ali', password: 'secret1')),
    expect: () => [
      const AuthState(status: AuthStatus.authenticating),
      const AuthState(status: AuthStatus.authenticated, user: _candidate),
    ],
  );

  blocTest<AuthBloc, AuthState>(
    'login failure exposes message',
    setUp: () => when(() => login(username: any(named: 'username'), password: any(named: 'password')))
        .thenThrow(const Failure('Username yoki parol noto\'g\'ri', statusCode: 401)),
    build: build,
    act: (b) => b.add(const AuthEvent.loginRequested(username: 'ali', password: 'bad-pass')),
    expect: () => [
      const AuthState(status: AuthStatus.authenticating),
      const AuthState(status: AuthStatus.unauthenticated, error: 'Username yoki parol noto\'g\'ri'),
    ],
  );

  blocTest<AuthBloc, AuthState>(
    'register success',
    setUp: () => when(() => register(username: 'boss', password: 'secret1', role: UserRole.employer))
        .thenAnswer((_) async => const User(id: 2, username: 'boss', role: UserRole.employer)),
    build: build,
    act: (b) => b.add(const AuthEvent.registerRequested(username: 'boss', password: 'secret1', role: UserRole.employer)),
    expect: () => [
      const AuthState(status: AuthStatus.authenticating),
      const AuthState(status: AuthStatus.authenticated, user: User(id: 2, username: 'boss', role: UserRole.employer)),
    ],
  );

  blocTest<AuthBloc, AuthState>(
    'admin cannot use the mobile app',
    setUp: () => when(() => login(username: 'admin', password: 'admin12345')).thenAnswer((_) async => _admin),
    build: build,
    act: (b) => b.add(const AuthEvent.loginRequested(username: 'admin', password: 'admin12345')),
    verify: (_) => verify(() => logout()).called(1),
    expect: () => [
      const AuthState(status: AuthStatus.authenticating),
      isA<AuthState>()
          .having((s) => s.status, 'status', AuthStatus.unauthenticated)
          .having((s) => s.error, 'error', contains('web panel')),
    ],
  );

  blocTest<AuthBloc, AuthState>(
    'logout and session expiry both reset state',
    build: build,
    seed: () => const AuthState(status: AuthStatus.authenticated, user: _candidate),
    act: (b) => b.add(const AuthEvent.sessionExpired()),
    expect: () => [const AuthState(status: AuthStatus.unauthenticated)],
    verify: (_) => verify(() => logout()).called(1),
  );
}
