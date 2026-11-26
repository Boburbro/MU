import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/company.dart';

part 'company_model.freezed.dart';
part 'company_model.g.dart';

@freezed
abstract class CompanyModel with _$CompanyModel {
  const CompanyModel._();

  const factory CompanyModel({
    required int id,
    required int ownerId,
    required String name,
    @Default('') String description,
    @Default('') String city,
    @Default('') String website,
  }) = _CompanyModel;

  factory CompanyModel.fromJson(Map<String, dynamic> json) => _$CompanyModelFromJson(json);

  Company toEntity() => Company(
    id: id,
    ownerId: ownerId,
    name: name,
    description: description,
    city: city,
    website: website,
  );
}
