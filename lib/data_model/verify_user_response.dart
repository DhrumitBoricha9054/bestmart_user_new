import 'dart:convert';

class VerifyUserResponse {
  bool? result;
  String? message;
  User? user;

  VerifyUserResponse({this.result, this.message, this.user});

  VerifyUserResponse.fromJson(Map<String, dynamic> json) {
    result = json['result'];
    message = json['message'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['result'] = this.result;
    data['message'] = this.message;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class User {
  String? name;
  String? phone;
  String? email;
  String? accessToken;
  String? emailVerifiedAt;
  int? verificationCode;
  String? updatedAt;
  String? createdAt;
  int? id;

  User(
      {this.name,
        this.phone,
        this.email,
        this.accessToken,
        this.emailVerifiedAt,
        this.verificationCode,
        this.updatedAt,
        this.createdAt,
        this.id});

  User.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    phone = json['phone'];
    email = json['email'];
    accessToken = json['access_token'];
    emailVerifiedAt = json['email_verified_at'];
    // Updated to handle both int and String types for verificationCode
    verificationCode = json['verification_code'] != null
        ? int.tryParse(json['verification_code'].toString())
        : null;
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['phone'] = this.phone;
    data['email'] = this.email;
    data['access_token'] = this.accessToken;
    data['email_verified_at'] = this.emailVerifiedAt;
    data['verification_code'] = this.verificationCode;
    data['updated_at'] = this.updatedAt;
    data['created_at'] = this.createdAt;
    data['id'] = this.id;
    return data;
  }
}


// Function to parse JSON response
VerifyUserResponse verifyUserResponseFromJson(String str) =>
    VerifyUserResponse.fromJson(json.decode(str));

String verifyUserResponseToJson(VerifyUserResponse data) =>
    json.encode(data.toJson());
