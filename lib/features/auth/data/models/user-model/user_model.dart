// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const UserModel._();

  const factory UserModel({
    @JsonKey(name: "_id") String? id,
    String? phone,
    String? name,
    String? referralCode,
    String? language,
    String? email,
    String? role,
    String? token,
    String? gender,
    String? profileImage,
    bool? notificationEnabled,
    bool? receiveMarketingMessages,
    String? birthDate,
  }) = _UserModel;
  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
