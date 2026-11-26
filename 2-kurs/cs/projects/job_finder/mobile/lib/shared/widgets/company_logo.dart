import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';

/// Logotip yo'q bo'lgani uchun kompaniya nomining bosh harfi ko'rsatiladi.
class CompanyLogo extends StatelessWidget {
  const CompanyLogo({super.key, required this.name, this.size = 48});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final letter = name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase();
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.primaryTint,
        borderRadius: BorderRadius.circular(size / 3),
      ),
      child: Text(
        letter,
        style: TextStyle(
          color: AppColors.primaryDark,
          fontWeight: FontWeight.w800,
          fontSize: size * 0.42,
        ),
      ),
    );
  }
}
