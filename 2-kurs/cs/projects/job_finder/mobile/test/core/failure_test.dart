import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:job_finder_app/core/error/failure.dart';
import 'package:job_finder_app/core/network/guard.dart';

DioException _error({int? status, Object? data, DioExceptionType type = DioExceptionType.badResponse}) {
  final req = RequestOptions(path: '/x');
  return DioException(
    requestOptions: req,
    type: type,
    response: status == null ? null : Response(requestOptions: req, statusCode: status, data: data),
  );
}

void main() {
  group('Failure.fromDio', () {
    test('reads backend detail and code', () {
      final f = Failure.fromDio(_error(status: 409, data: {'code': 'conflict', 'detail': 'Bu username band'}));
      expect(f.message, 'Bu username band');
      expect(f.statusCode, 409);
      expect(f.code, 'conflict');
    });

    test('reads FastAPI validation list', () {
      final f = Failure.fromDio(_error(status: 422, data: {'detail': [{'msg': 'Field required'}]}));
      expect(f.message, 'Field required');
      expect(f.code, 'validation_failed');
    });

    test('network errors become friendly message', () {
      final f = Failure.fromDio(_error(type: DioExceptionType.connectionError));
      expect(f.message, contains('aloqa'));
      expect(f.statusCode, isNull);
    });

    test('unknown body falls back', () {
      expect(Failure.fromDio(_error(status: 500, data: 'oops')).message, 'Kutilmagan xatolik');
    });

    test('helpers', () {
      expect(const Failure('x', statusCode: 401).isUnauthorized, isTrue);
      expect(const Failure('x', statusCode: 404).isNotFound, isTrue);
    });
  });

  group('guard', () {
    test('returns value', () async => expect(await guard(() async => 7), 7));

    test('maps DioException to Failure', () {
      expect(
        guard<void>(() async => throw _error(status: 403, data: {'detail': 'Taqiqlangan'})),
        throwsA(isA<Failure>().having((f) => f.message, 'message', 'Taqiqlangan')),
      );
    });
  });
}
