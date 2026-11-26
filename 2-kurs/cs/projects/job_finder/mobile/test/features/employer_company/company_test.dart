import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/core/error/failure.dart';
import 'package:job_finder_app/features/employer_company/data/datasources/company_remote_datasource.dart';
import 'package:job_finder_app/features/employer_company/data/models/company_model.dart';
import 'package:job_finder_app/features/employer_company/data/repositories/company_repository_impl.dart';
import 'package:job_finder_app/features/employer_company/domain/entities/company.dart';
import 'package:job_finder_app/features/employer_company/domain/repositories/company_repository.dart';
import 'package:job_finder_app/features/employer_company/domain/usecases/company_usecases.dart';
import 'package:job_finder_app/features/employer_company/presentation/bloc/company_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _Remote extends Mock implements CompanyRemoteDataSource {}

class _Repo extends Mock implements CompanyRepository {}

class _Get extends Mock implements GetMyCompanyUseCase {}

class _Save extends Mock implements SaveMyCompanyUseCase {}

const _company = Company(id: 1, ownerId: 2, name: 'Acme');
const _model = CompanyModel(id: 1, ownerId: 2, name: 'Acme');

void main() {
  group('CompanyRepositoryImpl', () {
    late _Remote remote;
    late CompanyRepositoryImpl repo;
    setUp(() {
      remote = _Remote();
      repo = CompanyRepositoryImpl(remote);
    });

    test('get returns entity', () async {
      when(() => remote.get()).thenAnswer((_) async => _model);
      expect((await repo.get())?.name, 'Acme');
    });

    test('404 means no company yet', () async {
      when(() => remote.get()).thenThrow(const Failure('yo\'q', statusCode: 404));
      expect(await repo.get(), isNull);
    });

    test('other errors are rethrown', () {
      when(() => remote.get()).thenThrow(const Failure('server', statusCode: 500));
      expect(repo.get(), throwsA(isA<Failure>()));
    });

    test('save sends all fields', () async {
      when(() => remote.save(any())).thenAnswer((_) async => _model);
      await repo.save(name: 'Acme', description: 'd', city: 'T', website: 'w');
      verify(() => remote.save({'name': 'Acme', 'description': 'd', 'city': 'T', 'website': 'w'})).called(1);
    });
  });

  test('SaveMyCompanyUseCase trims fields', () async {
    final repo = _Repo();
    when(() => repo.save(name: 'Acme', description: 'd', city: 'T', website: 'w')).thenAnswer((_) async => _company);
    await SaveMyCompanyUseCase(repo)(name: ' Acme ', description: ' d', city: 'T ', website: ' w ');
    verify(() => repo.save(name: 'Acme', description: 'd', city: 'T', website: 'w')).called(1);
  });

  group('CompanyBloc', () {
    late _Get get;
    late _Save save;
    setUp(() {
      get = _Get();
      save = _Save();
    });

    CompanyBloc build() => CompanyBloc(getCompany: get, saveCompany: save);

    blocTest<CompanyBloc, CompanyState>(
      'no company yet -> ready without company',
      setUp: () => when(() => get()).thenAnswer((_) async => null),
      build: build,
      act: (b) => b.add(const CompanyEvent.started()),
      verify: (b) {
        expect(b.state.status, CompanyStatus.ready);
        expect(b.state.hasCompany, isFalse);
      },
    );

    blocTest<CompanyBloc, CompanyState>(
      'save success',
      setUp: () => when(
        () => save(
          name: 'Acme',
          description: any(named: 'description'),
          city: any(named: 'city'),
          website: any(named: 'website'),
        ),
      ).thenAnswer((_) async => _company),
      build: build,
      act: (b) => b.add(const CompanyEvent.saved(name: 'Acme')),
      verify: (b) {
        expect(b.state.hasCompany, isTrue);
        expect(b.state.message, 'Kompaniya saqlandi');
      },
    );

    blocTest<CompanyBloc, CompanyState>(
      'save failure',
      setUp: () => when(
        () => save(
          name: any(named: 'name'),
          description: any(named: 'description'),
          city: any(named: 'city'),
          website: any(named: 'website'),
        ),
      ).thenThrow(const Failure('Xato')),
      build: build,
      act: (b) => b.add(const CompanyEvent.saved(name: 'X')),
      verify: (b) => expect(b.state.error, 'Xato'),
    );

    blocTest<CompanyBloc, CompanyState>(
      'load failure',
      setUp: () => when(() => get()).thenThrow(const Failure('Offline')),
      build: build,
      act: (b) => b.add(const CompanyEvent.started()),
      verify: (b) => expect(b.state.status, CompanyStatus.failure),
    );
  });
}
