import 'dart:convert';
import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/data_model/referra_trans_list_master.dart';
import 'package:http/http.dart' as http;

import '../helpers/shared_value_helper.dart';

class ReferralRepository {
  Future<ReferralTransListMaster> getReferralTransactionList(
      {required Map<String, dynamic> params}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/profile/user-referral-trans-list");

    try {
      final response = await http.post(
        url,
        body: jsonEncode(params),
        headers: {
          "App-Language": app_language.$,
          "Content-Type": "application/json",
        },
      );

      print("Request URL: $url");
      print("Request Body: ${jsonEncode(params)}");
      print("Response Status: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        return ReferralTransListMaster.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }
}

