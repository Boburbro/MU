import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/loading_button.dart';
import '../../../../shared/widgets/snackbars.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/auth_scaffold.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _username = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthBloc>().add(
      AuthEvent.loginRequested(username: _username.text, password: _password.text),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listenWhen: (p, c) => p.error != c.error && c.error != null,
      listener: (context, state) => showAppSnack(context, state.error!),
      builder: (context, state) {
        return AuthScaffold(
          title: 'Xush kelibsiz',
          subtitle: 'Hisobingizga kiring va ish izlashni boshlang',
          child: Form(
            key: _formKey,
            child: Column(
              children: [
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
                  label: 'Kirish',
                  onPressed: _submit,
                  loading: state.status == AuthStatus.authenticating,
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => context.go('/register'),
                  child: const Text('Hisobingiz yo\'qmi? Ro\'yxatdan o\'ting'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
