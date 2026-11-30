import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'storage_keys.dart';
import 'package:injectable/injectable.dart';

@singleton
class SecureStorage {
  static SecureStorage? _instance;

  final _storage = const FlutterSecureStorage();

  static SecureStorage getInstance() {
    return _instance ??= SecureStorage();
  }

  Future<void> setValue(StorageKeys key, String? value) async {
    await _storage.write(key: key.key, value: value);
  }

  Future<String?> getValue(StorageKeys key) async {
    return await _storage.read(key: key.key);
  }

  Future<void> deleteValue(StorageKeys key) async {
    return await _storage.delete(key: key.key);
  }

  Future<void> deleteAll() async {
    await _storage.deleteAll();
  }

  Future<Locale> get locale async {
    String? langCode = await getValue(StorageKeys.activeLocale);
    if (langCode != null) {
      if (langCode == "ar") {
        return const Locale('ar', 'EG');
      } else {
        return const Locale('en', 'US');
      }
    } else {
      setValue(StorageKeys.activeLocale,
          WidgetsBinding.instance.platformDispatcher.locale.languageCode);
      if (WidgetsBinding.instance.platformDispatcher.locale.languageCode ==
          "en") {
        return const Locale('en', 'US');
      } else {
        return const Locale('ar', 'EG');
      }
    }
  }

  void toggleLocal(BuildContext context) {
    if (context.locale.languageCode == "en") {
      setValue(StorageKeys.activeLocale, "ar");
      context.setLocale(Locale('ar', 'EG'));
    } else {
      setValue(StorageKeys.activeLocale, "en");
      context.setLocale(Locale('en', 'US'));
    }
  }

  Future<String?> get userId async {
    String? usetId = await getValue(StorageKeys.userId);
    if (usetId != null) {
      return usetId;
    } else {
      return "";
    }
  }
}
