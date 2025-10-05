import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import '../di/injection.dart';
import '../flavors/base_app_flavor.dart';
import 'network_helper.dart';
import 'token_handler.dart';
import 'package:injectable/injectable.dart';
import 'package:network_logger/network_logger.dart';

import '../storage/secure_storage.dart';
import '../storage/storage_keys.dart';
import 'network_interface.dart';

@LazySingleton(as: BaseNetwork)
class DioHelper implements BaseNetwork {
  final Dio dio = Dio();

  DioHelper() {
    dio.options.baseUrl = getIt.get<BaseAppFlavor>().baseUrl;
    dio.options.receiveDataWhenStatusError = true;
    dio.options.connectTimeout = const Duration(seconds: 15);
    dio.options.receiveTimeout = const Duration(seconds: 15);

    dio.interceptors.add(DioNetworkLogger());
  }
  _buildHeader() async {
    String? token = await TokenHandler.getUserToken();
    String langCode =
        await getIt.get<SecureStorage>().getValue(StorageKeys.activeLocale) ??
            'en';
    dio.options.headers = {
      if (token != null) "Authorization": "Bearer $token",
      "content-language": langCode,
    };
  }

  @override
  Future get(String endPoint, {Map<String, dynamic>? queryParameters}) async {
    try {
      await _buildHeader();
      final response = await dio.get(
          getIt.get<BaseAppFlavor>().baseUrl + endPoint,
          queryParameters: queryParameters);
      log("url : ${getIt.get<BaseAppFlavor>().baseUrl + endPoint}");
      return response.data;
    } on DioException catch (error) {
      throw await NetworkUtils.networkExceptions(error);
    }
  }

  @override
  Future delete(String endPoint, int id) async {
    try {
      await _buildHeader();
      final response = await dio
          .delete("${getIt.get<BaseAppFlavor>().baseUrl}$endPoint$id/");

      return response.data;
    } on DioException catch (error) {
      throw await NetworkUtils.networkExceptions(error);
    }
  }

  @override
  Future post(String endPoint,
      {Map<String, dynamic>? data, ProgressCallback? progressCallback}) async {
    try {
      await _buildHeader();
      final response = await dio.post(endPoint,
          data: data, onReceiveProgress: progressCallback);

      return response.data;
    } on DioException catch (error) {
      log("error $error");
      throw await NetworkUtils.networkExceptions(error);
    }
  }

  @override
  Future update(String endPoint, {Map<String, dynamic>? data}) async {
    try {
      await _buildHeader();
      final response = await dio.patch(endPoint, data: data);

      return response.data;
    } on DioException catch (error) {
      throw await NetworkUtils.networkExceptions(error);
    }
  }

  @override
  Future uploadImages(String endPoint, Map<String, File> data) async {
    try {
      await _buildHeader();
      FormData formData = FormData.fromMap(data);
      formData.files.add(MapEntry(data.entries.first.key,
          await MultipartFile.fromFile(data.entries.first.value.path)));
      final response = await dio.post(endPoint, data: formData);

      return response.data;
    } on DioException catch (error) {
      throw await NetworkUtils.networkExceptions(error);
    }
  }

  @override
  Future put(String endPoint, {data}) async {
    try {
      await _buildHeader();
      final response = await dio.put(endPoint, data: data);

      return response.data;
    } on DioException catch (error) {
      throw await NetworkUtils.networkExceptions(error);
    }
  }
}
