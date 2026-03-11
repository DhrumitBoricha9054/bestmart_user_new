import 'dart:convert';
import 'dart:developer';

import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/data_model/search_product_and_pin.dart';
import 'package:active_ecommerce_flutter/data_model/search_suggestion_response.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/repositories/search_inquiry_response.dart';
import 'package:http/http.dart' as http;

class SearchRepository {
  // Future<List<SearchSuggestionResponse>> getSearchSuggestionListResponse(
  //     {query_key = "", type = "product"}) async {
  //   Uri url = Uri.parse(
  //       "${AppConfig.BASE_URL}/get-search-suggestions?query_key=$query_key&type=$type&latitude=${lat.$}&longitude=${long.$}");
  //   final response = await http.get(
  //     url,
  //     headers: {
  //       "App-Language": app_language.$,
  //     },
  //   );
  //
  //   log('URL (getSearchSuggestionListResponse) : ${response.request?.url}');
  //   log('Response : ${response.body}');
  //
  //   return searchSuggestionResponseFromJson(response.body);
  // }

  Future<List<dynamic>> getSearchSuggestionListResponse({
    String query_key = "",
    String type = "product",
  }) async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL}/get-search-suggestions?query_key=$query_key&type=$type&latitude=${lat.$}&longitude=${long.$}");
    final response = await http.get(
      url,
      headers: {
        "App-Language": app_language.$,
      },
    );

    log('URL (getSearchSuggestionListResponse) : ${response.request?.url}');
    log('Response : ${response.body}');

    // Check if the response is a valid JSON map
    if (response.statusCode == 200) {
      final jsonResponse = json.decode(response.body);

      // Ensure the response is a map and not a list
      if (jsonResponse is! Map<String, dynamic>) {
        throw Exception('Unexpected response format: expected map');
      }

      // Parse the JSON response
      SearchSuggestionResponse suggestionResponse = searchSuggestionResponseFromJson(response.body);

      // Flatten the suggestions
      List<dynamic> suggestions = [];
      if (suggestionResponse.shop != null) {
        suggestions.addAll(suggestionResponse.shop!);
      }
      if (suggestionResponse.category != null) {
        suggestions.addAll(suggestionResponse.category!);
      }
      if (suggestionResponse.product != null) {
        suggestions.addAll(suggestionResponse.product!);
      }
      if (suggestionResponse.popularSuggestion != null) {
        suggestions.addAll(suggestionResponse.popularSuggestion!);
      }

      return suggestions;
    } else {
      throw Exception('Failed to load suggestions');
    }
  }


  // Future<List<dynamic>> getSearchSuggestionListResponse(
  //     {query_key = "", type = "product"}) async {
  //   Uri url = Uri.parse(
  //       "${AppConfig.BASE_URL}/get-search-suggestions?query_key=$query_key&type=$type&latitude=${lat.$}&longitude=${long.$}");
  //   final response = await http.get(
  //     url,
  //     headers: {
  //       "App-Language": app_language.$,
  //     },
  //   );
  //
  //   log('URL (getSearchSuggestionListResponse) : ${response.request?.url}');
  //   log('Response : ${response.body}');
  //
  //   // Parse the JSON response
  //   SearchSuggestionResponse suggestionResponse = searchSuggestionResponseFromJson(response.body);
  //
  //   // Flatten the suggestions
  //   List<dynamic> suggestions = [];
  //   if (suggestionResponse.shop != null) {
  //     suggestions.addAll(suggestionResponse.shop!);
  //   }
  //   if (suggestionResponse.category != null) {
  //     suggestions.addAll(suggestionResponse.category!);
  //   }
  //   if (suggestionResponse.product != null) {
  //     suggestions.addAll(suggestionResponse.product!);
  //   }
  //   if (suggestionResponse.popularSuggestion != null) {
  //     suggestions.addAll(suggestionResponse.popularSuggestion!);
  //   }
  //
  //   return suggestions;
  // }


  Future<SearchProdPin> getSearchProductList(String productName) async {
    Uri url =
        Uri.parse('${AppConfig.BASE_URL}/products/search?search=$productName');
    final response = await http.get(
      url,
      headers: {
        "App-Language": app_language.$,
      },
    );

    log('URL (getSearchProductList) : ${response.request?.url}');
    log('Response : ${response.body}');

    return SearchProdPin.fromJson(jsonDecode(response.body));
  }

  Future<List<SearchInquirySuggestionResponse>> searchSubcategory(
      {required String keyword}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/searchSubCategory");
    final response = await http.post(
      url,
      body: jsonEncode({"keyword": keyword}),
      headers: {
        "App-Language": app_language.$,
        "Content-Type": "application/json"
      },
    );

    log('URL (getSearchSuggestionListResponse) : ${url}');
    log('Response : ${response.body}');
    if (response.body != null && response.body.startsWith("<!DOCTYPE html>")) {
      return [];
    }

    return searchInquirySuggestionResponseFromJson(response.body);
  }
}
