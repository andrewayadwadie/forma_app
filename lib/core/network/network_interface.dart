import 'dart:io';

import 'package:dio/dio.dart';

abstract class BaseNetwork {
  Future get(String endPoint, {Map<String, dynamic>? queryParameters});
  Future post(String endPoint,
      {Map<String, dynamic>? data, ProgressCallback? progressCallback});
  Future delete(String endPoint, int id);
  Future update(String endPoint, {Map<String, dynamic>? data});
  Future put(String endPoint, {dynamic data});
  Future uploadImages(String endPoint, Map<String, File> data);
}
