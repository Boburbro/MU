import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../shared/widgets/company_logo.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_button.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../../shared/widgets/snackbars.dart';
import '../../../../shared/widgets/tag_chip.dart';
import '../../../applications/presentation/bloc/applications_bloc.dart';
import '../../../favorites/presentation/bloc/favorites_bloc.dart';
import '../../domain/entities/job.dart';
import '../bloc/job_details_bloc.dart';
import '../widgets/apply_sheet.dart';
import '../widgets/job_detail_tabs.dart';

class JobDetailsPage extends StatelessWidget {
  const JobDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<JobDetailsBloc, JobDetailsState>(
      listenWhen: (p, c) => p.message != c.message || p.error != c.error,
      listener: (context, state) {
        final msg = state.message ?? (state.status == JobDetailsStatus.ready ? state.error : null);
        if (msg != null) showAppSnack(context, msg);
        if (state.message != null) context.read<ApplicationsBloc>().add(const ApplicationsEvent.refreshed());
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(title: const Text('Vakansiya')),
          body: switch (state.status) {
            JobDetailsStatus.loading => const LoadingView(),
            JobDetailsStatus.failure => ErrorView(
              message: state.error ?? 'Xatolik',
              onRetry: () => context.read<JobDetailsBloc>().add(const JobDetailsEvent.started()),
            ),
            JobDetailsStatus.ready => _Body(job: state.job!),
          },
          bottomNavigationBar: state.job == null ? null : _ActionBar(job: state.job!, state: state),
        );
      },
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.job});
  final Job job;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Center(child: CompanyLogo(name: job.companyName, size: 72)),
        const SizedBox(height: 16),
        Text(
          job.title,
          textAlign: TextAlign.center,
          style: text.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        Text(
          job.city.isEmpty ? job.companyName : '${job.companyName} · ${job.city}',
          textAlign: TextAlign.center,
          style: text.bodyMedium?.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(height: 12),
        Text(
          Formatters.salary(job.salaryMin, job.salaryMax),
          textAlign: TextAlign.center,
          style: text.titleLarge?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          children: [TagChip(job.jobType.label), if (job.categoryName.isNotEmpty) TagChip(job.categoryName)],
        ),
        const SizedBox(height: 24),
        JobDetailTabs(job: job),
      ],
    );
  }
}

class _ActionBar extends StatelessWidget {
  const _ActionBar({required this.job, required this.state});

  final Job job;
  final JobDetailsState state;

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.select((FavoritesBloc b) => b.state.isFavorite(job.id));
    final appliedBefore = context.select((ApplicationsBloc b) => b.state.hasApplied(job.id));
    final hasApplied = state.applied || appliedBefore;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Row(
          children: [
            SizedBox.square(
              dimension: 52,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(52, 52)),
                onPressed: () => context.read<FavoritesBloc>().add(FavoritesEvent.toggled(job)),
                child: Icon(
                  isFavorite ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                  color: isFavorite ? AppColors.primary : null,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: LoadingButton(
                label: hasApplied ? 'Ariza yuborilgan ✓' : 'Ariza yuborish',
                loading: state.applying,
                onPressed: hasApplied
                    ? null
                    : () async {
                        final bloc = context.read<JobDetailsBloc>();
                        final letter = await showApplySheet(context);
                        if (letter != null) bloc.add(JobDetailsEvent.applyRequested(coverLetter: letter));
                      },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
