import 'package:accrue_directory/src/domain/entities/person_document_type.dart';
import 'package:accrue_directory/src/domain/failures/failure.dart';
import 'package:fpdart/fpdart.dart';

abstract class IPersonDocumentTypeRepository {
  const IPersonDocumentTypeRepository();

  Future<Either<Failure, List<PersonDocumentType>>> findByCountryCode(
    String countryCode,
  );
}
