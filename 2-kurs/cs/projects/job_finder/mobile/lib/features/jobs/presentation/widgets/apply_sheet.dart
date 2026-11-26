import 'package:material_ui/material_ui.dart';

/// Ariza yuborishdan oldin ixtiyoriy xat (cover letter). `null` = bekor qilindi.
Future<String?> showApplySheet(BuildContext context) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => const _ApplySheet(),
  );
}

class _ApplySheet extends StatefulWidget {
  const _ApplySheet();

  @override
  State<_ApplySheet> createState() => _ApplySheetState();
}

class _ApplySheetState extends State<_ApplySheet> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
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
          Text('Ariza yuborish', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 6),
          const Text('Ish beruvchiga qisqa xat yozishingiz mumkin (ixtiyoriy).'),
          const SizedBox(height: 14),
          TextField(
            controller: _controller,
            maxLines: 4,
            maxLength: 4000,
            decoration: const InputDecoration(hintText: 'O\'zingiz haqingizda qisqacha...'),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => Navigator.pop(context, _controller.text),
            child: const Text('Yuborish'),
          ),
        ],
      ),
    );
  }
}
