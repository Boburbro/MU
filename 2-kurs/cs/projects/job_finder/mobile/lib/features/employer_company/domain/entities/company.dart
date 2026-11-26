import 'package:freezed_annotation/freezed_annotation.dart';

part 'company.freezed.dart';

@freezed
abstract class Company with _$Company {
  const factory Company({
    required int id,
    required int ownerId,
    required String name,
    @Default('') String description,
    @Default('') String city,
    @Default('') String website,
  }) = _Company;
}
