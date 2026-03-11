import 'dart:developer';

import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/data_model/brand_response.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:http/http.dart' as http;

class BrandRepository {
  Future<BrandResponse> getFilterPageBrands() async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/filter/brands");
    print("${AppConfig.BASE_URL}/filter/brands");
    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
    });

    log("URL (getFilterPageBrands) : ${response.request?.url}");
    log("Response : ${response.body}");

    return brandResponseFromJson(response.body);
  }

  Future<BrandResponse> getBrands({name = "", page = 1}) async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL}/brands" + "?page=${page}&name=${name}");
    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
    });

    log("URL (getBrands) : ${response.request?.url}");
    log("Response : ${response.body}");

    return brandResponseFromJson(response.body);
  }
}
