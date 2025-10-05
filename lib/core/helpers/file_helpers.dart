import 'package:dio/dio.dart';
import 'file_encrypt_manager.dart';
import 'package:path_provider/path_provider.dart';

class FileHelper {
  /// Downloads a file from a URL, encrypts it, and saves it locally.
  static Future<String> downloadAndEncryptFile(
      String url, String fileName, Function(int, int) onProgress) async {
    try {
      // Get the app's documents directory
      final directory = await getApplicationDocumentsDirectory();

      // Define the file path
      final filePath = '${directory.path}/$fileName';

      // Download the file
      final dio = Dio();
      final response = await dio.download(
        url,
        filePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            // Call the progress callback with the progress percentage
            onProgress(received, total);
          }
        },
      );

      if (response.statusCode == 200) {
        // Encrypt the downloaded file
        await FileEncryptionHelper.encryptFile(filePath);
        return filePath; // Return the local encrypted file path
      } else {
        throw Exception('Failed to download file');
      }
    } catch (e) {
      throw Exception('Error downloading and encrypting file: $e');
    }
  }
}
