import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../shared/widgets/company_logo.dart';
import '../bloc/auth_bloc.dart';

/// Ish beruvchi uchun oddiy hisob sahifasi (username + chiqish).
class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    final username = context.select((AuthBloc b) => b.state.user?.username ?? '');
    return Scaffold(
      appBar: AppBar(title: const Text('Hisob')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 16),
            CompanyLogo(name: username, size: 84),
            const SizedBox(height: 12),
            Text('@$username', style: Theme.of(context).textTheme.titleLarge),
            const Text('Ish beruvchi'),
            const Spacer(),
            OutlinedButton.icon(
              onPressed: () => context.read<AuthBloc>().add(const AuthEvent.logoutRequested()),
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Chiqish'),
            ),
          ],
        ),
      ),
    );
  }
}
