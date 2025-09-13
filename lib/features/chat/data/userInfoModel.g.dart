// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'userInfoModel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserInfoModel _$UserInfoModelFromJson(Map<String, dynamic> json) =>
    UserInfoModel(
      json['uid'] as String,
      json['user_name'] as String,
      json['email'] as String,
      json['phone'] as String,
      json['image'] as String,
      json['password'] as String,
    );

Map<String, dynamic> _$UserInfoModelToJson(UserInfoModel instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'user_name': instance.user_name,
      'email': instance.email,
      'phone': instance.phone,
      'image': instance.image,
      'password': instance.password,
    };
