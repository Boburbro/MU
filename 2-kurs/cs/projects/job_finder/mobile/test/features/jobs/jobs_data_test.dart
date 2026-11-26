import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/core/error/failure.dart';
import 'package:job_finder_app/features/jobs/data/datasources/jobs_remote_datasource.dart';
import 'package:job_finder_app/features/jobs/data/models/category_model.dart';
import 'package:job_finder_app/features/jobs/data/models/job_model.dart';
import 'package:job_finder_app/features/jobs/data/models/job_page_model.dart';
import 'package:job_finder_app/features/jobs/data/repositories/jobs_repository_impl.dart';
import 'package:job_finder_app/features/jobs/domain/entities/job_enums.dart';
import 'package:job_finder_app/features/jobs/domain/entities/job_search_params.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/fixtures.dart';

class _MockRemote extends Mock implements JobsRemoteDataSource {}

void main() {
  group('models', () {
    test('JobModel parses backend json into entity', () {
      final job = JobModel.fromJson(jobJson).toEntity();
      expect(job.id, 7);
      expect(job.companyName, 'Acme');
      expect(job.jobType, JobType.remote);
      expect(job.status, JobStatus.open);
      expect(job.salaryMax, 1500);
      expect(job.createdAt, isNotNull);
    });

    test('JobModel tolerates missing optional fields', () {
      final job = JobModel.fromJson({
        'id': 1,
        'company_id': 2,
        'title': 'T',
        'description': 'D',
      }).toEntity();
      expect(job.jobType, JobType.fullTime);
      expect(job.salaryMin, isNull);
      expect(job.city, '');
    });

    test('JobPageModel and CategoryModel', () {
      final page = JobPageModel.fromJson({'items': [jobJson], 'total': 5, 'offset': 0, 'limit': 20}).toEntity();
      expect(page.total, 5);
      expect(page.items.single.title, 'Python dev');
      expect(CategoryModel.fromJson({'id': 3, 'name': 'Design'}).toEntity().name, 'Design');
    });

    test('enums parse with fallback', () {
      expect(JobType.parse('part_time'), JobType.partTime);
      expect(JobType.parse('???'), JobType.fullTime);
      expect(JobStatus.parse('hidden'), JobStatus.hidden);
    });

    test('JobSearchParams.hasFilters', () {
      expect(const JobSearchParams().hasFilters, isFalse);
      expect(const JobSearchParams(query: 'x').hasFilters, isTrue);
      expect(const JobSearchParams(categoryId: 1).hasFilters, isTrue);
    });
  });

  group('JobsRepositoryImpl', () {
    late _MockRemote remote;
    late JobsRepositoryImpl repo;

    setUp(() {
      remote = _MockRemote();
      repo = JobsRepositoryImpl(remote);
      registerFallbackValue(const JobSearchParams());
    });

    test('search maps page', () async {
      when(() => remote.search(any())).thenAnswer(
        (_) async => JobPageModel(items: [JobModel.fromJson(jobJson)], total: 1),
      );
      final page = await repo.search(const JobSearchParams(query: 'py'));
      expect(page.items.single.id, 7);
      expect(page.total, 1);
    });

    test('getJob and categories', () async {
      when(() => remote.getJob(7)).thenAnswer((_) async => JobModel.fromJson(jobJson));
      when(() => remote.categories()).thenAnswer((_) async => [const CategoryModel(id: 1, name: 'IT')]);
      expect((await repo.getJob(7)).title, 'Python dev');
      expect((await repo.getCategories()).single.name, 'IT');
    });

    test('propagates Failure', () {
      when(() => remote.getJob(any())).thenThrow(const Failure('x', statusCode: 404));
      expect(repo.getJob(1), throwsA(isA<Failure>()));
    });
  });
}
