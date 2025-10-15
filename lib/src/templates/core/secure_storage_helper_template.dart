/// Template for secure_storage_helper.dart file
class SecureStorageHelperTemplate {
  static String get content => '''
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'database_keys.dart';

class SecureStorageHelper {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  static Future<void> setString(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  static Future<String?> getString(String key) async {
    return await _storage.read(key: key);
  }

  static Future<void> remove(String key) async {
    await _storage.delete(key: key);
  }

  static Future<void> clear() async {
    await _storage.deleteAll();
  }

  // Convenience methods for common keys
  static Future<void> setUserToken(String token) async {
    await setString(DatabaseKeys.userToken, token);
  }

  static Future<String?> getUserToken() async {
    return await getString(DatabaseKeys.userToken);
  }

  static Future<void> removeUserToken() async {
    await remove(DatabaseKeys.userToken);
  }
}
''';
}
