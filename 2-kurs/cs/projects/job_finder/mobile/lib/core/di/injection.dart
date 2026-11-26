import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/applications/applications_module.dart';
import '../../features/auth/auth_module.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/candidate_profile/profile_module.dart';
import '../../features/employer_applications/employer_applications_module.dart';
import '../../features/employer_company/company_module.dart';
import '../../features/employer_jobs/employer_jobs_module.dart';
import '../../features/favorites/favorites_module.dart';
import '../../features/jobs/jobs_module.dart';
import '../config/app_config.dart';
import '../network/dio_factory.dart';
import '../storage/token_storage.dart';

final getIt = GetIt.instance;

/// Barcha bog'liqliklarni ro'yxatdan o'tkazadi. Testlarda [baseUrl] va [tokenStorage] almashtiriladi.
void configureDependencies({String? baseUrl, TokenStorage? tokenStorage}) {
  getIt
    ..registerLazySingleton<TokenStorage>(() => tokenStorage ?? SecureTokenStorage())
    ..registerLazySingleton<Dio>(
      () => createDio(
        baseUrl: baseUrl ?? AppConfig.apiUrl,
        tokens: getIt(),
        onUnauthorized: () => getIt<AuthBloc>().add(const AuthEvent.sessionExpired()),
      ),
    );

  registerAuthModule(getIt);
  registerJobsModule(getIt);
  registerApplicationsModule(getIt);
  registerFavoritesModule(getIt);
  registerProfileModule(getIt);
  registerCompanyModule(getIt);
  registerEmployerJobsModule(getIt);
  registerEmployerApplicationsModule(getIt);
}
