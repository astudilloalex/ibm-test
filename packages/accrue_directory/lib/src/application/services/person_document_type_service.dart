import 'package:accrue_directory/src/domain/constants/directory_error.dart';
import 'package:accrue_directory/src/domain/entities/person_document_type.dart';
import 'package:accrue_directory/src/domain/failures/failure.dart';
import 'package:accrue_directory/src/domain/repositories/i_person_document_type_repository.dart';
import 'package:app_logging/app_logging.dart';
import 'package:fpdart/fpdart.dart';

class PersonDocumentTypeService {
  const PersonDocumentTypeService(this._repository);

  final IPersonDocumentTypeRepository _repository;

  Future<Either<Failure, List<PersonDocumentType>>> getByCountryCode(
    String countryCode,
  ) async {
    try {
      return await _repository.findByCountryCode(countryCode);
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.errorGettingPersonDocumentTypes,
        name: 'Service',
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.errorGettingPersonDocumentTypes,
          error: e,
          message: e.toString(),
          stackTrace: stackTrace,
        ),
      );
    }
  }
}
