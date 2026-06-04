import 'package:accrue_directory/src/domain/entities/person_document_type.dart';
import 'package:accrue_directory/src/domain/failures/failure.dart';
import 'package:accrue_directory/src/domain/repositories/i_person_document_type_repository.dart';
import 'package:accrue_directory/src/infrastructure/mappers/person_document_type_mapper.dart';
import 'package:accrue_network/accrue_network.dart';
import 'package:fpdart/fpdart.dart';

class HttpPersonDocumentTypeRepository
    with ApiHandlerMixin
    implements IPersonDocumentTypeRepository {
  const HttpPersonDocumentTypeRepository(this._client);

  final HttpClient _client;

  @override
  Future<Either<Failure, List<PersonDocumentType>>> findByCountryCode(
    String countryCode,
  ) {
    return performApiCall<List<PersonDocumentType>>(() async {
      final response = await _client.get<Map<String, dynamic>>(
        '$kUrl/api/v1/person-document-type/all-by-country-code/$countryCode',
      );
      return (response['data'] as List<dynamic>)
          .map(
            (json) =>
                PersonDocumentTypeMapper.fromJson(json as Map<String, dynamic>),
          )
          .toList();
    });
  }
}
