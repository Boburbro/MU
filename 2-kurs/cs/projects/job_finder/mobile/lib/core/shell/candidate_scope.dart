import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/applications/presentation/bloc/applications_bloc.dart';
import '../../features/candidate_profile/presentation/bloc/profile_bloc.dart';
import '../../features/favorites/presentation/bloc/favorites_bloc.dart';
import '../../features/jobs/presentation/bloc/jobs_bloc.dart';
import '../di/injection.dart';

/// Nomzod ekranlari uchun umumiy Bloc'lar (tab almashganda holat saqlanadi).
class CandidateScope extends StatelessWidget {
  const CandidateScope({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<JobsBloc>()..add(const JobsEvent.started())),
        BlocProvider(create: (_) => getIt<FavoritesBloc>()..add(const FavoritesEvent.started())),
        BlocProvider(create: (_) => getIt<ApplicationsBloc>()..add(const ApplicationsEvent.started())),
        BlocProvider(create: (_) => getIt<ProfileBloc>()..add(const ProfileEvent.started())),
      ],
      child: child,
    );
  }
}
