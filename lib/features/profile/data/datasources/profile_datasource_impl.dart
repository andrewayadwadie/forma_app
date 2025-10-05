import 'dart:io';

import 'package:dio/dio.dart';
import '../../../../core/network/api_strings.dart';
import '../../../../core/network/network_interface.dart';
import '../../domain/usecase/update_user_profile_usecase.dart';
import 'package:injectable/injectable.dart';

import 'base_profile_datasource.dart';

@Injectable(as: BaseProfileDataSource)
class ProfileDataSourceImpl implements BaseProfileDataSource {
  final BaseNetwork _network;
  ProfileDataSourceImpl(this._network);
  @override
  Future getUserProfile(String id) async {
    return await _network.get("${ApiStrings.users}/$id");
  }

  @override
  Future logout() async {
    return await _network.post(ApiStrings.logout);
  }

  @override
  Future updateUserProfile(UpdateProfileParams params) async {
    Map<String, dynamic> data = {
      if (params.name != null) "name": params.name,
      if (params.email != null) "email": params.email,
      if (params.phone != null) "phone": params.phone,
      if (params.birthDate != null) "birthDate": params.birthDate,
      if (params.fcmToken != null) "fcmToken": params.fcmToken
    };

    FormData? formData;
    if (params.image != null) {
      FormData formData = FormData.fromMap({"data": data});
      formData.files
          .add(MapEntry("profileImage", convertToMultiPart(params.image!)));
    }
    return await _network.put("${ApiStrings.users}/${params.userId}",
        data: params.image != null ? formData! : data);
  }
}

MultipartFile convertToMultiPart(File file) {
  return MultipartFile.fromFileSync(file.path,
      filename: file.path.split("/").last);
}
