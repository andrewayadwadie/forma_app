import 'dart:io';

import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../core/errors/exception.dart';

class NetworkUtils {
  static List<MapEntry<String, MultipartFile>> getImagesFiles(
      {required Map body,
      String? key,
      required FormData formData,
      required List<MapEntry<String, MultipartFile>> files}) {
    body.forEach((innerKey, value) {
      String path = key == null ? innerKey : "$key[$innerKey]";

      if (value is Map) {
        getImagesFiles(
            formData: formData, body: value, files: files, key: path);
      } else if (value is File) {
        files.add(MapEntry(path, convertToMultiPart(value)));
        formData.fields.removeWhere((MapEntry element) {
          if (element.key == path) {
            return true;
          }
          return false;
        });
      } else if (value is List<Map>) {
        for (int i = 0; i < value.length; i++) {
          getImagesFiles(
              formData: formData,
              body: value[i],
              files: files,
              key: "$path[$i]");
        }
      } else if (value is List<File>) {
        for (int i = 0; i < value.length; i++) {
          files.add(MapEntry("$path[]", convertToMultiPart(value[i])));
          formData.fields.removeWhere((MapEntry element) {
            if (element.key == path) {
              return true;
            }
            return false;
          });
        }
      }
    });

    return files;
  }

  static MultipartFile convertToMultiPart(File file) {
    return MultipartFile.fromFileSync(file.path,
        filename: file.path.split("/").last);
  }

  static Future networkExceptions(DioException exception) async {
    final bool hasConnection = await InternetConnectionChecker().hasConnection;
    if (!hasConnection) throw const ConnectivityException();
    if (exception.type == DioExceptionType.receiveTimeout ||
        exception.type == DioExceptionType.connectionTimeout ||
        exception.type == DioExceptionType.sendTimeout) {
      throw const ConnectivityException();
    }
    if (exception.response?.statusCode == 409) {
      throw UnprocessableContent(errorMsg(exception.response));
    }
    if (exception.response?.statusCode == 401) {
      throw const UnAuthorizeException();
    } else if (exception.response?.statusCode == 500) {
      throw const ServerException();
    } else if (exception.response?.statusCode == 422 ||
        exception.type == DioExceptionType.badResponse) {
      throw UnprocessableContent(errorMsg(exception.response));
    } else if (exception.response?.statusCode == 404) {
      throw const NotFoundException();
    } else if (exception.response?.statusCode == 400) {
      throw UnprocessableContent(errorMsg(exception.response));
    } else if (exception.response?.statusCode == 403) {
      throw UnprocessableContent(errorMsg(exception.response));
    } else {
      debugPrint("UnCaughtException ${exception.error}");
      throw const UnCaughtException();
    }
  }

  static String? errorMsg(Response? response) {
    if (response?.data['details'] != null) {
      String? errors = response?.data['details'][0]["message"];

      return errors;
    } else if (response?.data['message'] != null) {
      return response?.data['message'];
    }
    return null;
  }
}
