import 'package:accrue_network/src/interceptors/auth_interceptor.dart';
import 'package:accrue_storage/accrue_storage.dart';

class AppTokenProvider implements TokenProvider {
  const AppTokenProvider(this._storageService);

  final SecureStorageService _storageService;

  @override
  Future<String?> getAccessToken() {
    return _storageService.getAccessToken();
  }

  @override
  Future<bool> isTokenExpired() async {
    return false;
  }
}
