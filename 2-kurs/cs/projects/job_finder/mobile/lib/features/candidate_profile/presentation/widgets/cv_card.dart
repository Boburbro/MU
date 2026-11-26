import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';

class CvCard extends StatelessWidget {
  const CvCard({super.key, required this.fileName, required this.uploading, required this.onPick});

  final String? fileName;
  final bool uploading;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            const Icon(Icons.description_rounded, color: AppColors.primary, size: 32),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Rezyume (CV)', style: Theme.of(context).textTheme.titleSmall),
                  Text(
                    fileName ?? 'Yuklanmagan · PDF, DOC, DOCX',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            OutlinedButton(
              onPressed: uploading ? null : onPick,
              style: OutlinedButton.styleFrom(minimumSize: const Size(96, 44)),
              child: Text(fileName == null ? 'Yuklash' : 'Almashtirish'),
            ),
          ],
        ),
      ),
    );
  }
}
