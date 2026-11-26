import '../entities/company.dart';

abstract class CompanyRepository {
  /// Kompaniya hali yaratilmagan bo'lsa `null`.
  Future<Company?> get();
  Future<Company> save({
    required String name,
    required String description,
    required String city,
    required String website,
  });
}
