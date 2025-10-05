// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: json['_id'] as String?,
      phone: json['phone'] as String?,
      name: json['name'] as String?,
      referralCode: json['referralCode'] as String?,
      language: json['language'] as String?,
      email: json['email'] as String?,
      role: json['role'] as String?,
      token: json['token'] as String?,
      gender: json['gender'] as String?,
      profileImage: json['profileImage'] as String?,
      notificationEnabled: json['notificationEnabled'] as bool?,
      receiveMarketingMessages: json['receiveMarketingMessages'] as bool?,
      birthDate: json['birthDate'] as String?,
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'phone': instance.phone,
      'name': instance.name,
      'referralCode': instance.referralCode,
      'language': instance.language,
      'email': instance.email,
      'role': instance.role,
      'token': instance.token,
      'gender': instance.gender,
      'profileImage': instance.profileImage,
      'notificationEnabled': instance.notificationEnabled,
      'receiveMarketingMessages': instance.receiveMarketingMessages,
      'birthDate': instance.birthDate,
    };
