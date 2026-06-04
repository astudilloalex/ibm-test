import 'package:accrue_directory/src/domain/entities/company.dart';
import 'package:accrue_directory/src/domain/failures/failure.dart';
import 'package:accrue_directory/src/domain/repositories/i_company_repository.dart';
import 'package:accrue_directory/src/infrastructure/mappers/company_mapper.dart';
import 'package:accrue_network/accrue_network.dart';
import 'package:fpdart/fpdart.dart';

class HttpCompanyRepository with ApiHandlerMixin implements ICompanyRepository {
  const HttpCompanyRepository(this._client);

  final HttpClient _client;

  @override
  Future<Either<Failure, Company>> create(Company company) {
    return performApiCall<Company>(() async {
      final response = await _client.post<Map<String, dynamic>>(
        '$kUrl/api/v1/company/create',
        data: CompanyMapper.jsonToCreate(company),
      );
      return CompanyMapper.fromJson(response['data'] as Map<String, dynamic>);
    });
  }

  @override
  Future<Either<Failure, List<Company>>> findAll() {
    return performApiCall<List<Company>>(() async {
      final response = await _client.get<Map<String, dynamic>>(
        '$kUrl/api/v1/company/all',
      );
      return (response['data'] as List<dynamic>)
          .map((json) => CompanyMapper.fromJson(json as Map<String, dynamic>))
          .toList();
    });
  }
}
