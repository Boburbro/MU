import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/core/error/failure.dart';
import 'package:job_finder_app/features/applications/data/datasources/applications_remote_datasource.dart';
import 'package:job_finder_app/features/applications/data/models/application_model.dart';
import 'package:job_finder_app/features/applications/data/repositories/applications_repository_impl.dart';
import 'package:job_finder_app/features/applications/domain/entities/application_status.dart';
import 'package:job_finder_app/features/applications/domain/repositories/applications_repository.dart';
import 'package:job_finder_app/features/applications/domain/usecases/applications_usecases.dart';
import 'package:job_finder_app/features/applications/presentation/bloc/applications_bloc.dart';
import 'package:job_finder_app/features/applications/presentation/widgets/status_timeline.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/fixtures.dart';

class _Repo extends Mock implements ApplicationsRepository {}

class _Remote extends Mock implements ApplicationsRemoteDataSource {}

class _GetMine extends Mock implements GetMyApplicationsUseCase {}

const _json = {
  'id': 3,
  'job_id': 7,
  'job_title': 'Python dev',
  'company_name': 'Acme',
  'candidate_id': 5,
  'candidate_username': 'ali',
  'cover_letter': 'Salom',
  'status': 'in_review',
  'created_at': '2026-11-21T10:00:00Z',
};

void main() {
  group('model and enum', () {
    test('ApplicationModel maps to entity', () {
      final a = ApplicationModel.fromJson(_json).toEntity();
      expect(a.status, ApplicationStatus.inReview);
      expect(a.jobTitle, 'Python dev');
      expect(a.candidateUsername, 'ali');
    });

    test('status api values round-trip and fall back', () {
      for (final s in ApplicationStatus.values) {
        expect(ApplicationStatus.parse(s.apiValue), s);
      }
      expect(ApplicationStatus.parse('???'), ApplicationStatus.applied);
    });
  });

  group('use cases', () {
    test('apply trims cover letter', () async {
      final repo = _Repo();
      when(() => repo.apply(1, 'Salom')).thenAnswer((_) async => application());
      await ApplyToJobUseCase(repo)(1, coverLetter: '  Salom ');
      verify(() => repo.apply(1, 'Salom')).called(1);
    });

    test('others delegate', () async {
      final repo = _Repo();
      when(() => repo.mine()).thenAnswer((_) async => [application()]);
      when(() => repo.forJob(2)).thenAnswer((_) async => [application(jobId: 2)]);
      when(() => repo.setStatus(1, ApplicationStatus.interview))
          .thenAnswer((_) async => application(status: ApplicationStatus.interview));
      expect(await GetMyApplicationsUseCase(repo)(), hasLength(1));
      expect((await GetJobApplicationsUseCase(repo)(2)).single.jobId, 2);
      expect((await UpdateApplicationStatusUseCase(repo)(1, ApplicationStatus.interview)).status,
          ApplicationStatus.interview);
    });
  });

  test('repository sends api status value', () async {
    final remote = _Remote();
    when(() => remote.setStatus(3, 'rejected')).thenAnswer(
      (_) async => ApplicationModel.fromJson({..._json, 'status': 'rejected'}),
    );
    final result = await ApplicationsRepositoryImpl(remote).setStatus(3, ApplicationStatus.rejected);
    expect(result.status, ApplicationStatus.rejected);
  });

  group('ApplicationsBloc', () {
    late _GetMine getMine;
    setUp(() => getMine = _GetMine());

    blocTest<ApplicationsBloc, ApplicationsState>(
      'loads and exposes hasApplied',
      setUp: () => when(() => getMine()).thenAnswer((_) async => [application(jobId: 4)]),
      build: () => ApplicationsBloc(getMine: getMine),
      act: (b) => b.add(const ApplicationsEvent.started()),
      verify: (b) {
        expect(b.state.status, ApplicationsStatus.success);
        expect(b.state.hasApplied(4), isTrue);
        expect(b.state.hasApplied(5), isFalse);
      },
    );

    blocTest<ApplicationsBloc, ApplicationsState>(
      'failure',
      setUp: () => when(() => getMine()).thenThrow(const Failure('Offline')),
      build: () => ApplicationsBloc(getMine: getMine),
      act: (b) => b.add(const ApplicationsEvent.refreshed()),
      verify: (b) => expect(b.state.status, ApplicationsStatus.failure),
    );
  });

  group('StatusTimeline', () {
    test('step indices', () {
      expect(StatusTimeline.stepIndex(ApplicationStatus.applied), 0);
      expect(StatusTimeline.stepIndex(ApplicationStatus.interview), 2);
      expect(StatusTimeline.stepIndex(ApplicationStatus.rejected), -1);
    });

    testWidgets('shows all steps; rejected adds a rejection marker', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: StatusTimeline(status: ApplicationStatus.rejected))),
      );
      expect(find.text('Yuborildi'), findsOneWidget);
      expect(find.text('Intervyu'), findsOneWidget);
      expect(find.text('Rad etildi'), findsOneWidget);
      expect(find.byIcon(Icons.cancel_rounded), findsOneWidget);
    });

    testWidgets('no rejection marker for active application', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: StatusTimeline(status: ApplicationStatus.inReview))),
      );
      expect(find.byIcon(Icons.cancel_rounded), findsNothing);
    });
  });
}
