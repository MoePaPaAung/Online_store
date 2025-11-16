import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  final String email;
  final String username;
  final String password;
  final String phone;

  UserModel(this.email, this.username, this.password, this.phone);

  factory UserModel.fromJson(Map<String, dynamic> json) =>  _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}
