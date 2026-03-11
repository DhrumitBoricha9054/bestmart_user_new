import 'dart:convert';
import 'dart:developer';

import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/data_model/check_response_model.dart';
import 'package:active_ecommerce_flutter/data_model/conversation_create_response.dart';
import 'package:active_ecommerce_flutter/data_model/conversation_response.dart';
import 'package:active_ecommerce_flutter/data_model/message_response.dart';
import 'package:active_ecommerce_flutter/helpers/response_check.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ChatRepository {
  Future<dynamic> getConversationResponse({@required page = 1}) async {
    Uri url =
        Uri.parse("${AppConfig.BASE_URL}/chat/conversations?page=${page}");
    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer ${access_token.$}",
        "App-Language": app_language.$,
      },
    );

    log("URL (getConversationResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    bool checkResult = ResponseCheck.apply(response.body);

    if (!checkResult) return responseCheckModelFromJson(response.body);

    return conversationResponseFromJson(response.body);
  }

  Future<dynamic> getMessageResponse(
      {@required conversation_id, @required page = 1}) async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL}/chat/messages/${conversation_id}?page=${page}");
    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer ${access_token.$}",
        "App-Language": app_language.$
      },
    );

    log("URL (getMessageResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    bool checkResult = ResponseCheck.apply(response.body);

    if (!checkResult) return responseCheckModelFromJson(response.body);

    return messageResponseFromJson(response.body);
  }

  Future<dynamic> getInserMessageResponse(
      {@required conversation_id, required String message}) async {
    var post_body = jsonEncode({
      "user_id": "${user_id.$}",
      "conversation_id": "${conversation_id}",
      "message": "${message}"
    });

    Uri url = Uri.parse("${AppConfig.BASE_URL}/chat/insert-message");
    final response = await http.post(url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${access_token.$}",
          "App-Language": app_language.$
        },
        body: post_body);

    log("URL (getInserMessageResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    bool checkResult = ResponseCheck.apply(response.body);

    if (!checkResult) return responseCheckModelFromJson(response.body);

    return messageResponseFromJson(response.body);
  }

  Future<dynamic> getNewMessageResponse(
      {@required conversation_id, @required last_message_id}) async {
    Uri url = Uri.parse(
        "${AppConfig.BASE_URL}/chat/get-new-messages/${conversation_id}/${last_message_id}");
    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer ${access_token.$}",
        "App-Language": app_language.$
      },
    );

    log("URL (getNewMessageResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    bool checkResult = ResponseCheck.apply(response.body);

    if (!checkResult) return responseCheckModelFromJson(response.body);

    return messageResponseFromJson(response.body);
  }

  Future<dynamic> getCreateConversationResponse(
      {@required product_id,
      required String title,
      required String message}) async {
    var post_body = jsonEncode({
      "user_id": "${user_id.$}",
      "product_id": "${product_id}",
      "title": "${title}",
      "message": "${message}"
    });

    print(post_body);

    Uri url = Uri.parse("${AppConfig.BASE_URL}/chat/create-conversation");
    print("Bearer ${access_token.$}");
    final response = await http.post(url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${access_token.$}",
          "App-Language": app_language.$
        },
        body: post_body);

    log("URL (getCreateConversationResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    bool checkResult = ResponseCheck.apply(response.body);

    if (!checkResult) return responseCheckModelFromJson(response.body);

    print(response.body);
    return conversationCreateResponseFromJson(response.body);
  }

  Future<dynamic> chatMessageNotification(
      {required String receiver_id, required String message}) async {
    try{
      var post_body = jsonEncode({
        "sender_id": "${user_id.$}",
        "receiver_id": "${receiver_id}",
        "message": "${message}"
      });
      print(post_body);
      //https://bestmart.in/api/v2/sendmessage-notification
      Uri url = Uri.parse("${AppConfig.BASE_URL}/sendmessage-notification");
      print("Bearer ${access_token.$}");
      final response = await http.post(url,
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer ${access_token.$}",
            "App-Language": app_language.$
          },
          body: post_body);

      log("URL (chatMessageNotification) : ${response.request?.url}");
      log("Response : ${response.body}");

      bool checkResult = ResponseCheck.apply(response.body);

      if (!checkResult) return responseCheckModelFromJson(response.body);

      print(response.body);
      return conversationCreateResponseFromJson(response.body);
    }catch(e){
      print("121212212122121212");
    }
  }
}
