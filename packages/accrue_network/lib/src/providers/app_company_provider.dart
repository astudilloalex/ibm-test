import 'package:accrue_storage/accrue_storage.dart';

abstract class CompanyProvider {
  const CompanyProvider();

  Future<String?> getCompanyCode();
}

class AppCompanyProvider implements CompanyProvider {
  const AppCompanyProvider(this._storageService);

  final SecureStorageService _storageService;

  @override
  Future<String?> getCompanyCode() {
    return _storageService.getCompanyCode();
  }
}
