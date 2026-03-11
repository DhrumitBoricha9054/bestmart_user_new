import 'dart:convert';
import 'dart:developer';

import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/data_model/best_seller_master.dart';
import 'package:active_ecommerce_flutter/data_model/check_response_model.dart';
import 'package:active_ecommerce_flutter/data_model/product_mini_response.dart';
import 'package:active_ecommerce_flutter/data_model/shop_details_response.dart';
import 'package:active_ecommerce_flutter/data_model/shop_response.dart';
import 'package:active_ecommerce_flutter/helpers/response_check.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../helpers/common_utils.dart';

class ShopRepository {
  Future<dynamic> getShops({name = "", page = 1}) async {
    Uri url =
        Uri.parse("${AppConfig.BASE_URL}/shops" + "?page=${page}&name=${name}");

    if (userPinCode != null) {
      url = Uri.parse("${AppConfig.BASE_URL}/shops" +
          "?page=${page}&name=${name}&pincode=${userPinCode}");
    }

    print("Browse Seller => " + url.toString());

    final response = await http.get(
      url,
      headers: {
        "App-Language": app_language.$,
      },
    );

    log('URL (getShops) : ${response.request?.url}');
    log('Response : ${response.body}');

    bool checkResult = ResponseCheck.apply(response.body);

    if (!checkResult) return responseCheckModelFromJson(response.body);

    return shopResponseFromJson(response.body);
  }

  Future<ShopDetailsResponse> getShopInfo({@required id = 0}) async {
    Uri url;
    if (lat.$ != null && long.$ != null) {
      url = Uri.parse(
          "${AppConfig.BASE_URL}/shops/details/${id}?latitude=${lat.$}&longitude=${long.$}");
    } else {
      url = Uri.parse("${AppConfig.BASE_URL}/shops/details/${id}");
    }

    print(url.toString());
    final response = await http.get(
      url,
      headers: {
        "App-Language": app_language.$,
      },
    );

    log('URL (getShopInfo) : ${response.request?.url}');
    log('Response : ${response.body}');

    return shopDetailsResponseFromJson(response.body);
  }

  Future<ProductMiniResponse> getTopFromThisSellerProducts({int id = 0}) async {
    Uri url =
        Uri.parse("${AppConfig.BASE_URL}/shops/products/top/" + id.toString());
    final response = await http.get(
      url,
      headers: {
        "App-Language": app_language.$,
      },
    );

    log('URL (getTopFromThisSellerProducts) : ${response.request?.url}');
    log('Response : ${response.body}');

    return productMiniResponseFromJson(response.body);
  }

  Future<ProductMiniResponse> getNewFromThisSellerProducts({int id = 0}) async {
    Uri url =
        Uri.parse("${AppConfig.BASE_URL}/shops/products/new/" + id.toString());
    final response = await http.get(
      url,
      headers: {
        "App-Language": app_language.$,
      },
    );

    log('URL (getNewFromThisSellerProducts) : ${response.request?.url}');
    log('Response : ${response.body}');

    return productMiniResponseFromJson(response.body);
  }

  Future<ProductMiniResponse> getfeaturedFromThisSellerProducts(
      {int id = 0}) async {
    log('-----------------------------');

    Uri url = Uri.parse(
        "${AppConfig.BASE_URL}/shops/products/featured/" + id.toString());
    final response = await http.get(
      url,
      headers: {
        "App-Language": app_language.$,
      },
    );

    log('URL (getfeaturedFromThisSellerProducts) : ${response.request?.url}');
    log('Response : ${response.body}');

    return productMiniResponseFromJson(response.body);
  }


  Future<BestSellerMaster> getBestSellerList({required Map<String, dynamic> params}) async {
    log('-----------------------------');

    Uri url = Uri.parse("${AppConfig.BASE_URL}/seller/bestSellerList");
    try {
      final response = await http.post(
        url,
        body: jsonEncode(params),
        headers: {
          "App-Language": app_language.$,
          "Content-Type": "application/json",
        },
      );

      log('URL (getBestSellerList) : ${response.request?.url}');
      log('Params : ${jsonEncode(params)}');
      log('Response : ${response.body}');

      if (response.statusCode == 200) {
        return BestSellerMaster.fromJson(jsonDecode(response.body));
      } else {
        log('Failed to load best sellers: ${response.statusCode}');
        throw Exception('Failed to load best sellers');
      }
    } catch (e) {
      log('Error fetching best sellers: $e');
      throw Exception('Error fetching best sellers: $e');
    }
  }


  Future<BestSellerMaster> getOfferBestSellerList
      ({required Map<String, dynamic> params}) async {
    log('-----------------------------');

    Uri url = Uri.parse("${AppConfig.BASE_URL}/seller/bestOfferSellerList");
    try {
      final response = await http.post(
        url,
        body: jsonEncode(params),
        headers: {
          "App-Language": app_language.$,
          "Content-Type": "application/json",
        },
      );

      log('URL (getBestSellerList) : ${response.request?.url}');
      log('Params : ${jsonEncode(params)}');
      log('Response : ${response.body}');

      if (response.statusCode == 200) {
        return BestSellerMaster.fromJson(jsonDecode(response.body));
      } else {
        log('Failed to load best sellers: ${response.statusCode}');
        throw Exception('Failed to load best sellers');
      }
    } catch (e) {
      log('Error fetching best sellers: $e');
      throw Exception('Error fetching best sellers: $e');
    }
  }


// Future<BestSellerMaster> getBestSellerList(
  //     {required Map<String, dynamic> params}) async {
  //   log('-----------------------------');
  //
  //   Uri url = Uri.parse("${AppConfig.BASE_URL}/seller/bestSellerList");
  //   final response = await http.post(
  //     url,
  //     body: jsonEncode(params),
  //     headers: {
  //       "App-Language": app_language.$,
  //       "Content-Type": "application/json",
  //     },
  //   );
  //
  //   log('URL (getBestSellerList) : ${response.request?.url}');
  //   log('Params : ${jsonEncode(params)}');
  //   log('Response : ${response.body}');
  //
  //   return BestSellerMaster.fromJson(jsonDecode(response.body));
  // }
}
