import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/loading_button.dart';
import '../../../../shared/widgets/loading_view.dart';
import '../../../../shared/widgets/snackbars.dart';
import '../../domain/entities/company.dart';
import '../bloc/company_bloc.dart';

class CompanyPage extends StatelessWidget {
  const CompanyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kompaniya')),
      body: BlocConsumer<CompanyBloc, CompanyState>(
        listenWhen: (p, c) => (p.message != c.message && c.message != null) || (p.error != c.error && c.error != null),
        listener: (context, state) => showAppSnack(context, state.message ?? state.error!),
        builder: (context, state) {
          if (state.status == CompanyStatus.failure) {
            return ErrorView(
              message: state.error ?? 'Xatolik',
              onRetry: () => context.read<CompanyBloc>().add(const CompanyEvent.started()),
            );
          }
          if (state.status == CompanyStatus.initial || state.status == CompanyStatus.loading) {
            return const LoadingView();
          }
          return _CompanyForm(company: state.company, saving: state.status == CompanyStatus.saving);
        },
      ),
    );
  }
}

class _CompanyForm extends StatefulWidget {
  const _CompanyForm({required this.company, required this.saving});

  final Company? company;
  final bool saving;

  @override
  State<_CompanyForm> createState() => _CompanyFormState();
}

class _CompanyFormState extends State<_CompanyForm> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.company?.name);
  late final _description = TextEditingController(text: widget.company?.description);
  late final _city = TextEditingController(text: widget.company?.city);
  late final _website = TextEditingController(text: widget.company?.website);

  @override
  void dispose() {
    for (final c in [_name, _description, _city, _website]) {
      c.dispose();
    }
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    context.read<CompanyBloc>().add(
      CompanyEvent.saved(
        name: _name.text,
        description: _description.text,
        city: _city.text,
        website: _website.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (widget.company == null)
            const Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: Text('Vakansiya e\'lon qilishdan oldin kompaniya profilini to\'ldiring.'),
            ),
          AppTextField(
            controller: _name,
            label: 'Kompaniya nomi',
            icon: Icons.business_rounded,
            validator: (v) => Validators.minLength(v, 2, message: 'Kamida 2 ta belgi'),
          ),
          const SizedBox(height: 12),
          AppTextField(controller: _city, label: 'Shahar', icon: Icons.place_outlined),
          const SizedBox(height: 12),
          AppTextField(controller: _website, label: 'Veb-sayt', icon: Icons.link_rounded, keyboardType: TextInputType.url),
          const SizedBox(height: 12),
          AppTextField(controller: _description, label: 'Kompaniya haqida', maxLines: 5),
          const SizedBox(height: 24),
          LoadingButton(label: 'Saqlash', onPressed: _save, loading: widget.saving),
        ],
      ),
    );
  }
}
