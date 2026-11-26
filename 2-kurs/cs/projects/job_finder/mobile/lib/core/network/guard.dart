import 'package:dio/dio.dart';

import '../error/failure.dart';

/// Dio xatolarini [Failure] ga aylantiradi. Barcha data source chaqiruvlari shu orqali o'tadi.
Future<T> guard<T>(Future<T> Function() run) async {
  try {
    return await run();
  } on DioException catch (e) {
    throw Failure.fromDio(e);
  }
}
