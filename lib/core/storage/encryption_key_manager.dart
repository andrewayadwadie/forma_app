import 'dart:math';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class EncryptionKeyManager {
  static const _keyName = 'hiveEncryptionKey';
  static final _secureStorage = FlutterSecureStorage();

  static Future<List<int>> getEncryptionKey() async {
    final keyString = await _secureStorage.read(key: _keyName);
    if (keyString != null) {
      return keyString.split(',').map(int.parse).toList();
    } else {
      final key = List<int>.generate(32, (i) => Random.secure().nextInt(256));
      await _secureStorage.write(key: _keyName, value: key.join(','));
      return key;
    }
  }
}
