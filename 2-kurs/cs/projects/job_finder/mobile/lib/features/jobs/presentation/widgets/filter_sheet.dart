import 'package:material_ui/material_ui.dart';

import '../../domain/entities/job_enums.dart';
import '../../domain/entities/job_search_params.dart';

class JobFilters {
  const JobFilters({this.city = '', this.jobType, this.salaryMin});

  final String city;
  final JobType? jobType;
  final int? salaryMin;
}

Future<JobFilters?> showJobFilterSheet(BuildContext context, JobSearchParams current) {
  return showModalBottomSheet<JobFilters>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _FilterSheet(current: current),
  );
}

class _FilterSheet extends StatefulWidget {
  const _FilterSheet({required this.current});
  final JobSearchParams current;

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late final _city = TextEditingController(text: widget.current.city);
  late final _salary = TextEditingController(text: widget.current.salaryMin?.toString() ?? '');
  late JobType? _type = widget.current.jobType;

  @override
  void dispose() {
    _city.dispose();
    _salary.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, MediaQuery.viewInsetsOf(context).bottom + 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Filtrlar', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            children: [
              for (final t in JobType.values)
                ChoiceChip(
                  label: Text(t.label),
                  selected: _type == t,
                  onSelected: (s) => setState(() => _type = s ? t : null),
                ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(controller: _city, decoration: const InputDecoration(labelText: 'Shahar')),
          const SizedBox(height: 12),
          TextField(
            controller: _salary,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Minimal maosh (\$)'),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context, const JobFilters()),
                  child: const Text('Tozalash'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: () => Navigator.pop(
                    context,
                    JobFilters(
                      city: _city.text.trim(),
                      jobType: _type,
                      salaryMin: int.tryParse(_salary.text.trim()),
                    ),
                  ),
                  child: const Text('Qo\'llash'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
