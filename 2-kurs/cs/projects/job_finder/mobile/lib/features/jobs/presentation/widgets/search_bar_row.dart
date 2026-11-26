import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';

/// Qidiruv maydoni + o'ng tomonda kvadrat qizil filtr tugmasi (dizayn hujjati bo'yicha).
class SearchBarRow extends StatelessWidget {
  const SearchBarRow({super.key, required this.onChanged, required this.onFilterTap});

  final ValueChanged<String> onChanged;
  final VoidCallback onFilterTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              decoration: const InputDecoration(
                hintText: 'Lavozim yoki kalit so\'z',
                prefixIcon: Icon(Icons.search_rounded),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Material(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: onFilterTap,
              child: const SizedBox(
                width: 52,
                height: 52,
                child: Icon(Icons.tune_rounded, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
