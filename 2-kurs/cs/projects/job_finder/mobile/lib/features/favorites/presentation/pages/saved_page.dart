import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../shared/widgets/empty_view.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../jobs/presentation/widgets/job_card.dart';
import '../bloc/favorites_bloc.dart';

class SavedPage extends StatelessWidget {
  const SavedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saqlanganlar')),
      body: BlocBuilder<FavoritesBloc, FavoritesState>(
        builder: (context, state) {
          if (state.status == FavoritesStatus.loading && state.items.isEmpty) return const LoadingView();
          if (state.status == FavoritesStatus.failure && state.items.isEmpty) {
            return ErrorView(
              message: state.error ?? 'Xatolik',
              onRetry: () => context.read<FavoritesBloc>().add(const FavoritesEvent.started()),
            );
          }
          if (state.items.isEmpty) {
            return const EmptyView(
              icon: Icons.bookmark_border_rounded,
              message: 'Hali saqlangan vakansiya yo\'q.\nYoqqanlarini xatcho\'pga qo\'shing.',
            );
          }
          return RefreshIndicator(
            onRefresh: () async => context.read<FavoritesBloc>().add(const FavoritesEvent.started()),
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final job = state.items[i];
                return JobCard(
                  job: job,
                  isFavorite: true,
                  onTap: () => context.push('/job/${job.id}'),
                  onToggleFavorite: () => context.read<FavoritesBloc>().add(FavoritesEvent.toggled(job)),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
