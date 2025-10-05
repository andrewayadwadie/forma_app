import '../storage/secure_storage.dart';
import '../storage/storage_keys.dart';

class TokenHandler {
  TokenHandler._();

  static Future<String?> getUserToken() async {
    try {
      final token =
          await SecureStorage.getInstance().getValue(StorageKeys.accessToken);
      return token;
    } catch (e) {
      return null;
    }
  }

  static setUserToken(String token) async {
    await SecureStorage.getInstance().setValue(StorageKeys.accessToken, token);
  }

  static clearToken() async {
    await SecureStorage.getInstance().deleteValue(StorageKeys.accessToken);
  }
}
