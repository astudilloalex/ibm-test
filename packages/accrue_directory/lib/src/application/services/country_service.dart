import 'package:accrue_directory/src/domain/constants/directory_error.dart';
import 'package:accrue_directory/src/domain/entities/country.dart';
import 'package:accrue_directory/src/domain/failures/failure.dart';
import 'package:accrue_directory/src/domain/repositories/i_country_repository.dart';
import 'package:app_logging/app_logging.dart';
import 'package:fpdart/fpdart.dart';

class CountryService {
  const CountryService(this._repository);

  final ICountryRepository _repository;

  Future<Either<Failure, List<Country>>> getAll() async {
    try {
      return await _repository.findAll();
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.errorGettingCountries,
        name: 'Service',
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.errorGettingCountries,
          error: e,
          message: e.toString(),
          stackTrace: stackTrace,
        ),
      );
    }
  }
}
