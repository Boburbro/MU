import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/core/network/dio_factory.dart';

import '../helpers/fake_token_storage.dart';

class _Adapter implements HttpClientAdapter {
  _Adapter(this.status);
  final int status;
  RequestOptions? last;

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<List<int>>? body, Future<void>? cancel) async {
    last = options;
    return ResponseBody.fromString('{}', status, headers: {Headers.contentTypeHeader: ['application/json']});
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('adds bearer token when present', () async {
    final adapter = _Adapter(200);
    final dio = createDio(baseUrl: 'http://x', tokens: FakeTokenStorage('abc'), onUnauthorized: () {})
      ..httpClientAdapter = adapter;
    await dio.get('/jobs');
    expect(adapter.last!.headers['Authorization'], 'Bearer abc');
  });

  test('no header without token', () async {
    final adapter = _Adapter(200);
    final dio = createDio(baseUrl: 'http://x', tokens: FakeTokenStorage(), onUnauthorized: () {})
      ..httpClientAdapter = adapter;
    await dio.get('/jobs');
    expect(adapter.last!.headers.containsKey('Authorization'), isFalse);
  });

  test('401 on normal call triggers onUnauthorized', () async {
    var called = 0;
    final dio = createDio(baseUrl: 'http://x', tokens: FakeTokenStorage('t'), onUnauthorized: () => called++)
      ..httpClientAdapter = _Adapter(401);
    await expectLater(dio.get('/jobs'), throwsA(isA<DioException>()));
    expect(called, 1);
  });

  test('401 on /auth/ call does not trigger onUnauthorized', () async {
    var called = 0;
    final dio = createDio(baseUrl: 'http://x', tokens: FakeTokenStorage(), onUnauthorized: () => called++)
      ..httpClientAdapter = _Adapter(401);
    await expectLater(dio.post('/auth/login'), throwsA(isA<DioException>()));
    expect(called, 0);
  });
}
