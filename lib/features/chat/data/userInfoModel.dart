import 'package:json_annotation/json_annotation.dart';
part 'userInfoModel.g.dart';

@JsonSerializable()
class UserInfoModel {
  String uid;
  String user_name;
  String email;
  String phone;
  String image;
  String password;
  UserInfoModel(this.uid, this.user_name, this.email, this.phone, this.image,
      this.password);

  factory UserInfoModel.fromJson(Map<String, dynamic> json) =>
      _$UserInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserInfoModelToJson(this);
}
