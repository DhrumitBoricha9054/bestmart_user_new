import 'dart:convert';
import 'dart:developer';

import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/data_model/check_response_model.dart';
import 'package:active_ecommerce_flutter/data_model/review_response.dart';
import 'package:active_ecommerce_flutter/data_model/review_submit_response.dart';
import 'package:active_ecommerce_flutter/helpers/response_check.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:http/http.dart' as http;

import '../data_model/review_edit_response.dart';

class ReviewRepository {
  Future<dynamic> getReviewResponse(int id, {page = 1, int? shop_id}) async {
    String urlPath;
    if (shop_id != null) {
      urlPath =
          "${AppConfig.BASE_URL}/reviews/product/${id}/shop/${shop_id}?page=${page}";
    } else {
      urlPath =
          "${AppConfig.BASE_URL}/reviews/product/${id}/shop/${shop_id}?page=${page}";
    }
    Uri url = Uri.parse(urlPath);
    final response = await http.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${access_token.$}",
        "App-Language": app_language.$,
      },
    );

    log('URL (getReviewResponse) : ${response.request?.url}');
    log('Response : ${response.body}');

    bool checkResult = ResponseCheck.apply(response.body);

    if (!checkResult) return responseCheckModelFromJson(response.body);

    return reviewResponseFromJson(response.body);
  }

  Future<dynamic> getReviewSubmitResponse(
    int rating,
    String comment, {
    int? product_id,
    int? shop_id,
  }) async {
    var post_body = jsonEncode({
      if (product_id != null) "product_id": "${product_id}",
      if (shop_id != null) "shop_id": "${shop_id}",
      "user_id": "${user_id.$}",
      "rating": "$rating",
      "comment": "$comment"
    });

    Uri url = Uri.parse("${AppConfig.BASE_URL}/reviews/submit");
    final response = await http.post(url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${access_token.$}",
          "App-Language": app_language.$,
        },
        body: post_body);

    log('URL (getReviewSubmitResponse) : ${response.request?.url}');
    log('Response : ${response.body}');

    bool checkResult = ResponseCheck.apply(response.body);

    if (!checkResult) return responseCheckModelFromJson(response.body);

    return reviewSubmitResponseFromJson(response.body);
  }

  Future<Map<String, dynamic>?> deleteReview({required int id}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/reviews/delete");

    try {
      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${access_token.$}",
          "App-Language": app_language.$,
        },
        body: jsonEncode({"id": id}),
      );

      print('URL (deleteReview): ${response.request?.url}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {"result": false, "message": "Failed to delete review."};
      }
    } catch (e) {
      print('Error deleting review: $e');
      return {"result": false, "message": "Error deleting review."};
    }
  }

  Future<ReviewEditResponse?> editReview(
      {required int id, required String comment, required int rating}) async {
    // Construct the request body as JSON
    var requestBody = jsonEncode({
      "id": id,
      "comment": comment,
      "rating": rating.toString(),
    });

    Uri url = Uri.parse("${AppConfig.BASE_URL}/reviews/edit");

    try {
      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${access_token.$}",
          "App-Language": app_language.$,
        },
        body: requestBody,
      );

      print('URL (editReview): ${response.request?.url}');
      print('Response body: ${response.body}');

      //arse JSON response
      Map<String, dynamic> jsonResponse = jsonDecode(response.body);
      return ReviewEditResponse.fromJson(jsonResponse);
    } catch (e) {
      // Handle network or unexpected errors
      print('Error editing review: $e');
      return null; // or throw an exception
    }
  }
}
