import 'package:get_it/get_it.dart';

import 'presentation/bloc/employer_applications_bloc.dart';

void registerEmployerApplicationsModule(GetIt g) {
  g.registerFactoryParam<EmployerApplicationsBloc, int, void>(
    (jobId, _) => EmployerApplicationsBloc(jobId: jobId, getApplications: g(), updateStatus: g()),
  );
}
