import 'dart:convert';
import 'dart:developer';
import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/data_model/address_update_response.dart';
import 'package:active_ecommerce_flutter/data_model/check_response_model.dart';
import 'package:active_ecommerce_flutter/helpers/response_check.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:http/http.dart' as http;

class MainRepository {
  Future<Map<String, dynamic>> getPopupBpLeadStatus() async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/popup-bplead-status");
    final response = await http.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${access_token.$}",
        "App-Language": app_language.$
      },
    );

    log("URL (popup-bplead-status): ${response.request?.url}");
    log("Response: ${response.body}");

    return jsonDecode(response.body);
  }

  Future<dynamic> popupBpLeasBtn({
    required String userResponse,
    required String latitude,
    required String longitude,
    required String address,
  }) async {
    var post_body = jsonEncode({
      "user_id": user_id.$,
      "user_response": userResponse,
      "latitude": latitude,
      "longitude": longitude,
      "address": address,
    });
    Uri url = Uri.parse("${AppConfig.BASE_URL}/popup-bplead");
    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${access_token.$}",
        "App-Language": app_language.$
      },
      body: post_body,
    );
    log("URL (popupBpLeasBtn): ${response.request?.url}");
    log("Response: ${response.body}");
    bool checkResult = ResponseCheck.apply(response.body);
    if (!checkResult) return responseCheckModelFromJson(response.body);
    return addressUpdateResponseFromJson(response.body);
  }
}

