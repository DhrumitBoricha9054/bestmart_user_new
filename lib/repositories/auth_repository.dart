import 'dart:convert';
import 'dart:developer';

import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/data_model/common_response.dart';
import 'package:active_ecommerce_flutter/data_model/confirm_code_response.dart';
import 'package:active_ecommerce_flutter/data_model/login_response.dart';
import 'package:active_ecommerce_flutter/data_model/logout_response.dart';
import 'package:active_ecommerce_flutter/data_model/password_confirm_response.dart';
import 'package:active_ecommerce_flutter/data_model/password_forget_response.dart';
import 'package:active_ecommerce_flutter/data_model/resend_code_response.dart';
import 'package:active_ecommerce_flutter/data_model/signup_response.dart';
import 'package:active_ecommerce_flutter/data_model/user_by_token.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../data_model/business_partner_master.dart';
import '../data_model/verify_user_response.dart';

class AuthRepository {
  Future<LoginResponse> getLoginResponse(
      {required String loginBy,
      required String email,
      required String password}) async {
    var post_body = jsonEncode({
      "email": "${email}",
      "password": "$password",
      "identity_matrix": AppConfig.purchase_code,
      "user_type": "customer",
      "device_token": "${device_token.$}",
      "loginBy": "${loginBy}",
    });
    print(post_body);

    Uri url = Uri.parse("${AppConfig.BASE_URL}/auth/login");
    final response = await http.post(url,
        headers: {
          "Accept": "*/*",
          "Content-Type": "application/json",
          "App-Language": app_language.$,
        },
        body: post_body);

    log("URL (getLoginResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    // logError("Login Response => "+response.body);

    return loginResponseFromJson(response.body);
  }

  Future<VerifyUserResponse> verifyUserResponse({required String phone}) async {
    var post_body = jsonEncode({
      "user_type": "customer",
      "phone": "+91${phone.toString().replaceAll(' ', '')}",
    });
    print(post_body);

    Uri url = Uri.parse("${AppConfig.BASE_URL}/auth/isVerifyUser");
    final response = await http.post(url,
        headers: {
          "Accept": "*/*",
          "Content-Type": "application/json",
          "App-Language": app_language.$,
        },
        body: post_body);

    log("URL (verifyUserResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    return verifyUserResponseFromJson(response.body);
  }

  Future<LoginResponse> getSocialLoginResponse(
    @required String social_provider,
    @required String name,
    @required String email,
    @required String provider, {
    access_token = "",
    secret_token = "",
  }) async {
    email = email == ("null") ? "" : email;

    var post_body = jsonEncode({
      "name": name,
      "email": email,
      "provider": "$provider",
      "social_provider": "$social_provider",
      "access_token": "$access_token",
      "secret_token": "$secret_token",
      "device_token": "${device_token.$}",
    });

    print(post_body);
    Uri url = Uri.parse("${AppConfig.BASE_URL}/auth/social-login");
    final response = await http.post(url,
        headers: {
          "Content-Type": "application/json",
          "App-Language": app_language.$,
        },
        body: post_body);

    log("URL (getSocialLoginResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    return loginResponseFromJson(response.body);
  }

  Future<LogoutResponse> getLogoutResponse() async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/auth/logout");
    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer ${access_token.$}",
        "App-Language": app_language.$,
      },
    );

    log("URL (getLogoutResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    return logoutResponseFromJson(response.body);
  }

  Future<CommonResponse> getAccountDeleteResponse() async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/auth/account-deletion");

    print(url.toString());

    print("Bearer ${access_token.$}");
    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer ${access_token.$}",
        "App-Language": app_language.$,
      },
    );

    log("URL (getAccountDeleteResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    return commonResponseFromJson(response.body);
  }

  Future<SignupResponse> getSignupResponse(
    @required String name,
    @required String email,
    @required String phone,
    @required String password,
    @required String passowrd_confirmation,
    @required String pincode,
    @required int location_id,
  ) async {
    var post_body = jsonEncode({
      "name": "$name",
      "email": "${email}",
      "phone": "+91${phone.toString().replaceAll(' ', '')}",
      "password": "$password",
      "password_confirmation": "${passowrd_confirmation}",
      "register_by": "phone",
      "pincode": "$pincode",
      "location_id": "$location_id",
    });

    print("Register params " + post_body);

    Uri url = Uri.parse("${AppConfig.BASE_URL}/auth/signup");
    final response = await http.post(url,
        headers: {
          "Content-Type": "application/json",
          "App-Language": app_language.$,
        },
        body: post_body);

    log("URL (getSignupResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    return signupResponseFromJson(response.body);
  }

  Future<ResendCodeResponse> getResendCodeResponse(
      @required int user_id, @required String verify_by) async {
    var post_body =
        jsonEncode({"user_id": "$user_id", "register_by": "$verify_by"});

    Uri url = Uri.parse("${AppConfig.BASE_URL}/auth/resend_code");
    final response = await http.post(url,
        headers: {
          "Content-Type": "application/json",
          "App-Language": app_language.$,
        },
        body: post_body);

    log("URL (getResendCodeResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    return resendCodeResponseFromJson(response.body);
  }

  Future<ConfirmCodeResponse> getConfirmCodeResponse(
      @required int user_id, @required String verification_code) async {
    var post_body = jsonEncode(
        {"user_id": "$user_id", "verification_code": "$verification_code"});

    Uri url = Uri.parse("${AppConfig.BASE_URL}/auth/confirm_code");
    final response = await http.post(url,
        headers: {
          "Content-Type": "application/json",
          "App-Language": app_language.$,
        },
        body: post_body);

    log("URL (getConfirmCodeResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    return confirmCodeResponseFromJson(response.body);
  }

  Future<PasswordForgetResponse> getPasswordForgetResponse(
      @required String email_or_phone, @required String send_code_by) async {
    var post_body = jsonEncode(
        {"email_or_phone": "$email_or_phone", "send_code_by": "$send_code_by"});

    Uri url = Uri.parse(
      "${AppConfig.BASE_URL}/auth/password/forget_request",
    );

    print(url.toString());
    print(post_body.toString());

    final response = await http.post(url,
        headers: {
          "Content-Type": "application/json",
          "App-Language": app_language.$,
        },
        body: post_body);

    log("URL (getPasswordForgetResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    //print(response.body.toString());

    return passwordForgetResponseFromJson(response.body);
  }

  Future<PasswordConfirmResponse> getPasswordConfirmResponse(
      @required String verification_code, @required String password) async {
    var post_body = jsonEncode(
        {"verification_code": "$verification_code", "password": "$password"});

    Uri url = Uri.parse(
      "${AppConfig.BASE_URL}/auth/password/confirm_reset",
    );
    final response = await http.post(url,
        headers: {
          "Content-Type": "application/json",
          "App-Language": app_language.$,
        },
        body: post_body);

    log("URL (getPasswordConfirmResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    return passwordConfirmResponseFromJson(response.body);
  }

  Future<ResendCodeResponse> getPasswordResendCodeResponse(
      {required String email_or_code, required String verify_by}) async {
    var post_body = jsonEncode(
        {"email_or_code": "$email_or_code", "verify_by": "$verify_by"});

    Uri url = Uri.parse("${AppConfig.BASE_URL}/auth/password/resend_code");
    final response = await http.post(url,
        headers: {
          "Content-Type": "application/json",
          "App-Language": app_language.$,
        },
        body: post_body);

    log("URL (getPasswordResendCodeResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    return resendCodeResponseFromJson(response.body);
  }

  Future<UserByTokenResponse> getUserByTokenResponse() async {
    var post_body = jsonEncode({"access_token": "${access_token.$}"});
    log("access_token :  '${access_token.$}'");
    Uri url = Uri.parse("${AppConfig.BASE_URL}/get-user-by-access_token");
    final response = await http.post(url,
        headers: {
          "Content-Type": "application/json",
          "App-Language": app_language.$,
        },
        body: post_body);

    log("URL (getUserByTokenResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    return userByTokenResponseFromJson(response.body);
  }

  Future<BusinessPartnerMaster> getBusinessPartner() async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/businesspartnerdetails");
    final response = await http.post(url,
        headers: {
          "Content-Type": "application/json",
          "App-Language": app_language.$,
          "Authorization": "Bearer ${access_token.$}",
        },
        body: jsonEncode({"userId": user_id.$}));

    log("URL (getBusinessPartner) : ${response.request?.url}");
    log("Response : ${response.body}");

    return BusinessPartnerMaster.fromJson(jsonDecode(response.body));
  }
}
