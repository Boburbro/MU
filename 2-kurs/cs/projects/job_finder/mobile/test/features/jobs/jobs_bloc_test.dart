import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/core/error/failure.dart';
import 'package:job_finder_app/features/jobs/domain/entities/category.dart';
import 'package:job_finder_app/features/jobs/domain/entities/job_page.dart';
import 'package:job_finder_app/features/jobs/domain/entities/job_search_params.dart';
import 'package:job_finder_app/features/jobs/domain/usecases/jobs_usecases.dart';
import 'package:job_finder_app/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/fixtures.dart';

class _Search extends Mock implements SearchJobsUseCase {}

class _Categories extends Mock implements GetCategoriesUseCase {}

void main() {
  late _Search search;
  late _Categories categories;
  final page1 = JobPage(items: [job(id: 1), job(id: 2)], total: 3);
  final page2 = JobPage(items: [job(id: 3)], total: 3);

  setUp(() {
    search = _Search();
    categories = _Categories();
    registerFallbackValue(const JobSearchParams());
    when(() => categories()).thenAnswer((_) async => const [Category(id: 1, name: 'IT')]);
  });

  JobsBloc build() => JobsBloc(searchJobs: search, getCategories: categories);

  blocTest<JobsBloc, JobsState>(
    'started loads categories then jobs',
    setUp: () => when(() => search(any())).thenAnswer((_) async => page1),
    build: build,
    act: (b) => b.add(const JobsEvent.started()),
    expect: () => [
      isA<JobsState>().having((s) => s.categories.length, 'categories', 1),
      isA<JobsState>().having((s) => s.status, 'status', JobsStatus.loading),
      isA<JobsState>()
          .having((s) => s.status, 'status', JobsStatus.success)
          .having((s) => s.items.length, 'items', 2)
          .having((s) => s.total, 'total', 3),
    ],
  );

  blocTest<JobsBloc, JobsState>(
    'search failure keeps message',
    setUp: () => when(() => search(any())).thenThrow(const Failure('Server xatosi')),
    build: build,
    act: (b) => b.add(const JobsEvent.refreshed()),
    expect: () => [
      isA<JobsState>().having((s) => s.status, 'status', JobsStatus.loading),
      isA<JobsState>()
          .having((s) => s.status, 'status', JobsStatus.failure)
          .having((s) => s.error, 'error', 'Server xatosi'),
    ],
  );

  blocTest<JobsBloc, JobsState>(
    'query changes are debounced into a single request',
    setUp: () => when(() => search(any())).thenAnswer((_) async => page1),
    build: build,
    act: (b) {
      b
        ..add(const JobsEvent.queryChanged('f'))
        ..add(const JobsEvent.queryChanged('fl'))
        ..add(const JobsEvent.queryChanged(' flutter '));
    },
    wait: searchDebounce + const Duration(milliseconds: 100),
    verify: (_) {
      final captured = verify(() => search(captureAny())).captured;
      expect(captured, hasLength(1));
      expect((captured.single as JobSearchParams).query, 'flutter');
    },
  );

  blocTest<JobsBloc, JobsState>(
    'category selection resets offset and passes categoryId',
    setUp: () => when(() => search(any())).thenAnswer((_) async => page1),
    build: build,
    act: (b) => b.add(const JobsEvent.categorySelected(4)),
    verify: (b) {
      expect(b.state.params.categoryId, 4);
      expect((verify(() => search(captureAny())).captured.single as JobSearchParams).offset, 0);
    },
  );

  blocTest<JobsBloc, JobsState>(
    'filters are applied together',
    setUp: () => when(() => search(any())).thenAnswer((_) async => page1),
    build: build,
    act: (b) => b.add(const JobsEvent.filtersApplied(city: ' Tashkent ', salaryMin: 500)),
    verify: (b) {
      expect(b.state.params.city, 'Tashkent');
      expect(b.state.params.salaryMin, 500);
    },
  );

  blocTest<JobsBloc, JobsState>(
    'loadMore appends next page using current length as offset',
    setUp: () {
      when(() => search(any())).thenAnswer((inv) async {
        final p = inv.positionalArguments.first as JobSearchParams;
        return p.offset == 0 ? page1 : page2;
      });
    },
    build: build,
    act: (b) async {
      b.add(const JobsEvent.refreshed());
      await Future<void>.delayed(const Duration(milliseconds: 50));
      b.add(const JobsEvent.loadMore());
    },
    wait: const Duration(milliseconds: 100),
    verify: (b) {
      expect(b.state.items.map((j) => j.id), [1, 2, 3]);
      expect(b.state.hasReachedMax, isTrue);
      expect(b.state.loadingMore, isFalse);
    },
  );

  blocTest<JobsBloc, JobsState>(
    'loadMore does nothing when everything is loaded',
    build: build,
    seed: () => JobsState(status: JobsStatus.success, items: page1.items, total: 2),
    act: (b) => b.add(const JobsEvent.loadMore()),
    expect: () => <JobsState>[],
  );
}
