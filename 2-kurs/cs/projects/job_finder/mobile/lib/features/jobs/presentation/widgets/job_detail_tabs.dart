import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/job.dart';

/// Description | Requirements | About company segmentlari.
class JobDetailTabs extends StatefulWidget {
  const JobDetailTabs({super.key, required this.job});
  final Job job;

  @override
  State<JobDetailTabs> createState() => _JobDetailTabsState();
}

class _JobDetailTabsState extends State<JobDetailTabs> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final job = widget.job;
    final body = switch (_index) {
      0 => job.description,
      1 => job.requirements.isEmpty ? 'Talablar ko\'rsatilmagan.' : job.requirements,
      _ => '${job.companyName}${job.city.isEmpty ? '' : '\nManzil: ${job.city}'}',
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SegmentedButton<int>(
          showSelectedIcon: false,
          style: SegmentedButton.styleFrom(selectedBackgroundColor: AppColors.primaryTint),
          segments: const [
            ButtonSegment(value: 0, label: Text('Tavsif')),
            ButtonSegment(value: 1, label: Text('Talablar')),
            ButtonSegment(value: 2, label: Text('Kompaniya')),
          ],
          selected: {_index},
          onSelectionChanged: (s) => setState(() => _index = s.first),
        ),
        const SizedBox(height: 16),
        Text(body, style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5)),
      ],
    );
  }
}
