import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_button.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/snackbars.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../domain/entities/candidate_profile.dart';
import '../../domain/usecases/profile_usecases.dart';
import '../bloc/profile_bloc.dart';
import '../widgets/cv_card.dart';
import '../widgets/skills_editor.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        actions: [
          IconButton(
            tooltip: 'Chiqish',
            onPressed: () => context.read<AuthBloc>().add(const AuthEvent.logoutRequested()),
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listenWhen: (p, c) => (p.message != c.message && c.message != null) || (p.error != c.error && c.error != null),
        listener: (context, state) => showAppSnack(context, state.message ?? state.error!),
        builder: (context, state) {
          if (state.profile == null) {
            return state.status == ProfileStatus.failure
                ? ErrorView(
                    message: state.error ?? 'Xatolik',
                    onRetry: () => context.read<ProfileBloc>().add(const ProfileEvent.started()),
                  )
                : const LoadingView();
          }
          return _ProfileForm(profile: state.profile!, saving: state.status == ProfileStatus.saving);
        },
      ),
    );
  }
}

class _ProfileForm extends StatefulWidget {
  const _ProfileForm({required this.profile, required this.saving});

  final CandidateProfile profile;
  final bool saving;

  @override
  State<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends State<_ProfileForm> {
  late final _name = TextEditingController(text: widget.profile.fullName);
  late final _city = TextEditingController(text: widget.profile.city);
  late final _about = TextEditingController(text: widget.profile.about);
  late List<String> _skills = widget.profile.skills;

  @override
  void dispose() {
    _name.dispose();
    _city.dispose();
    _about.dispose();
    super.dispose();
  }

  Future<void> _pickCv() async {
    final bloc = context.read<ProfileBloc>();
    final file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: UploadCvUseCase.allowedExtensions,
    );
    if (file == null || file.path == null) return;
    bloc.add(ProfileEvent.cvSelected(path: file.path!, filename: file.name));
  }

  void _save() {
    context.read<ProfileBloc>().add(
      ProfileEvent.saved(
        widget.profile.copyWith(
          fullName: _name.text,
          city: _city.text,
          about: _about.text,
          skills: _skills,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final username = context.select((AuthBloc b) => b.state.user?.username ?? '');
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('@$username', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 16),
        AppTextField(controller: _name, label: 'To\'liq ism', icon: Icons.badge_outlined),
        const SizedBox(height: 12),
        AppTextField(controller: _city, label: 'Shahar', icon: Icons.place_outlined),
        const SizedBox(height: 12),
        AppTextField(controller: _about, label: 'O\'zingiz haqingizda', maxLines: 4),
        const SizedBox(height: 16),
        SkillsEditor(skills: _skills, onChanged: (s) => setState(() => _skills = s)),
        const SizedBox(height: 16),
        CvCard(fileName: widget.profile.cvFileName, uploading: widget.saving, onPick: _pickCv),
        const SizedBox(height: 24),
        LoadingButton(label: 'Saqlash', onPressed: _save, loading: widget.saving),
      ],
    );
  }
}
