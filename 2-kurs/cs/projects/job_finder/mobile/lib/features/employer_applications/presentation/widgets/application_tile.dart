import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../shared/widgets/company_logo.dart';
import '../../../applications/domain/entities/application.dart';
import '../../../applications/domain/entities/application_status.dart';
import '../../../applications/presentation/widgets/status_timeline.dart';

class ApplicationTile extends StatelessWidget {
  const ApplicationTile({super.key, required this.application, required this.onStatusSelected});

  final Application application;
  final ValueChanged<ApplicationStatus> onStatusSelected;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CompanyLogo(name: application.candidateUsername, size: 44),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('@${application.candidateUsername}', style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                      Text(
                        Formatters.timeAgo(application.createdAt),
                        style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<ApplicationStatus>(
                  tooltip: 'Holatni o\'zgartirish',
                  onSelected: onStatusSelected,
                  icon: const Icon(Icons.more_vert_rounded),
                  itemBuilder: (_) => [
                    for (final s in ApplicationStatus.values)
                      CheckedPopupMenuItem(value: s, checked: s == application.status, child: Text(s.label)),
                  ],
                ),
              ],
            ),
            if (application.coverLetter.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(application.coverLetter, style: text.bodyMedium),
            ],
            const SizedBox(height: 14),
            StatusTimeline(status: application.status),
          ],
        ),
      ),
    );
  }
}
