import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../shared/widgets/empty_view.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../../shared/widgets/snackbars.dart';
import '../../../jobs/domain/entities/job.dart';
import '../../../jobs/domain/entities/job_enums.dart';
import '../bloc/employer_jobs_bloc.dart';
import '../widgets/employer_job_tile.dart';

class EmployerJobsPage extends StatelessWidget {
  const EmployerJobsPage({super.key});

  void _onAction(BuildContext context, Job job, EmployerJobAction action) {
    switch (action) {
      case EmployerJobAction.edit:
        context.push('/e/jobs/${job.id}/edit', extra: job);
      case EmployerJobAction.applications:
        context.push('/e/jobs/${job.id}/applications', extra: job.title);
      case EmployerJobAction.toggleStatus:
        final next = job.status == JobStatus.open ? JobStatus.closed : JobStatus.open;
        context.read<EmployerJobsBloc>().add(EmployerJobsEvent.statusChanged(job.id, next));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vakansiyalarim')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/e/jobs/new'),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Vakansiya'),
      ),
      body: BlocConsumer<EmployerJobsBloc, EmployerJobsState>(
        listenWhen: (p, c) => p.error != c.error && c.error != null && c.status == EmployerJobsStatus.success,
        listener: (context, state) => showAppSnack(context, state.error!),
        builder: (context, state) {
          if (state.status == EmployerJobsStatus.loading && state.items.isEmpty) return const LoadingView();
          if (state.status == EmployerJobsStatus.failure) {
            return ErrorView(
              message: state.error ?? 'Xatolik',
              onRetry: () => context.read<EmployerJobsBloc>().add(const EmployerJobsEvent.started()),
            );
          }
          if (state.items.isEmpty) {
            return EmptyView(
              icon: Icons.work_outline_rounded,
              message: 'Hali vakansiya e\'lon qilmagansiz.',
              actionLabel: 'Vakansiya yaratish',
              onAction: () => context.push('/e/jobs/new'),
            );
          }
          return RefreshIndicator(
            onRefresh: () async => context.read<EmployerJobsBloc>().add(const EmployerJobsEvent.started()),
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
              itemCount: state.items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final job = state.items[i];
                return EmployerJobTile(
                  job: job,
                  onTap: () => context.push('/e/jobs/${job.id}/applications', extra: job.title),
                  onAction: (a) => _onAction(context, job, a),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
