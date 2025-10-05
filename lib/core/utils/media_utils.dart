import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

class MediaUtils {
  static Future<File?> getImage(
      {FileType? type, bool useCamera = false}) async {
    if (useCamera) {
      // Use the camera to capture an image
      final ImagePicker picker = ImagePicker();
      final XFile? photo = await picker.pickImage(source: ImageSource.camera);

      if (photo != null) {
        return File(photo.path);
      } else {
        return null; // User canceled the camera action
      }
    } else {
      // Pick an image from the gallery or file picker
      FilePickerResult? result = await FilePicker.platform
          .pickFiles(allowMultiple: false, type: type ?? FileType.media);

      if (result != null) {
        List<File> files = result.paths.map((path) => File("$path")).toList();
        return files.first;
      } else {
        return null; // User canceled the file picker
      }
    }
  }
}
