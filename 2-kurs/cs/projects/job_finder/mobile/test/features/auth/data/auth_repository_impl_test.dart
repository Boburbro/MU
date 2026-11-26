import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/core/error/failure.dart';
import 'package:job_finder_app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:job_finder_app/features/auth/data/models/auth_response_model.dart';
import 'package:job_finder_app/features/auth/data/models/user_model.dart';
import 'package:job_finder_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:job_finder_app/features/auth/domain/entities/user.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/fake_token_storage.dart';

class _MockRemote extends Mock implements AuthRemoteDataSource {}

const _userModel = UserModel(id: 1, username: 'ali', role: 'candidate');
const _response = AuthResponseModel(accessToken: 'tok', user: _userModel);

void main() {
  late _MockRemote remote;
  late FakeTokenStorage tokens;
  late AuthRepositoryImpl repo;

  setUp(() {
    remote = _MockRemote();
    tokens = FakeTokenStorage();
    repo = AuthRepositoryImpl(remote, tokens);
  });

  test('login stores token and returns entity', () async {
    when(() => remote.login('ali', 'secret1')).thenAnswer((_) async => _response);
    final user = await repo.login(username: 'ali', password: 'secret1');
    expect(user.username, 'ali');
    expect(tokens.token, 'tok');
  });

  test('register sends role name and stores token', () async {
    when(() => remote.register('boss', 'secret1', 'employer')).thenAnswer((_) async => _response);
    await repo.register(username: 'boss', password: 'secret1', role: UserRole.employer);
    expect(tokens.token, 'tok');
  });

  test('login failure leaves token untouched', () async {
    when(() => remote.login(any(), any())).thenThrow(const Failure('bad', statusCode: 401));
    await expectLater(repo.login(username: 'a', password: 'b'), throwsA(isA<Failure>()));
    expect(tokens.token, isNull);
  });

  group('restoreSession', () {
    test('null without token', () async => expect(await repo.restoreSession(), isNull));

    test('returns user with valid token', () async {
      tokens.token = 'tok';
      when(() => remote.me()).thenAnswer((_) async => _userModel);
      expect((await repo.restoreSession())?.id, 1);
    });

    test('401 clears token', () async {
      tokens.token = 'old';
      when(() => remote.me()).thenThrow(const Failure('x', statusCode: 401));
      expect(await repo.restoreSession(), isNull);
      expect(tokens.token, isNull);
    });

    test('network error keeps token', () async {
      tokens.token = 'tok';
      when(() => remote.me()).thenThrow(const Failure('offline'));
      expect(await repo.restoreSession(), isNull);
      expect(tokens.token, 'tok');
    });
  });

  test('logout clears token', () async {
    tokens.token = 'tok';
    await repo.logout();
    expect(tokens.token, isNull);
  });
}
