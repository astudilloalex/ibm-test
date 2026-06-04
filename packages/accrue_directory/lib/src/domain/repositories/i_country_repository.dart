import 'package:accrue_directory/src/domain/entities/country.dart';
import 'package:accrue_directory/src/domain/failures/failure.dart';
import 'package:fpdart/fpdart.dart';

abstract class ICountryRepository {
  const ICountryRepository();

  Future<Either<Failure, List<Country>>> findAll();
}
