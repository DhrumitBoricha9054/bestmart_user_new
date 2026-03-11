import 'dart:convert';
import 'dart:developer';

import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/data_model/customer_package_response.dart';
import 'package:http/http.dart' as http;

import '../data_model/message_master.dart';
import '../helpers/shared_value_helper.dart';

class CustomerPackageRepository {
  Future<CustomerPackageResponse> getList(
      {required String pincode, bool isFromProfile = false}) async {
    Uri url = Uri.parse('${AppConfig.BASE_URL}/customer-packages');

    Map<String, dynamic> param = {
      "user_id": "${user_id.$}",
      // "pincode":sendApiPincode,
      if (pincode != null) "pincode": pincode,
    };
    log("PARAM :: $param");
    final response = await http.post(
      url,
      // body: jsonEncode({"user_id": "439", "pincode": "362001"}),
      // response.
      body: jsonEncode(!isFromProfile ? param : {}),
      headers: {"Content-Type": "application/json"},
    );

    log("URL (getList) : ${response.request?.url}");
    log("Response : ${response.body}");

    return customerPackageResponseFromJson(response.body);
  }

  Future<Map<String, dynamic>> checkAffialiteAvailibility(
      {required String pincode}) async {
    Uri url = Uri.parse('${AppConfig.BASE_URL}/check-availability');

    final response = await http.post(url,
        body: jsonEncode({"pincode": pincode}),
        headers: {"Content-Type": "application/json"});

    log("URL (getList) : ${response.request?.url} \n ${{"pincode": pincode}}");
    log("Response : ${response.body}");

    return jsonDecode(response.body);
  }

  Future<MessageMaster> checkOfflineApproval(String post_body) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/validatecustomerpackage");
    Map<String, String> header = {
      "App-Language": app_language.$,
      "Authorization": "Bearer ${access_token.$}",
      "Content-Type": "application/json"
    };
    log("Url ${AppConfig.BASE_URL}/validatesellerpackage");
    log("updateShopSetting body" + post_body.toString());

    final response = await http.post(url, headers: header, body: post_body);
    return MessageMaster.fromJson(jsonDecode(response.body));
  }
}
