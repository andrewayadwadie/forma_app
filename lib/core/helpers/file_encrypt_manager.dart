import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class FileEncryptionHelper {
  static final _storage = FlutterSecureStorage();

  /// Generate a new encryption key and store it securely
  static Future<void> generateAndStoreEncryptionKey() async {
    final key = encrypt.Key.fromLength(32); // AES-256
    await _storage.write(
        key: 'encryption_key', value: base64.encode(key.bytes));
  }

  /// Retrieve the encryption key from secure storage
  static Future<encrypt.Key> getEncryptionKey() async {
    final keyString = await _storage.read(key: 'encryption_key');
    if (keyString == null) {
      throw Exception('Encryption key not found');
    }
    return encrypt.Key.fromBase64(keyString);
  }

  /// Encrypt a file
  static Future<void> encryptFile(String filePath) async {
    final key = await getEncryptionKey();
    final iv = encrypt.IV.fromLength(16); // Random IV for AES-CBC

    final file = File(filePath);
    final bytes = await file.readAsBytes();

    final encrypter =
        encrypt.Encrypter(encrypt.AES(key, mode: encrypt.AESMode.cbc));

    final encrypted = encrypter.encryptBytes(bytes, iv: iv);

    // Save the encrypted file with IV prepended
    final encryptedFile = File(filePath);
    await encryptedFile.writeAsBytes(iv.bytes + encrypted.bytes);
  }

  /// Decrypt a file
  static Future<void> decryptFile(String filePath) async {
    try {
      final key = await getEncryptionKey();
      log("key is: ${key.length}");
      final file = File(filePath);
      log("key is: $file");
      final encryptedBytes = await file.readAsBytes();

      // Extract IV from the first 16 bytes of the encrypted data
      final iv = encrypt.IV(encryptedBytes.sublist(0, 16));
      final encryptedData =
          encryptedBytes.sublist(16); // Remaining bytes are encrypted data

      final encrypter =
          encrypt.Encrypter(encrypt.AES(key, mode: encrypt.AESMode.cbc));

      // Decrypt the data
      final decrypted =
          encrypter.decryptBytes(encrypt.Encrypted(encryptedData), iv: iv);

      // Save the decrypted file
      await file.writeAsBytes(decrypted);
      log('File decrypted successfully: $filePath');
    } catch (e) {
      log("Error from decryptFile: $e");
    }
  }
}
