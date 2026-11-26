import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/core/error/failure.dart';
import 'package:job_finder_app/features/applications/domain/usecases/applications_usecases.dart';
import 'package:job_finder_app/features/jobs/domain/usecases/jobs_usecases.dart';
import 'package:job_finder_app/features/jobs/presentation/bloc/job_details_bloc.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/fixtures.dart';

class _GetJob extends Mock implements GetJobUseCase {}

class _Apply extends Mock implements ApplyToJobUseCase {}

void main() {
  late _GetJob getJob;
  late _Apply apply;

  setUp(() {
    getJob = _GetJob();
    apply = _Apply();
  });

  JobDetailsBloc build() => JobDetailsBloc(jobId: 1, getJob: getJob, applyToJob: apply);

  blocTest<JobDetailsBloc, JobDetailsState>(
    'loads job',
    setUp: () => when(() => getJob(1)).thenAnswer((_) async => job()),
    build: build,
    act: (b) => b.add(const JobDetailsEvent.started()),
    expect: () => [
      isA<JobDetailsState>().having((s) => s.status, 's', JobDetailsStatus.loading),
      isA<JobDetailsState>()
          .having((s) => s.status, 's', JobDetailsStatus.ready)
          .having((s) => s.job?.id, 'job', 1),
    ],
  );

  blocTest<JobDetailsBloc, JobDetailsState>(
    'load failure',
    setUp: () => when(() => getJob(1)).thenThrow(const Failure('Topilmadi', statusCode: 404)),
    build: build,
    act: (b) => b.add(const JobDetailsEvent.started()),
    verify: (b) {
      expect(b.state.status, JobDetailsStatus.failure);
      expect(b.state.error, 'Topilmadi');
    },
  );

  blocTest<JobDetailsBloc, JobDetailsState>(
    'apply success marks applied with message',
    setUp: () => when(() => apply(1, coverLetter: 'Salom')).thenAnswer((_) async => application()),
    build: build,
    act: (b) => b.add(const JobDetailsEvent.applyRequested(coverLetter: 'Salom')),
    expect: () => [
      isA<JobDetailsState>().having((s) => s.applying, 'applying', true),
      isA<JobDetailsState>()
          .having((s) => s.applying, 'applying', false)
          .having((s) => s.applied, 'applied', true)
          .having((s) => s.message, 'message', 'Ariza yuborildi'),
    ],
  );

  blocTest<JobDetailsBloc, JobDetailsState>(
    'conflict means already applied',
    setUp: () => when(() => apply(1, coverLetter: any(named: 'coverLetter')))
        .thenThrow(const Failure('Allaqachon', statusCode: 409, code: 'conflict')),
    build: build,
    act: (b) => b.add(const JobDetailsEvent.applyRequested()),
    verify: (b) {
      expect(b.state.applied, isTrue);
      expect(b.state.error, 'Allaqachon');
    },
  );

  blocTest<JobDetailsBloc, JobDetailsState>(
    'other apply failure does not mark applied',
    setUp: () => when(() => apply(1, coverLetter: any(named: 'coverLetter'))).thenThrow(const Failure('Offline')),
    build: build,
    act: (b) => b.add(const JobDetailsEvent.applyRequested()),
    verify: (b) {
      expect(b.state.applied, isFalse);
      expect(b.state.applying, isFalse);
    },
  );
}
