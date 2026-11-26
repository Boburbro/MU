import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/core/error/failure.dart';
import 'package:job_finder_app/features/candidate_profile/data/models/profile_model.dart';
import 'package:job_finder_app/features/candidate_profile/domain/entities/candidate_profile.dart';
import 'package:job_finder_app/features/candidate_profile/domain/repositories/profile_repository.dart';
import 'package:job_finder_app/features/candidate_profile/domain/usecases/profile_usecases.dart';
import 'package:job_finder_app/features/candidate_profile/presentation/bloc/profile_bloc.dart';
import 'package:mocktail/mocktail.dart';

class _Repo extends Mock implements ProfileRepository {}

class _Get extends Mock implements GetProfileUseCase {}

class _Save extends Mock implements SaveProfileUseCase {}

class _Upload extends Mock implements UploadCvUseCase {}

const _profile = CandidateProfile(userId: 1, fullName: 'Ali', skills: ['Dart']);

void main() {
  test('ProfileModel maps snake_case json', () {
    final p = ProfileModel.fromJson({
      'user_id': 1,
      'full_name': 'Ali V',
      'city': 'Tashkent',
      'about': '',
      'skills': ['Python'],
      'cv_path': 'cv/1_abc.pdf',
    }).toEntity();
    expect(p.fullName, 'Ali V');
    expect(p.hasCv, isTrue);
    expect(p.cvFileName, '1_abc.pdf');
  });

  test('entity without cv', () {
    const p = CandidateProfile(userId: 1);
    expect(p.hasCv, isFalse);
    expect(p.cvFileName, isNull);
  });

  group('use cases', () {
    late _Repo repo;
    setUp(() {
      repo = _Repo();
      registerFallbackValue(_profile);
    });

    test('SaveProfile cleans skills (trim, drop empty, dedupe case-insensitively)', () async {
      when(() => repo.save(any())).thenAnswer((inv) async => inv.positionalArguments.first as CandidateProfile);
      final saved = await SaveProfileUseCase(repo)(
        _profile.copyWith(skills: ['Python', ' python ', '', 'FastAPI', 'Dart']),
      );
      expect(saved.skills, ['Python', 'FastAPI', 'Dart']);
    });

    test('UploadCv rejects wrong extension', () {
      expect(
        () => UploadCvUseCase(repo)(path: '/x/virus.exe', filename: 'virus.exe'),
        throwsA(isA<ArgumentError>()),
      );
      verifyNever(() => repo.uploadCv(path: any(named: 'path'), filename: any(named: 'filename')));
    });

    test('UploadCv accepts pdf in any case', () async {
      when(() => repo.uploadCv(path: '/x/a.PDF', filename: 'a.PDF')).thenAnswer((_) async => _profile);
      expect(await UploadCvUseCase(repo)(path: '/x/a.PDF', filename: 'a.PDF'), _profile);
    });
  });

  group('ProfileBloc', () {
    late _Get get;
    late _Save save;
    late _Upload upload;

    setUp(() {
      get = _Get();
      save = _Save();
      upload = _Upload();
      registerFallbackValue(_profile);
    });

    ProfileBloc build() => ProfileBloc(getProfile: get, saveProfile: save, uploadCv: upload);

    blocTest<ProfileBloc, ProfileState>(
      'started loads profile',
      setUp: () => when(() => get()).thenAnswer((_) async => _profile),
      build: build,
      act: (b) => b.add(const ProfileEvent.started()),
      verify: (b) {
        expect(b.state.status, ProfileStatus.ready);
        expect(b.state.profile, _profile);
      },
    );

    blocTest<ProfileBloc, ProfileState>(
      'started failure',
      setUp: () => when(() => get()).thenThrow(const Failure('Offline')),
      build: build,
      act: (b) => b.add(const ProfileEvent.started()),
      verify: (b) => expect(b.state.status, ProfileStatus.failure),
    );

    blocTest<ProfileBloc, ProfileState>(
      'save success shows message',
      setUp: () => when(() => save(any())).thenAnswer((_) async => _profile.copyWith(city: 'Tashkent')),
      build: build,
      act: (b) => b.add(const ProfileEvent.saved(_profile)),
      verify: (b) {
        expect(b.state.status, ProfileStatus.ready);
        expect(b.state.profile?.city, 'Tashkent');
        expect(b.state.message, 'Profil saqlandi');
      },
    );

    blocTest<ProfileBloc, ProfileState>(
      'save failure keeps old profile and sets error',
      setUp: () => when(() => save(any())).thenThrow(const Failure('Xato')),
      build: build,
      seed: () => const ProfileState(status: ProfileStatus.ready, profile: _profile),
      act: (b) => b.add(const ProfileEvent.saved(_profile)),
      verify: (b) {
        expect(b.state.profile, _profile);
        expect(b.state.error, 'Xato');
      },
    );

    blocTest<ProfileBloc, ProfileState>(
      'cv upload success',
      setUp: () => when(() => upload(path: '/a.pdf', filename: 'a.pdf'))
          .thenAnswer((_) async => _profile.copyWith(cvPath: 'cv/a.pdf')),
      build: build,
      act: (b) => b.add(const ProfileEvent.cvSelected(path: '/a.pdf', filename: 'a.pdf')),
      verify: (b) {
        expect(b.state.profile?.hasCv, isTrue);
        expect(b.state.message, 'Rezyume yuklandi');
      },
    );

    blocTest<ProfileBloc, ProfileState>(
      'invalid cv type surfaces ArgumentError message',
      setUp: () => when(() => upload(path: any(named: 'path'), filename: any(named: 'filename')))
          .thenThrow(ArgumentError('Faqat PDF, DOC yoki DOCX fayl yuklash mumkin')),
      build: build,
      act: (b) => b.add(const ProfileEvent.cvSelected(path: '/a.exe', filename: 'a.exe')),
      verify: (b) => expect(b.state.error, contains('PDF')),
    );
  });
}
