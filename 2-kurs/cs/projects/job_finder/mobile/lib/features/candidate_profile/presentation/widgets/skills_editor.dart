import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';

/// Ko'nikmalarni chip ko'rinishida qo'shish/o'chirish.
class SkillsEditor extends StatefulWidget {
  const SkillsEditor({super.key, required this.skills, required this.onChanged});

  final List<String> skills;
  final ValueChanged<List<String>> onChanged;

  @override
  State<SkillsEditor> createState() => _SkillsEditorState();
}

class _SkillsEditorState extends State<SkillsEditor> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _add() {
    final value = _controller.text.trim();
    if (value.isEmpty) return;
    widget.onChanged([...widget.skills, value]);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _controller,
          onSubmitted: (_) => _add(),
          decoration: InputDecoration(
            labelText: 'Ko\'nikma qo\'shish',
            suffixIcon: IconButton(onPressed: _add, icon: const Icon(Icons.add_circle_rounded, color: AppColors.primary)),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final s in widget.skills)
              InputChip(
                label: Text(s),
                onDeleted: () => widget.onChanged(widget.skills.where((e) => e != s).toList()),
              ),
          ],
        ),
      ],
    );
  }
}
