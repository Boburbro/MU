import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../shared/widgets/company_logo.dart';
import '../../../../shared/widgets/empty_view.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../domain/entities/application.dart';
import '../bloc/applications_bloc.dart';
import '../widgets/status_timeline.dart';

class ApplicationsPage extends StatelessWidget {
  const ApplicationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arizalarim')),
      body: BlocBuilder<ApplicationsBloc, ApplicationsState>(
        builder: (context, state) {
          if (state.status == ApplicationsStatus.loading && state.items.isEmpty) return const LoadingView();
          if (state.status == ApplicationsStatus.failure && state.items.isEmpty) {
            return ErrorView(
              message: state.error ?? 'Xatolik',
              onRetry: () => context.read<ApplicationsBloc>().add(const ApplicationsEvent.refreshed()),
            );
          }
          if (state.items.isEmpty) {
            return const EmptyView(
              icon: Icons.assignment_outlined,
              message: 'Siz hali ariza yubormagansiz.',
            );
          }
          return RefreshIndicator(
            onRefresh: () async => context.read<ApplicationsBloc>().add(const ApplicationsEvent.refreshed()),
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, i) => _ApplicationCard(application: state.items[i]),
            ),
          );
        },
      ),
    );
  }
}

class _ApplicationCard extends StatelessWidget {
  const _ApplicationCard({required this.application});
  final Application application;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => context.push('/job/${application.jobId}'),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CompanyLogo(name: application.companyName, size: 44),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(application.jobTitle, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                        Text(
                          application.companyName,
                          style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    Formatters.timeAgo(application.createdAt),
                    style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              StatusTimeline(status: application.status),
            ],
          ),
        ),
      ),
    );
  }
}
