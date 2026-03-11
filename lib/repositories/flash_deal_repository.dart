import 'dart:developer';

import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/data_model/flash_deal_response.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:http/http.dart' as http;

class FlashDealRepository {
  Future<FlashDealResponse> getFlashDeals() async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL}/flash-deals?latitude=${lat.$}&longitude=${long.$}");
    print(url.toString());
    final response = await http.get(
      url,
      headers: {
        "App-Language": app_language.$,
      },
    );

    log("URL (getFlashDeals) : ${response.request?.url}");
    log("Response : ${response.body}");

    print(response.body.toString());

    return flashDealResponseFromJson(response.body.toString());
  }
}
