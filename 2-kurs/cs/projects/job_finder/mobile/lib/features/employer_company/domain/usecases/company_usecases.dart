import '../entities/company.dart';
import '../repositories/company_repository.dart';

class GetMyCompanyUseCase {
  const GetMyCompanyUseCase(this._repo);
  final CompanyRepository _repo;

  Future<Company?> call() => _repo.get();
}

class SaveMyCompanyUseCase {
  const SaveMyCompanyUseCase(this._repo);
  final CompanyRepository _repo;

  Future<Company> call({
    required String name,
    String description = '',
    String city = '',
    String website = '',
  }) => _repo.save(
    name: name.trim(),
    description: description.trim(),
    city: city.trim(),
    website: website.trim(),
  );
}
