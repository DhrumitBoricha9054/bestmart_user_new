import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/data_model/classified_ads_details_response.dart';
import 'package:active_ecommerce_flutter/data_model/classified_ads_response.dart';
import 'package:active_ecommerce_flutter/data_model/common_response.dart';
import 'package:active_ecommerce_flutter/data_model/product_details_response.dart';
import 'package:active_ecommerce_flutter/data_model/product_mini_response.dart';
import 'package:active_ecommerce_flutter/data_model/search_location_master.dart';
import 'package:active_ecommerce_flutter/data_model/variant_response.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../data_model/get_search_details.dart';

class ProductRepository {
  Future<dynamic> getSearchDetails(
      {String? type,
      int? shopId,
      int? productId,
      int? subCategoryId,
      int? offset}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/getSearchDetails");

    // Parse coordinates to ensure they're valid numbers
    String latString = lat.$;
    String longString = long.$;

    double latitude = parseCoordinate(latString, "latitude");
    double longitude = parseCoordinate(longString, "longitude");

    // Create a map of parameters
    Map<String, dynamic> body = {
      "latitude": latitude,
      "longitude": longitude,
      "type": type,
      "offset": offset
    };

    if (type == "Shop") {
      if (subCategoryId != null) {
        body["sub_category_id"] = subCategoryId;
      }
      if (shopId != null) {
        body["shop_id"] = shopId;
      }
    } else if (type == "Product") {
      if (productId != null) {
        body["product_id"] = productId;
      }
    }

    final response = await http.post(
      url,
      body: jsonEncode(body),
      headers: {
        "Content-Type": "application/json",
      },
    );

    log('Api Parameters : ${jsonEncode(body)}');
    log('URL : ${response.request?.url}');
    log('Response status: ${response.statusCode}');
    log('Response body: ${response.body}');

    if (response.statusCode == 200) {
      try {
        final jsonResponse = jsonDecode(response.body);
        if (type == "Shop") {
          return GetShopSearchDetails.fromJson(jsonResponse);
        } else if (type == "Product") {
          return GetProductSearchDetails.fromJson(jsonResponse);
        } else {
          throw Exception('Unknown type');
        }
      } catch (e) {
        log('Error decoding JSON: $e');
        throw Exception('Failed to parse response');
      }
    } else {
      log('Unexpected response format: ${response.body}');
      throw Exception('Failed to load search details');
    }
  }

  Future<dynamic> getRelatedDetails(
      {String? type,
      int? shopId,
      int? productId,
      int? subCategoryId,
      String? subCatId,
      int? offset}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/getSearchDetails");

    // Parse coordinates to ensure they're valid numbers
    String latString = lat.$;
    String longString = long.$;

    double latitude = parseCoordinate(latString, "latitude");
    double longitude = parseCoordinate(longString, "longitude");

    // Create a map of parameters
    Map<String, dynamic> body = {
      "latitude": latitude,
      "longitude": longitude,
      "type": type,
      "offset": offset
    };

    if (type == "Shop") {
      if (subCategoryId != null) {
        body["sub_category_id"] = subCategoryId;
      }
      if (shopId != null) {
        body["shop_id"] = shopId;
      }
      if (subCatId != null) {
        body["subCatId"] = subCatId;
      }
      body["getData"] = "multiple";
    } else if (type == "Product") {
      if (productId != null) {
        body["product_id"] = productId;
      }
      if (subCatId != null) {
        body["subCatId"] = subCatId;
      }
      body["getData"] = "multiple";
    }

    final response = await http.post(
      url,
      body: jsonEncode(body),
      headers: {
        "Content-Type": "application/json",
      },
    );

    log('Api Parameters getRelatedDetails : ${jsonEncode(body)}');
    log('URL : ${response.request?.url}');
    log('Response status: ${response.statusCode}');
    log('Response body: ${response.body}');

    if (response.statusCode == 200) {
      try {
        final jsonResponse = jsonDecode(response.body);
        if (type == "Shop") {
          return GetShopSearchDetails.fromJson(jsonResponse);
        } else if (type == "Product") {
          return GetProductSearchDetails.fromJson(jsonResponse);
        } else {
          throw Exception('Unknown type');
        }
      } catch (e) {
        log('Error decoding JSON: $e');
        throw Exception('Failed to parse response');
      }
    } else {
      log('Unexpected response format: ${response.body}');
      throw Exception('Failed to load search details');
    }
  }

  Future<ProductMiniResponse> getFeaturedProducts(
      {int page = 1, String pincode = ''}) async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL}/products/featured?page=${page}&pincode=$pincode&latitude=${lat.$}&longitude=${long.$}");

    try {
      final response = await http.get(url, headers: {
        "App-Language": app_language.$,
      });

      log('URL (getFeaturedProducts) : ${response.request?.url}');
      log('Response Status Code: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        return productMiniResponseFromJson(response.body);
      } else {
        throw HttpException('Failed to load products: ${response.statusCode}');
      }
    } catch (e) {
      log('Error fetching featured products: $e');
      throw e; // Re-throw the error to be handled by the caller
    }
  }

  Future<ProductMiniResponse> getBestSellingProducts({pincode}) async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL}/products/best-seller?pincode=$pincode&latitude=${lat.$}&longitude=${long.$}");
    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
    });

    log('URL (getBestSellingProducts) : ${response.request?.url}');
    log('Response : ${response.body}');

    return productMiniResponseFromJson(response.body);
  }

  Future<ProductMiniResponse> getTodaysDealProducts({String? pincode}) async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL}/products/todays-deal?pincode=$pincode&latitude=${lat.$}&longitude=${long.$}");
    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
    });
    log('URL : ${response.request?.url}');
    log('Response : ${response.body}');
    return productMiniResponseFromJson(response.body);
  }

  Future<ProductMiniResponse> getFlashDealProducts(
      {int id = 0, pincode = ""}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/flash-deal-products/" +
        id.toString() +
        "?latitude=${lat.$}&longitude=${long.$}");
    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
    });
    log('URL : ${response.request?.url}');
    log('Response : ${response.body}');
    return productMiniResponseFromJson(response.body);
  }

  Future<ProductMiniResponse> getCategoryProducts(
      {int id = 0, name = "", page = 1}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/products/category/" +
        id.toString() +
        "?page=${page}&name=${name}&latitude=${lat.$}&longitude=${long.$}");
    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
    });
    log('URL : ${response.request?.url}');
    log('Response : ${response.body}');
    return productMiniResponseFromJson(response.body);
  }

  Future<ProductMiniResponse> getShopProducts(
      {int id = 0, name = "", page = 1, pincode = ""}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/products/seller/" +
        id.toString() +
        "?page=${page}&name=${name}&pincode=$pincode&latitude=${lat.$}&longitude=${long.$}");

    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
    });
    log('URL : ${response.request?.url}');
    log('Response : ${response.body}');
    return productMiniResponseFromJson(response.body);
  }

  Future<ProductMiniResponse> getBrandProducts(
      {@required int id = 0, name = "", page = 1, pincode = ""}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/products/brand/" +
        id.toString() +
        "?page=${page}&name=${name}&pincode=$pincode&latitude=${lat.$}&longitude=${long.$}");
    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
    });
    log('URL : ${response.request?.url}');
    log('Response : ${response.body}');
    return productMiniResponseFromJson(response.body);
  }

  // Future<ProductMiniResponse> getFilteredProducts(
  //     {name = "",
  //     sort_key = "",
  //     page = 1,
  //     brands = "",
  //     categories = "",
  //     min = "",
  //     max = "",
  //     pincode = ""}) async {
  //   Uri url = Uri.parse("${AppConfig.BASE_URL}/products/search" +
  //       "?page=${page}&name=${name}&sort_key=${sort_key}&brands=${brands}&categories=${categories}&min=${min}&max=${max}&pincode=$pincode&latitude=${lat.$}&longitude=${long.$}");
  //
  //   final response = await http.get(url, headers: {
  //     "App-Language": app_language.$,
  //   });
  //   log('URL (getFilteredProducts) : ${response.request?.url}');
  //   log('Response : ${response.body}');
  //   return productMiniResponseFromJson(response.body);
  // }

  double parseCoordinate(String coordinate, String name) {
    try {
      return double.parse(coordinate);
    } catch (e) {
      log('Error parsing $name: $coordinate - $e');
      return 0.0; // Default value if parsing fails
    }
  }

  Future<ProductMiniResponse> getFilteredProducts({
    String name = "",
    String sort_key = "",
    int page = 1,
    String brands = "",
    String categories = "",
    String min = "",
    String max = "",
    String pincode = "",
    // double latitude = 0.0, // Ensure these are properly set
    // double longitude = 0.0, // Ensure these are properly set
    String appLanguage = "en", // Ensure this is properly set
  }) async {
    String latString = lat.$; // Replace with actual latitude value source
    String longString = long.$; // Replace with actual longitude value source

    print("latString: $latString");
    print("longString: $longString");

    double latitude = parseCoordinate(latString, "latitude");
    double longitude = parseCoordinate(longString, "longitude");

    Uri url = Uri.parse("${AppConfig.BASE_URL}/products/search"
        "?page=$page&name=$name&sort_key=$sort_key&brands=$brands"
        "&categories=$categories&min=$min&max=$max&pincode=$pincode"
        "&latitude=$latitude&longitude=$longitude");

    // String latString = lat.$; // Example value
    // String longString = long.$; // Example value
    //
    // print("latString:-$latString");
    // print("longString:-$longString");
    //
    // double latitude = double.parse(latString); // Replace latString with your string variable
    // double longitude = double.parse(longString);
    //
    // Uri url = Uri.parse("${AppConfig.BASE_URL}/products/search"
    //     "?page=$page&name=$name&sort_key=$sort_key&brands=$brands"
    //     "&categories=$categories&min=$min&max=$max&pincode=$pincode"
    //     "&latitude=$latitude&longitude=$longitude");

    try {
      final response = await http.get(url, headers: {
        "App-Language": appLanguage,
      });

      log('URL (getFilteredProducts): ${response.request?.url}');
      log('Response status: ${response.statusCode}');
      log('Response body: ${response.body}');

      if (response.statusCode == 200) {
        // Check the content type if necessary
        if (response.headers['content-type']?.contains('application/json') ??
            false) {
          return productMiniResponseFromJson(response.body);
        } else {
          log('Unexpected content type: ${response.headers['content-type']}');
          throw Exception('Unexpected content type');
        }
      } else {
        log('Failed to load products. Status code: ${response.statusCode}');
        throw Exception('Failed to load products');
      }
    } catch (e) {
      log('Error occurred: $e');
      throw e;
    }
  }

  Future<ProductMiniResponse> getDigitalProducts({
    page = 1,
  }) async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL}/products/digital?page=$page&latitude=${lat.$}&longitude=${long.$}");
    print(url.toString());

    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
    });
    log('URL : ${response.request?.url}');
    log('Response : ${response.body}');
    return productMiniResponseFromJson(response.body);
  }

  Future<ClassifiedAdsResponse> getClassifiedProducts(
      {page = 1, pincode = ""}) async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL}/classified/all?page=$page&pincode=$pincode&latitude=${lat.$}&longitude=${long.$}");
    print(url.toString());

    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
    });
    log('URL : ${response.request?.url}');
    log('Response : ${response.body}');
    return classifiedAdsResponseFromJson(response.body);
  }

  Future<ClassifiedAdsResponse> getOwnClassifiedProducts({
    page = 1,
  }) async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL}/classified/own-products?page=$page&latitude=${lat.$}&longitude=${long.$}");
    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
      "Content-Type": "application/json",
      "Authorization": "Bearer ${access_token.$}",
    });
    log('URL : ${response.request?.url}');
    log('Response : ${response.body}');
    return classifiedAdsResponseFromJson(response.body);
  }

  Future<ClassifiedAdsResponse> getClassifiedOtherAds({
    id = 1,
  }) async {
    Uri url =
        Uri.parse("${AppConfig.BASE_URL}/classified/related-products/$id");
    print(url.toString());

    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
    });
    log('URL : ${response.request?.url}');
    log('Response : ${response.body}');
    return classifiedAdsResponseFromJson(response.body);
  }

  Future<ClassifiedAdsDetailsResponse> getClassifiedProductsDetails(id) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/classified/product-details/$id");
    print(url.toString());

    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
    });
    log('URL : ${response.request?.url}');
    log('Response : ${response.body}');
    return classifiedAdsDetailsResponseFromJson(response.body);
  }

  Future<CommonResponse> getDeleteClassifiedProductResponse(id) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/classified/delete/$id");
    print(url.toString());

    final response = await http.delete(url, headers: {
      "App-Language": app_language.$,
      "Content-Type": "application/json",
      "Authorization": "Bearer ${access_token.$}",
    });
    log('URL : ${response.request?.url}');
    log('Response : ${response.body}');
    return commonResponseFromJson(response.body);
  }

  Future<CommonResponse> getStatusChangeClassifiedProductResponse(
      id, status) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/classified/change-status/$id");

    var post_body = jsonEncode({"status": status});
    final response = await http.post(
      url,
      headers: {
        "App-Language": app_language.$,
        "Content-Type": "application/json",
        "Authorization": "Bearer ${access_token.$}",
      },
      body: post_body,
    );
    log('URL : ${response.request?.url}');
    log('Response : ${response.body}');

    return commonResponseFromJson(response.body);
  }

  Future<ProductDetailsResponse> getProductDetails({int id = 0}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/products/" + id.toString());
    print(url.toString());
    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
    });
    log('URL Details : ${response.request?.url}');
    log('Response : ${response.body}');
    return productDetailsResponseFromJson(response.body);
  }

  Future<ProductDetailsResponse> getDigitalProductDetails({int id = 0}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/products/" + id.toString());
    print(url.toString());
    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
    });
    log('URL : ${response.request?.url}');
    log('Response : ${response.body}');
    return productDetailsResponseFromJson(response.body);
  }

  Future<ProductMiniResponse> getRelatedProducts({int id = 0}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/products/related/" +
        id.toString() +
        "&latitude=${lat.$}&longitude=${long.$}");
    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
    });
    log('URL : ${response.request?.url}');
    log('Response : ${response.body}');
    return productMiniResponseFromJson(response.body);
  }

  Future<ProductMiniResponse> getTopFromThisSellerProducts({int id = 0}) async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL}/products/top-from-seller/" + id.toString());
    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
    });

    print("top selling product url ${url.toString()}");
    print("top selling product ${response.body.toString()}");

    return productMiniResponseFromJson(response.body);
  }

  Future<VariantResponse> getVariantWiseInfo(
      {int id = 0, color = '', variants = ''}) async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL}/products/variant/price?id=${id.toString()}&color=${color}&variants=${variants}");
    final response = await http.get(url, headers: {
      "App-Language": app_language.$,
    });
    log('URL : ${response.request?.url}');
    log('Response : ${response.body}');
    return variantResponseFromJson(response.body);
  }

  Future<SearchLocationMaster?> searchPincodes(
      {required String pincode}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/locationSearch");
    getParam() {
      Map<String, dynamic> dynamicParams = Map();
      if (isTypePincode(pincode)) {
        dynamicParams["pincode"] = pincode;
      } else {
        dynamicParams["city"] = pincode;
      }
      return jsonEncode(dynamicParams);
    }

    log("${getParam()}");

    final response = await http.post(
      url,
      headers: {
        "App-Language": app_language.$,
        "Content-Type": "application/json"
      },
      body: getParam(),
    );

    log('URL (searchPincodes) : ${response.request?.url}');
    log('Response : ${response.body}');
    if (response.statusCode == 200) {
      log('if message');
      return SearchLocationMaster.fromJson(jsonDecode(response.body));
    } else {
      return null;
    }
  }

  bool isTypePincode(String cityPincode) {
    try {
      double pincode = double.parse(cityPincode);
      return true;
    } on Exception catch (e) {
      print(e.toString());
      return false;
    }
  }
}
