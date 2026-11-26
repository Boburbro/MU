import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/application_status.dart';

/// Ariza holatining bosqichma-bosqich ko'rinishi (Yuborildi → Ko'rib chiqilmoqda → Intervyu).
class StatusTimeline extends StatelessWidget {
  const StatusTimeline({super.key, required this.status});

  final ApplicationStatus status;

  static const steps = [ApplicationStatus.applied, ApplicationStatus.inReview, ApplicationStatus.interview];

  /// Joriy bosqich indeksi; rad etilganda `-1`.
  static int stepIndex(ApplicationStatus s) => steps.indexOf(s);

  @override
  Widget build(BuildContext context) {
    final rejected = status == ApplicationStatus.rejected;
    final current = stepIndex(status);
    final small = Theme.of(context).textTheme.labelSmall;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            for (var i = 0; i < steps.length; i++) ...[
              _Dot(active: !rejected && i <= current),
              if (i < steps.length - 1) Expanded(child: _Bar(active: !rejected && i < current)),
            ],
          ],
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [for (final s in steps) Text(s.label, style: small)],
        ),
        if (rejected) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.cancel_rounded, size: 18, color: AppColors.primaryDark),
              const SizedBox(width: 6),
              Text(
                ApplicationStatus.rejected.label,
                style: small?.copyWith(color: AppColors.primaryDark, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.active});
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? AppColors.primary : Colors.transparent,
        border: Border.all(color: active ? AppColors.primary : Theme.of(context).colorScheme.outline, width: 2),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({required this.active});
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 3,
      color: active ? AppColors.primary : Theme.of(context).colorScheme.outline,
    );
  }
}
