import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../shared/widgets/empty_view.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../../shared/widgets/snackbars.dart';
import '../bloc/employer_applications_bloc.dart';
import '../widgets/application_tile.dart';

class EmployerApplicationsPage extends StatelessWidget {
  const EmployerApplicationsPage({super.key, required this.jobTitle});

  final String jobTitle;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(jobTitle.isEmpty ? 'Arizalar' : 'Arizalar · $jobTitle')),
      body: BlocConsumer<EmployerApplicationsBloc, EmployerApplicationsState>(
        listenWhen: (p, c) =>
            p.error != c.error && c.error != null && c.status == EmployerApplicationsStatus.success,
        listener: (context, state) => showAppSnack(context, state.error!),
        builder: (context, state) {
          if (state.status == EmployerApplicationsStatus.loading && state.items.isEmpty) {
            return const LoadingView();
          }
          if (state.status == EmployerApplicationsStatus.failure) {
            return ErrorView(
              message: state.error ?? 'Xatolik',
              onRetry: () => context.read<EmployerApplicationsBloc>().add(const EmployerApplicationsEvent.started()),
            );
          }
          if (state.items.isEmpty) {
            return const EmptyView(icon: Icons.inbox_outlined, message: 'Hali ariza kelmagan.');
          }
          return RefreshIndicator(
            onRefresh: () async =>
                context.read<EmployerApplicationsBloc>().add(const EmployerApplicationsEvent.started()),
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final application = state.items[i];
                return ApplicationTile(
                  application: application,
                  onStatusSelected: (s) => context.read<EmployerApplicationsBloc>().add(
                    EmployerApplicationsEvent.statusChanged(application.id, s),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
