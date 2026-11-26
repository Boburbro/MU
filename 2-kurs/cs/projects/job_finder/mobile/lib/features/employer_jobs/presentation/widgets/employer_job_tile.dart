import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../shared/widgets/tag_chip.dart';
import '../../../jobs/domain/entities/job.dart';
import '../../../jobs/domain/entities/job_enums.dart';

enum EmployerJobAction { edit, applications, toggleStatus }

class EmployerJobTile extends StatelessWidget {
  const EmployerJobTile({super.key, required this.job, required this.onAction, this.onTap});

  final Job job;
  final ValueChanged<EmployerJobAction> onAction;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final isOpen = job.status == JobStatus.open;
    final isHidden = job.status == JobStatus.hidden;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 4, 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(job.title, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text(
                      Formatters.salary(job.salaryMin, job.salaryMax),
                      style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        TagChip(
                          job.status.label,
                          color: isOpen ? const Color(0xFF047857) : AppColors.primaryDark,
                          background: isOpen ? const Color(0xFFD1FAE5) : AppColors.primaryTint,
                        ),
                        TagChip(job.jobType.label),
                      ],
                    ),
                  ],
                ),
              ),
              PopupMenuButton<EmployerJobAction>(
                onSelected: onAction,
                itemBuilder: (_) => [
                  const PopupMenuItem(value: EmployerJobAction.applications, child: Text('Arizalar')),
                  const PopupMenuItem(value: EmployerJobAction.edit, child: Text('Tahrirlash')),
                  if (!isHidden)
                    PopupMenuItem(
                      value: EmployerJobAction.toggleStatus,
                      child: Text(isOpen ? 'Yopish' : 'Qayta ochish'),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
