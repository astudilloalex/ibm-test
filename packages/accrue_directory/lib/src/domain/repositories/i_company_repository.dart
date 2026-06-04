import 'package:accrue_directory/src/domain/entities/company.dart';
import 'package:accrue_directory/src/domain/failures/failure.dart';
import 'package:fpdart/fpdart.dart';

abstract class ICompanyRepository {
  const ICompanyRepository();

  Future<Either<Failure, Company>> create(Company company);

  Future<Either<Failure, List<Company>>> findAll();
}
