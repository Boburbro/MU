import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/core/router/redirect.dart';
import 'package:job_finder_app/features/auth/domain/entities/user.dart';
import 'package:job_finder_app/features/auth/presentation/bloc/auth_bloc.dart';

AuthState _authed(UserRole role) => AuthState(
  status: AuthStatus.authenticated,
  user: User(id: 1, username: 'x', role: role),
);

void main() {
  test('unknown -> splash', () {
    expect(appRedirect(auth: const AuthState(), location: '/home'), Routes.splash);
    expect(appRedirect(auth: const AuthState(), location: Routes.splash), isNull);
  });

  test('unauthenticated can only see login/register', () {
    const auth = AuthState(status: AuthStatus.unauthenticated);
    expect(appRedirect(auth: auth, location: '/home'), Routes.login);
    expect(appRedirect(auth: auth, location: Routes.login), isNull);
    expect(appRedirect(auth: auth, location: Routes.register), isNull);
  });

  test('authenticating stays on auth page', () {
    const auth = AuthState(status: AuthStatus.authenticating);
    expect(appRedirect(auth: auth, location: Routes.register), isNull);
  });

  test('candidate is sent home and kept out of employer area', () {
    final auth = _authed(UserRole.candidate);
    expect(appRedirect(auth: auth, location: Routes.login), Routes.home);
    expect(appRedirect(auth: auth, location: Routes.splash), Routes.home);
    expect(appRedirect(auth: auth, location: '/e/jobs'), Routes.home);
    expect(appRedirect(auth: auth, location: '/saved'), isNull);
    expect(appRedirect(auth: auth, location: '/job/5'), isNull);
  });

  test('employer lives in /e/ area', () {
    final auth = _authed(UserRole.employer);
    expect(appRedirect(auth: auth, location: Routes.login), Routes.employerHome);
    expect(appRedirect(auth: auth, location: '/home'), Routes.employerHome);
    expect(appRedirect(auth: auth, location: '/e/company'), isNull);
    expect(appRedirect(auth: auth, location: '/e/jobs/3/applications'), isNull);
  });
}
