import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/loading_button.dart';
import '../../../../shared/widgets/snackbars.dart';
import '../../domain/entities/user.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/role_selector.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _username = TextEditingController();
  final _password = TextEditingController();
  UserRole _role = UserRole.candidate;

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthBloc>().add(
      AuthEvent.registerRequested(
        username: _username.text,
        password: _password.text,
        role: _role,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listenWhen: (p, c) => p.error != c.error && c.error != null,
      listener: (context, state) => showAppSnack(context, state.error!),
      builder: (context, state) {
        return AuthScaffold(
          title: 'Hisob yaratish',
          subtitle: 'Faqat username va parol kerak',
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                RoleSelector(value: _role, onChanged: (r) => setState(() => _role = r)),
                const SizedBox(height: 18),
                AppTextField(
                  controller: _username,
                  label: 'Username',
                  icon: Icons.person_outline_rounded,
                  validator: Validators.username,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 14),
                AppTextField(
                  controller: _password,
                  label: 'Parol',
                  icon: Icons.lock_outline_rounded,
                  obscure: true,
                  validator: Validators.password,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submit(),
                ),
                const SizedBox(height: 24),
                LoadingButton(
                  label: 'Ro\'yxatdan o\'tish',
                  onPressed: _submit,
                  loading: state.status == AuthStatus.authenticating,
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => context.go('/login'),
                  child: const Text('Hisobingiz bormi? Kirish'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
