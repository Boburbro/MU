import '../../features/auth/domain/entities/user.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';

class Routes {
  const Routes._();

  static const splash = '/splash';
  static const login = '/login';
  static const register = '/register';
  static const home = '/home';
  static const employerHome = '/e/jobs';
}

/// Autentifikatsiya holati va rolga qarab yo'naltirish. `null` = joyida qolish.
String? appRedirect({required AuthState auth, required String location}) {
  final onAuthPage = location == Routes.login || location == Routes.register;
  switch (auth.status) {
    case AuthStatus.unknown:
      return location == Routes.splash ? null : Routes.splash;
    case AuthStatus.unauthenticated:
    case AuthStatus.authenticating:
      return onAuthPage ? null : Routes.login;
    case AuthStatus.authenticated:
      final isEmployer = auth.user?.role == UserRole.employer;
      final inEmployerArea = location.startsWith('/e/');
      if (isEmployer) return inEmployerArea ? null : Routes.employerHome;
      if (inEmployerArea || onAuthPage || location == Routes.splash) return Routes.home;
      return null;
  }
}
