import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:job_finder_app/core/di/injection.dart';
import 'package:job_finder_app/features/applications/presentation/bloc/applications_bloc.dart';
import 'package:job_finder_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:job_finder_app/features/candidate_profile/presentation/bloc/profile_bloc.dart';
import 'package:job_finder_app/features/employer_applications/presentation/bloc/employer_applications_bloc.dart';
import 'package:job_finder_app/features/employer_company/presentation/bloc/company_bloc.dart';
import 'package:job_finder_app/features/employer_jobs/presentation/bloc/employer_jobs_bloc.dart';
import 'package:job_finder_app/features/favorites/presentation/bloc/favorites_bloc.dart';
import 'package:job_finder_app/features/jobs/presentation/bloc/categories_cubit.dart';
import 'package:job_finder_app/features/jobs/presentation/bloc/job_details_bloc.dart';
import 'package:job_finder_app/features/jobs/presentation/bloc/jobs_bloc.dart';

import '../helpers/fake_token_storage.dart';

void main() {
  setUp(() async {
    await GetIt.instance.reset();
    configureDependencies(baseUrl: 'http://localhost:8000/api/v1', tokenStorage: FakeTokenStorage());
  });

  tearDown(() => GetIt.instance.reset());

  test('every bloc resolves with its whole dependency graph', () {
    expect(getIt<AuthBloc>(), same(getIt<AuthBloc>()), reason: 'sessiya yagona bo\'lishi kerak');
    expect(getIt<JobsBloc>(), isNot(same(getIt<JobsBloc>())));
    expect(getIt<FavoritesBloc>(), isA<FavoritesBloc>());
    expect(getIt<ApplicationsBloc>(), isA<ApplicationsBloc>());
    expect(getIt<ProfileBloc>(), isA<ProfileBloc>());
    expect(getIt<CompanyBloc>(), isA<CompanyBloc>());
    expect(getIt<EmployerJobsBloc>(), isA<EmployerJobsBloc>());
    expect(getIt<CategoriesCubit>(), isA<CategoriesCubit>());
    expect(getIt<JobDetailsBloc>(param1: 5).jobId, 5);
    expect(getIt<EmployerApplicationsBloc>(param1: 8).jobId, 8);
  });
}
