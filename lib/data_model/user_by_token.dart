// To parse this JSON data, do
//
//     final userByTokenResponse = userByTokenResponseFromJson(jsonString);

import 'dart:convert';

UserByTokenResponse userByTokenResponseFromJson(String str) =>
    UserByTokenResponse.fromJson(json.decode(str));

String userByTokenResponseToJson(UserByTokenResponse data) =>
    json.encode(data.toJson());

class UserByTokenResponse {
  UserByTokenResponse(
      {this.result,
      required this.id,
      required this.name,
      required this.email,
      this.avatar,
      required this.avatar_original,
      required this.phone,
      required this.referralPoint,
      required this.referral_code,
      this.userPackageId,
      required this.isSeller});

  bool? result;
  int id;
  String name;
  String email;
  String? avatar;
  String avatar_original;
  String phone;
  String referral_code;
  String referralPoint;
  String? userPackageId;
  bool isSeller;

  factory UserByTokenResponse.fromJson(Map<String, dynamic> json) =>
      UserByTokenResponse(
        result: json["result"] == null ? null : json["result"],
        id: json["id"] == null ? null : json["id"],
        name: json["name"] == null ? null : json["name"],
        email: json["email"] == null ? null : json["email"],
        avatar: json["avatar"] == null ? null : json["avatar"],
        avatar_original:
            json["avatar_original"] == null ? null : json["avatar_original"],
        phone: json["phone"] == null ? null : json["phone"],
        referralPoint: json["referral_point"] == null ? null : json["referral_point"],
        referral_code: json["referral_code"] == null ? null : json["referral_code"],
        userPackageId: json["user_package_id"] == null
            ? null
            : json["user_package_id"].toString(),
        isSeller: json["isSeller"] ?? false,
      );

  Map<String, dynamic> toJson() => {
        "result": result == null ? null : result,
        "id": id == null ? null : id,
        "name": name == null ? null : name,
        "email": email == null ? null : email,
        "avatar": avatar == null ? null : avatar,
        "avatar_original": avatar_original == null ? null : avatar_original,
        "phone": phone == null ? null : phone,
        "referral_point": referralPoint == null ? null : referralPoint,
        "referral_code": referral_code == null ? null : referral_code,
        "user_package_id": userPackageId == null ? null : userPackageId,
        "isSeller": isSeller,
      };
}
