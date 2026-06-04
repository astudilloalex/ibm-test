import 'package:accrue_storage/src/domain/repositories/i_secure_repository.dart';
import 'package:accrue_storage/src/infrastructure/data_sources/secure_storage_data_source.dart';

class SecureRepository implements ISecureRepository {
  const SecureRepository(this._secureStorage);

  final SecureStorageDataSource _secureStorage;

  @override
  Future<void> clear() {
    return _secureStorage.clear();
  }

  @override
  Future<void> delete(String key) {
    return _secureStorage.delete(key);
  }

  @override
  Future<Iterable<String>> getKeys() {
    return _secureStorage.getKeys();
  }

  @override
  Future<String?> read(String key) {
    return _secureStorage.read(key);
  }

  @override
  Future<void> write(String key, String value) {
    return _secureStorage.write(key, value);
  }
}
