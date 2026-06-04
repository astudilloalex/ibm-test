import 'package:accrue_storage/src/domain/repositories/i_secure_repository.dart';

class SecureStorageService {
  const SecureStorageService(this._repository);

  final ISecureRepository _repository;

  static String? _accessToken;

  Future<void> saveRefreshToken(String refreshToken) {
    return _repository.write('refreshToken', refreshToken);
  }

  Future<String?> getRefreshToken() {
    return _repository.read('refreshToken');
  }

  Future<void> saveAccessToken(String accessToken) {
    _accessToken = accessToken;
    return _repository.write('accessToken', accessToken);
  }

  Future<String?> getAccessToken() async {
    return _accessToken ??= await _repository.read('accessToken');
  }

  Future<void> saveCompanyCode(String companyCode) {
    return _repository.write('companyCode', companyCode);
  }

  Future<String?> getCompanyCode() {
    return _repository.read('companyCode');
  }

  Future<void> clearCompanyCode() {
    return _repository.delete('companyCode');
  }

  Future<void> clearTokens() async {
    _accessToken = null;
    await _repository.delete('accessToken');
    await _repository.delete('refreshToken');
    await clearCompanyCode();
  }
}
