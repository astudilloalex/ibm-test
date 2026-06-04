import 'package:accrue_directory/src/domain/entities/country.dart';
import 'package:accrue_directory/src/domain/failures/failure.dart';
import 'package:accrue_directory/src/domain/repositories/i_country_repository.dart';
import 'package:accrue_directory/src/infrastructure/mappers/country_mapper.dart';
import 'package:accrue_network/accrue_network.dart';
import 'package:fpdart/fpdart.dart';

class HttpCountryRepository with ApiHandlerMixin implements ICountryRepository {
  const HttpCountryRepository(this._client);

  final HttpClient _client;

  @override
  Future<Either<Failure, List<Country>>> findAll() {
    return performApiCall<List<Country>>(() async {
      final response = await _client.get<Map<String, dynamic>>(
        '$kUrl/api/v1/country/all',
      );
      return (response['data'] as List<dynamic>)
          .map((json) => CountryMapper.fromJson(json as Map<String, dynamic>))
          .toList();
    });
  }
}
