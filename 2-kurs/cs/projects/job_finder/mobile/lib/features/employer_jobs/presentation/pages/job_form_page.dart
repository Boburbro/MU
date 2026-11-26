import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/loading_button.dart';
import '../../../../shared/widgets/snackbars.dart';
import '../../../jobs/domain/entities/job.dart';
import '../../../jobs/domain/entities/job_enums.dart';
import '../../../jobs/presentation/bloc/categories_cubit.dart';
import '../../domain/entities/job_draft.dart';
import '../bloc/employer_jobs_bloc.dart';

/// Yangi vakansiya yaratish yoki mavjudini tahrirlash ([initial] berilsa).
class JobFormPage extends StatefulWidget {
  const JobFormPage({super.key, this.initial});

  final Job? initial;

  @override
  State<JobFormPage> createState() => _JobFormPageState();
}

class _JobFormPageState extends State<JobFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.initial?.title);
  late final _description = TextEditingController(text: widget.initial?.description);
  late final _requirements = TextEditingController(text: widget.initial?.requirements);
  late final _city = TextEditingController(text: widget.initial?.city);
  late final _salaryMin = TextEditingController(text: widget.initial?.salaryMin?.toString());
  late final _salaryMax = TextEditingController(text: widget.initial?.salaryMax?.toString());
  late JobType _type = widget.initial?.jobType ?? JobType.fullTime;
  late int? _categoryId = widget.initial?.categoryId;

  bool get _isEdit => widget.initial != null;

  @override
  void dispose() {
    for (final c in [_title, _description, _requirements, _city, _salaryMin, _salaryMax]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final draft = JobDraft(
      title: _title.text.trim(),
      description: _description.text.trim(),
      requirements: _requirements.text.trim(),
      categoryId: _categoryId,
      city: _city.text.trim(),
      jobType: _type,
      salaryMin: int.tryParse(_salaryMin.text.trim()),
      salaryMax: int.tryParse(_salaryMax.text.trim()),
    );
    final bloc = context.read<EmployerJobsBloc>();
    bloc.add(_isEdit ? EmployerJobsEvent.updated(widget.initial!.id, draft) : EmployerJobsEvent.created(draft));
  }

  @override
  Widget build(BuildContext context) {
    final categories = context.watch<CategoriesCubit>().state.items;
    return BlocListener<EmployerJobsBloc, EmployerJobsState>(
      listenWhen: (p, c) => p.saveStatus != c.saveStatus,
      listener: (context, state) {
        if (state.saveStatus == SaveStatus.saved) context.pop();
        if (state.saveStatus == SaveStatus.failed) showAppSnack(context, state.error ?? 'Xatolik');
      },
      child: Scaffold(
        appBar: AppBar(title: Text(_isEdit ? 'Vakansiyani tahrirlash' : 'Yangi vakansiya')),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AppTextField(
                controller: _title,
                label: 'Lavozim nomi',
                validator: (v) => Validators.minLength(v, 3, message: 'Kamida 3 ta belgi'),
              ),
              const SizedBox(height: 12),
              AppTextField(
                controller: _description,
                label: 'Tavsif',
                maxLines: 5,
                validator: (v) => Validators.minLength(v, 10, message: 'Kamida 10 ta belgi'),
              ),
              const SizedBox(height: 12),
              AppTextField(controller: _requirements, label: 'Talablar', maxLines: 4),
              const SizedBox(height: 12),
              DropdownButtonFormField<int?>(
                initialValue: categories.any((c) => c.id == _categoryId) ? _categoryId : null,
                decoration: const InputDecoration(labelText: 'Kategoriya'),
                items: [
                  const DropdownMenuItem(value: null, child: Text('Tanlanmagan')),
                  for (final c in categories) DropdownMenuItem(value: c.id, child: Text(c.name)),
                ],
                onChanged: (v) => _categoryId = v,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<JobType>(
                initialValue: _type,
                decoration: const InputDecoration(labelText: 'Ish turi'),
                items: [for (final t in JobType.values) DropdownMenuItem(value: t, child: Text(t.label))],
                onChanged: (v) => _type = v ?? _type,
              ),
              const SizedBox(height: 12),
              AppTextField(controller: _city, label: 'Shahar'),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: AppTextField(
                      controller: _salaryMin,
                      label: 'Maosh dan (\$)',
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppTextField(
                      controller: _salaryMax,
                      label: 'Maosh gacha (\$)',
                      keyboardType: TextInputType.number,
                      validator: (_) => JobDraft(
                        title: '',
                        description: '',
                        salaryMin: int.tryParse(_salaryMin.text),
                        salaryMax: int.tryParse(_salaryMax.text),
                      ).hasValidSalary
                          ? null
                          : 'Min maoshdan kichik bo\'lmasin',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              BlocBuilder<EmployerJobsBloc, EmployerJobsState>(
                buildWhen: (p, c) => p.saveStatus != c.saveStatus,
                builder: (context, state) => LoadingButton(
                  label: _isEdit ? 'Saqlash' : 'E\'lon qilish',
                  onPressed: _submit,
                  loading: state.saveStatus == SaveStatus.saving,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
