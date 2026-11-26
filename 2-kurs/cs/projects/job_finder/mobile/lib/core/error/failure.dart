import 'package:dio/dio.dart';

/// Ilova bo'ylab yagona xato turi. Repository'lar shuni tashlaydi, Bloc'lar ushlaydi.
class Failure implements Exception {
  const Failure(this.message, {this.statusCode, this.code});

  final String message;
  final int? statusCode;
  final String? code;

  bool get isUnauthorized => statusCode == 401;
  bool get isNotFound => statusCode == 404;

  factory Failure.fromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return const Failure('Internet yoki server bilan aloqa yo\'q');
      default:
        break;
    }
    final status = e.response?.statusCode;
    final data = e.response?.data;
    if (data is Map<String, dynamic>) {
      final detail = data['detail'];
      if (detail is String) {
        return Failure(detail, statusCode: status, code: data['code'] as String?);
      }
      if (detail is List && detail.isNotEmpty && detail.first is Map) {
        final msg = (detail.first as Map)['msg']?.toString() ?? 'Ma\'lumot noto\'g\'ri';
        return Failure(msg, statusCode: status, code: 'validation_failed');
      }
    }
    return Failure('Kutilmagan xatolik', statusCode: status);
  }

  @override
  String toString() => 'Failure($statusCode, $message)';
}
