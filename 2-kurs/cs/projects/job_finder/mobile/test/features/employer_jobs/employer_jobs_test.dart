import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/core/error/failure.dart';
import 'package:job_finder_app/features/employer_jobs/data/datasources/employer_jobs_remote_datasource.dart';
import 'package:job_finder_app/features/employer_jobs/data/repositories/employer_jobs_repository_impl.dart';
import 'package:job_finder_app/features/employer_jobs/domain/entities/job_draft.dart';
import 'package:job_finder_app/features/employer_jobs/domain/repositories/employer_jobs_repository.dart';
import 'package:job_finder_app/features/employer_jobs/domain/usecases/employer_jobs_usecases.dart';
import 'package:job_finder_app/features/employer_jobs/presentation/bloc/employer_jobs_bloc.dart';
import 'package:job_finder_app/features/jobs/data/models/job_model.dart';
import 'package:job_finder_app/features/jobs/data/models/job_page_model.dart';
import 'package:job_finder_app/features/jobs/domain/entities/job_enums.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/fixtures.dart';

class _Repo extends Mock implements EmployerJobsRepository {}

class _Remote extends Mock implements EmployerJobsRemoteDataSource {}

class _Mine extends Mock implements GetMyJobsUseCase {}

class _Create extends Mock implements CreateJobUseCase {}

class _Update extends Mock implements UpdateJobUseCase {}

class _SetStatus extends Mock implements SetJobStatusUseCase {}

const _draft = JobDraft(title: 'Dev', description: 'Long enough description');

void main() {
  setUpAll(() {
    registerFallbackValue(_draft);
    registerFallbackValue(JobStatus.open);
  });

  group('JobDraft', () {
    test('salary validity', () {
      expect(_draft.hasValidSalary, isTrue);
      expect(_draft.copyWith(salaryMin: 500).hasValidSalary, isTrue);
      expect(_draft.copyWith(salaryMin: 500, salaryMax: 900).hasValidSalary, isTrue);
      expect(_draft.copyWith(salaryMin: 900, salaryMax: 500).hasValidSalary, isFalse);
    });
  });

  group('use cases', () {
    late _Repo repo;
    setUp(() => repo = _Repo());

    test('create rejects inverted salary range before hitting the network', () {
      expect(
        () => CreateJobUseCase(repo)(_draft.copyWith(salaryMin: 9, salaryMax: 1)),
        throwsA(isA<Failure>()),
      );
      verifyNever(() => repo.create(any()));
    });

    test('update validates too, and delegates when valid', () async {
      expect(() => UpdateJobUseCase(repo)(1, _draft.copyWith(salaryMin: 9, salaryMax: 1)), throwsA(isA<Failure>()));
      when(() => repo.update(1, any())).thenAnswer((_) async => job());
      expect((await UpdateJobUseCase(repo)(1, _draft)).id, 1);
    });

    test('create, mine and status delegate', () async {
      when(() => repo.create(any())).thenAnswer((_) async => job());
      when(() => repo.mine()).thenAnswer((_) async => [job()]);
      when(() => repo.setStatus(1, JobStatus.closed)).thenAnswer((_) async => job(status: JobStatus.closed));
      expect((await CreateJobUseCase(repo)(_draft)).id, 1);
      expect(await GetMyJobsUseCase(repo)(), hasLength(1));
      expect((await SetJobStatusUseCase(repo)(1, JobStatus.closed)).status, JobStatus.closed);
    });
  });

  test('repository maps page and sends api status', () async {
    final remote = _Remote();
    when(() => remote.mine()).thenAnswer((_) async => JobPageModel(items: [JobModel.fromJson(jobJson)], total: 1));
    when(() => remote.setStatus(7, 'closed')).thenAnswer((_) async => JobModel.fromJson({...jobJson, 'status': 'closed'}));
    final repo = EmployerJobsRepositoryImpl(remote);
    expect((await repo.mine()).single.id, 7);
    expect((await repo.setStatus(7, JobStatus.closed)).status, JobStatus.closed);
  });

  group('EmployerJobsBloc', () {
    late _Mine mine;
    late _Create create;
    late _Update update;
    late _SetStatus setStatus;

    setUp(() {
      mine = _Mine();
      create = _Create();
      update = _Update();
      setStatus = _SetStatus();
    });

    EmployerJobsBloc build() =>
        EmployerJobsBloc(getMyJobs: mine, createJob: create, updateJob: update, setJobStatus: setStatus);

    blocTest<EmployerJobsBloc, EmployerJobsState>(
      'started loads my jobs',
      setUp: () => when(() => mine()).thenAnswer((_) async => [job(id: 1), job(id: 2)]),
      build: build,
      act: (b) => b.add(const EmployerJobsEvent.started()),
      verify: (b) {
        expect(b.state.status, EmployerJobsStatus.success);
        expect(b.state.items, hasLength(2));
      },
    );

    blocTest<EmployerJobsBloc, EmployerJobsState>(
      'create prepends new job and reports saved',
      setUp: () => when(() => create(any())).thenAnswer((_) async => job(id: 9)),
      build: build,
      seed: () => EmployerJobsState(items: [job(id: 1)]),
      act: (b) => b.add(const EmployerJobsEvent.created(_draft)),
      expect: () => [
        isA<EmployerJobsState>().having((s) => s.saveStatus, 'save', SaveStatus.saving),
        isA<EmployerJobsState>()
            .having((s) => s.saveStatus, 'save', SaveStatus.saved)
            .having((s) => s.items.map((j) => j.id).toList(), 'ids', [9, 1]),
      ],
    );

    blocTest<EmployerJobsBloc, EmployerJobsState>(
      'create failure (no company) surfaces backend message',
      setUp: () => when(() => create(any())).thenThrow(const Failure('Avval kompaniya profilini to\'ldiring')),
      build: build,
      act: (b) => b.add(const EmployerJobsEvent.created(_draft)),
      verify: (b) {
        expect(b.state.saveStatus, SaveStatus.failed);
        expect(b.state.error, contains('kompaniya'));
      },
    );

    blocTest<EmployerJobsBloc, EmployerJobsState>(
      'update replaces the job in place',
      setUp: () => when(() => update(1, any())).thenAnswer((_) async => job(id: 1, title: 'Senior')),
      build: build,
      seed: () => EmployerJobsState(items: [job(id: 1), job(id: 2)]),
      act: (b) => b.add(const EmployerJobsEvent.updated(1, _draft)),
      verify: (b) {
        expect(b.state.items.first.title, 'Senior');
        expect(b.state.items, hasLength(2));
      },
    );

    blocTest<EmployerJobsBloc, EmployerJobsState>(
      'status change updates the item',
      setUp: () => when(() => setStatus(1, JobStatus.closed)).thenAnswer((_) async => job(id: 1, status: JobStatus.closed)),
      build: build,
      seed: () => EmployerJobsState(items: [job(id: 1)]),
      act: (b) => b.add(const EmployerJobsEvent.statusChanged(1, JobStatus.closed)),
      verify: (b) => expect(b.state.items.single.status, JobStatus.closed),
    );

    blocTest<EmployerJobsBloc, EmployerJobsState>(
      'status change failure keeps list and sets error',
      setUp: () => when(() => setStatus(any(), any())).thenThrow(const Failure('Taqiqlangan')),
      build: build,
      seed: () => EmployerJobsState(items: [job(id: 1)]),
      act: (b) => b.add(const EmployerJobsEvent.statusChanged(1, JobStatus.open)),
      verify: (b) {
        expect(b.state.items.single.status, JobStatus.open);
        expect(b.state.error, 'Taqiqlangan');
      },
    );
  });
}
