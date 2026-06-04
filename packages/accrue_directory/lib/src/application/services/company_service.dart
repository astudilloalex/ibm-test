import 'package:accrue_directory/src/domain/constants/directory_error.dart';
import 'package:accrue_directory/src/domain/entities/company.dart';
import 'package:accrue_directory/src/domain/failures/failure.dart';
import 'package:accrue_directory/src/domain/repositories/i_company_repository.dart';
import 'package:app_logging/app_logging.dart';
import 'package:fpdart/fpdart.dart';

class CompanyService {
  const CompanyService(this._repository);

  final ICompanyRepository _repository;

  Future<Either<Failure, Company>> create(Company company) async {
    try {
      return await _repository.create(company);
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.errorCreatingCompany,
        name: 'Service',
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.errorCreatingCompany,
          error: e,
          message: e.toString(),
          stackTrace: stackTrace,
        ),
      );
    }
  }

  Future<Either<Failure, List<Company>>> getAll() async {
    try {
      return await _repository.findAll();
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.errorGettingCompanies,
        name: 'Service',
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.errorGettingCompanies,
          error: e,
          message: e.toString(),
          stackTrace: stackTrace,
        ),
      );
    }
  }
}
