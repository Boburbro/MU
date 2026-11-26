import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class NavSpec {
  const NavSpec({required this.label, required this.icon, required this.selectedIcon});

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

/// Ikkala rol uchun umumiy pastki navigatsiya qobig'i.
class AppNavShell extends StatelessWidget {
  const AppNavShell({super.key, required this.navigationShell, required this.destinations});

  final StatefulNavigationShell navigationShell;
  final List<NavSpec> destinations;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (i) => navigationShell.goBranch(i, initialLocation: i == navigationShell.currentIndex),
        destinations: [
          for (final d in destinations)
            NavigationDestination(icon: Icon(d.icon), selectedIcon: Icon(d.selectedIcon), label: d.label),
        ],
      ),
    );
  }
}

const candidateDestinations = [
  NavSpec(label: 'Bosh sahifa', icon: Icons.home_outlined, selectedIcon: Icons.home_rounded),
  NavSpec(label: 'Saqlangan', icon: Icons.bookmark_border_rounded, selectedIcon: Icons.bookmark_rounded),
  NavSpec(label: 'Arizalar', icon: Icons.assignment_outlined, selectedIcon: Icons.assignment_rounded),
  NavSpec(label: 'Profil', icon: Icons.person_outline_rounded, selectedIcon: Icons.person_rounded),
];

const employerDestinations = [
  NavSpec(label: 'Vakansiyalar', icon: Icons.work_outline_rounded, selectedIcon: Icons.work_rounded),
  NavSpec(label: 'Kompaniya', icon: Icons.business_outlined, selectedIcon: Icons.business_rounded),
  NavSpec(label: 'Hisob', icon: Icons.person_outline_rounded, selectedIcon: Icons.person_rounded),
];
