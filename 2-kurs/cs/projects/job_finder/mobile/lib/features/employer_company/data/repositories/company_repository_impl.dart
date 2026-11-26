import '../../../../core/error/failure.dart';
import '../../domain/entities/company.dart';
import '../../domain/repositories/company_repository.dart';
import '../datasources/company_remote_datasource.dart';

class CompanyRepositoryImpl implements CompanyRepository {
  const CompanyRepositoryImpl(this._remote);
  final CompanyRemoteDataSource _remote;

  @override
  Future<Company?> get() async {
    try {
      return (await _remote.get()).toEntity();
    } on Failure catch (e) {
      if (e.isNotFound) return null;
      rethrow;
    }
  }

  @override
  Future<Company> save({
    required String name,
    required String description,
    required String city,
    required String website,
  }) async => (await _remote.save({
    'name': name,
    'description': description,
    'city': city,
    'website': website,
  })).toEntity();
}
