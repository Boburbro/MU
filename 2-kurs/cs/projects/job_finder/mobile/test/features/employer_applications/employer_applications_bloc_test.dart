import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/core/error/failure.dart';
import 'package:job_finder_app/features/applications/domain/entities/application_status.dart';
import 'package:job_finder_app/features/applications/domain/usecases/applications_usecases.dart';
import 'package:job_finder_app/features/employer_applications/presentation/bloc/employer_applications_bloc.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/fixtures.dart';

class _Get extends Mock implements GetJobApplicationsUseCase {}

class _Update extends Mock implements UpdateApplicationStatusUseCase {}

void main() {
  late _Get get;
  late _Update update;

  setUpAll(() => registerFallbackValue(ApplicationStatus.applied));

  setUp(() {
    get = _Get();
    update = _Update();
  });

  EmployerApplicationsBloc build() =>
      EmployerApplicationsBloc(jobId: 3, getApplications: get, updateStatus: update);

  blocTest<EmployerApplicationsBloc, EmployerApplicationsState>(
    'loads applications of its own job id',
    setUp: () => when(() => get(3)).thenAnswer((_) async => [application(id: 1), application(id: 2)]),
    build: build,
    act: (b) => b.add(const EmployerApplicationsEvent.started()),
    verify: (b) {
      expect(b.state.status, EmployerApplicationsStatus.success);
      expect(b.state.items, hasLength(2));
      verify(() => get(3)).called(1);
    },
  );

  blocTest<EmployerApplicationsBloc, EmployerApplicationsState>(
    'load failure',
    setUp: () => when(() => get(any())).thenThrow(const Failure('Ruxsat yo\'q', statusCode: 403)),
    build: build,
    act: (b) => b.add(const EmployerApplicationsEvent.started()),
    verify: (b) {
      expect(b.state.status, EmployerApplicationsStatus.failure);
      expect(b.state.error, 'Ruxsat yo\'q');
    },
  );

  blocTest<EmployerApplicationsBloc, EmployerApplicationsState>(
    'status change replaces only that application',
    setUp: () => when(() => update(2, ApplicationStatus.interview))
        .thenAnswer((_) async => application(id: 2, status: ApplicationStatus.interview)),
    build: build,
    seed: () => EmployerApplicationsState(items: [application(id: 1), application(id: 2)]),
    act: (b) => b.add(const EmployerApplicationsEvent.statusChanged(2, ApplicationStatus.interview)),
    verify: (b) {
      expect(b.state.items[0].status, ApplicationStatus.applied);
      expect(b.state.items[1].status, ApplicationStatus.interview);
    },
  );

  blocTest<EmployerApplicationsBloc, EmployerApplicationsState>(
    'status change failure keeps items',
    setUp: () => when(() => update(any(), any())).thenThrow(const Failure('Xato')),
    build: build,
    seed: () => EmployerApplicationsState(items: [application(id: 1)]),
    act: (b) => b.add(const EmployerApplicationsEvent.statusChanged(1, ApplicationStatus.rejected)),
    verify: (b) {
      expect(b.state.items.single.status, ApplicationStatus.applied);
      expect(b.state.error, 'Xato');
    },
  );
}
