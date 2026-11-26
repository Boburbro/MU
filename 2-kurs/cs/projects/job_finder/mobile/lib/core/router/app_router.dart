import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/applications/presentation/pages/applications_page.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/pages/account_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/candidate_profile/presentation/pages/profile_page.dart';
import '../../features/employer_applications/presentation/bloc/employer_applications_bloc.dart';
import '../../features/employer_applications/presentation/pages/employer_applications_page.dart';
import '../../features/employer_company/presentation/pages/company_page.dart';
import '../../features/employer_jobs/presentation/pages/employer_jobs_page.dart';
import '../../features/employer_jobs/presentation/pages/job_form_page.dart';
import '../../features/favorites/presentation/pages/saved_page.dart';
import '../../features/jobs/domain/entities/job.dart';
import '../../features/jobs/presentation/bloc/job_details_bloc.dart';
import '../../features/jobs/presentation/pages/home_page.dart';
import '../../features/jobs/presentation/pages/job_details_page.dart';
import '../di/injection.dart';
import '../shell/app_nav_shell.dart';
import '../shell/candidate_scope.dart';
import '../shell/employer_scope.dart';
import '../shell/splash_page.dart';
import 'go_router_refresh_stream.dart';
import 'redirect.dart';

GoRouter createRouter(AuthBloc auth) {
  return GoRouter(
    initialLocation: Routes.splash,
    refreshListenable: GoRouterRefreshStream(auth.stream),
    redirect: (context, state) => appRedirect(auth: auth.state, location: state.matchedLocation),
    routes: [
      GoRoute(path: Routes.splash, builder: (_, _) => const SplashPage()),
      GoRoute(path: Routes.login, builder: (_, _) => const LoginPage()),
      GoRoute(path: Routes.register, builder: (_, _) => const RegisterPage()),
      _candidateRoutes(),
      _employerRoutes(),
    ],
  );
}

ShellRoute _candidateRoutes() {
  return ShellRoute(
    builder: (_, _, child) => CandidateScope(child: child),
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AppNavShell(navigationShell: shell, destinations: candidateDestinations),
        branches: [
          StatefulShellBranch(routes: [GoRoute(path: Routes.home, builder: (_, _) => const HomePage())]),
          StatefulShellBranch(routes: [GoRoute(path: '/saved', builder: (_, _) => const SavedPage())]),
          StatefulShellBranch(routes: [GoRoute(path: '/applications', builder: (_, _) => const ApplicationsPage())]),
          StatefulShellBranch(routes: [GoRoute(path: '/profile', builder: (_, _) => const ProfilePage())]),
        ],
      ),
      GoRoute(
        path: '/job/:id',
        builder: (_, state) => BlocProvider(
          create: (_) => getIt<JobDetailsBloc>(param1: int.parse(state.pathParameters['id']!))
            ..add(const JobDetailsEvent.started()),
          child: const JobDetailsPage(),
        ),
      ),
    ],
  );
}

ShellRoute _employerRoutes() {
  return ShellRoute(
    builder: (_, _, child) => EmployerScope(child: child),
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AppNavShell(navigationShell: shell, destinations: employerDestinations),
        branches: [
          StatefulShellBranch(routes: [GoRoute(path: Routes.employerHome, builder: (_, _) => const EmployerJobsPage())]),
          StatefulShellBranch(routes: [GoRoute(path: '/e/company', builder: (_, _) => const CompanyPage())]),
          StatefulShellBranch(routes: [GoRoute(path: '/e/account', builder: (_, _) => const AccountPage())]),
        ],
      ),
      GoRoute(path: '/e/jobs/new', builder: (_, _) => const JobFormPage()),
      GoRoute(
        path: '/e/jobs/:id/edit',
        builder: (_, state) => JobFormPage(initial: state.extra as Job?),
      ),
      GoRoute(
        path: '/e/jobs/:id/applications',
        builder: (_, state) => BlocProvider(
          create: (_) => getIt<EmployerApplicationsBloc>(param1: int.parse(state.pathParameters['id']!))
            ..add(const EmployerApplicationsEvent.started()),
          child: EmployerApplicationsPage(jobTitle: state.extra as String? ?? ''),
        ),
      ),
    ],
  );
}
