import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/employer_company/presentation/bloc/company_bloc.dart';
import '../../features/employer_jobs/presentation/bloc/employer_jobs_bloc.dart';
import '../../features/jobs/presentation/bloc/categories_cubit.dart';
import '../di/injection.dart';

/// Ish beruvchi ekranlari uchun umumiy Bloc'lar.
class EmployerScope extends StatelessWidget {
  const EmployerScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<CompanyBloc>()..add(const CompanyEvent.started())),
        BlocProvider(create: (_) => getIt<EmployerJobsBloc>()..add(const EmployerJobsEvent.started())),
        BlocProvider(create: (_) => getIt<CategoriesCubit>()..load()),
      ],
      child: child,
    );
  }
}
