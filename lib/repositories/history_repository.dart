import 'dart:convert';
import 'dart:developer';

import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/data_model/commission_history_response.dart';
import 'package:active_ecommerce_flutter/data_model/purchase_history_response.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class HistoryRepository {
  Future<PurchaseHistoryResponse> getPurchaseHistoryList(
    @required int user_id,
  ) async {
    getParams() {
      Map<String, dynamic> parmas = <String, dynamic>{};
      parmas["user_id"] = user_id;
      log(jsonEncode(parmas));
      return jsonEncode(parmas);
    }

    Uri url =
        Uri.parse("${AppConfig.BASE_URL}/customer-packages-payment-history");
    final response = await http.post(
      url,
      body: getParams(),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${access_token.$}",
        "App-Language": app_language.$,
      },
    );

    log("URL (getPurchaseHistoryList) : ${response.request?.url}");
    log("Response : ${response.body}");

    return PurchaseHistoryResponse.fromJson(jsonDecode(response.body));
  }

  //http://192.168.1.4/active_ecommerce/api/v2/wallet-transtaion-history

  Future<CommissionHistoryResponse> getCommissionHistoryList(
    @required int user_id,
  ) async {
    getParams() {
      Map<String, dynamic> parmas = <String, dynamic>{};
      parmas["userId"] = user_id;
      log(jsonEncode(parmas));
      return jsonEncode(parmas);
    }

    Uri url = Uri.parse("${AppConfig.BASE_URL}/wallet-transtaion-history");
    final response = await http.post(
      url,
      body: getParams(),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${access_token.$}",
        "App-Language": app_language.$,
      },
    );

    log("URL (getPurchaseHistoryList) : ${response.request?.url}");
    log("Response : ${response.body}");

    return CommissionHistoryResponse.fromJson(jsonDecode(response.body));
  }
}
