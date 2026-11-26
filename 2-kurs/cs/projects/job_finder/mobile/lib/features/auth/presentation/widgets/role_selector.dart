import 'package:material_ui/material_ui.dart';

import '../../domain/entities/user.dart';

class RoleSelector extends StatelessWidget {
  const RoleSelector({super.key, required this.value, required this.onChanged});

  final UserRole value;
  final ValueChanged<UserRole> onChanged;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<UserRole>(
      showSelectedIcon: false,
      segments: const [
        ButtonSegment(
          value: UserRole.candidate,
          icon: Icon(Icons.person_search_rounded),
          label: Text('Ish izlayman'),
        ),
        ButtonSegment(
          value: UserRole.employer,
          icon: Icon(Icons.business_center_rounded),
          label: Text('Ishchi izlayman'),
        ),
      ],
      selected: {value},
      onSelectionChanged: (s) => onChanged(s.first),
    );
  }
}
