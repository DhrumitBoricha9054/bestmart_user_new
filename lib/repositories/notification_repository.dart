import 'dart:convert';
import 'dart:developer';

import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../data_model/notification_response.dart';

class NotificationsRepository {
  Future<NotificationsResponse?> getUserNotificationList({
    required Function onFailed,
  }) async {
    try {
      if (is_logged_in.$) {
        Uri url = Uri.parse("${AppConfig.BASE_URL}/customer-notification-list");
        final response = await http.post(
          url,
          body: jsonEncode({"userId": user_id.$.toString()}),
          headers: {
            "Authorization": "Bearer ${access_token.$}",
            "App-Language": app_language.$,
          },
        );

        print("AccessTokens " + access_token.$);
        print("UserId " + user_id.$.toString());
        print('URL (getUserNotificationList) : ${response.request?.url}');
        print('Response : ${response.body}');

        if (response.statusCode == 200) {
          return NotificationsResponse.fromJson(jsonDecode(response.body));
        } else {
          throw Exception(
              'Failed to load notifications: ${response.statusCode}');
        }
      } else {
        print('User is not logged in.');
        return null; // Return null or an empty NotificationsResponse if desired
      }
    } catch (e) {
      print('Error in getUserNotificationList: $e');
      if (onFailed != null) {
        onFailed();
      }
      throw Exception('Failed to load notifications: $e');
    }
  }

  // Future<NotificationsResponse> getUserNotificationList(
  //     {required Function onFailed}) async {
  //   try {
  //     // https://bestmart.in/api/v2/customer-notification-list
  //     // https://bestmart.in/api/v2/notificationList
  //     Uri url = Uri.parse("${AppConfig.BASE_URL}/customer-notification-list");
  //     final response = await http.post(
  //       url,
  //       body: jsonEncode({"userId": user_id.$.toString()}),
  //       headers: {
  //         "Authorization": "Bearer ${access_token.$}",
  //         "App-Language": app_language.$,
  //       },
  //     );
  //     print("AccessTokens " + access_token.$);
  //     print("UserId " + user_id.$.toString());
  //     log('URL (getUserNotificationList) : ${response.request.url}');
  //     log('Response : ${response.body}');
  //
  //     if (response.statusCode == 200) {
  //       return NotificationsResponse.fromJson(jsonDecode(response.body));
  //     } else {
  //       return null;
  //     }
  //   } on Exception catch (e) {
  //     // TODO
  //     if (onFailed != null) onFailed();
  //   }
  // }

  // https://bestmart.in/api/v2/notification-read
  // https://bestmart.in/api/v2/customer-notification-read

  Future<void> readNotifications(
      {@required String notification_id = "0"}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/customer-notification-read");
    print("Url ${AppConfig.BASE_URL}/customer-notification-read");
    print("Params ${jsonEncode({"id": notification_id.toString()})}");
    print("Token ${access_token.$}");
    final response = await http.post(
      url,
      body: jsonEncode({"id": int.parse(notification_id)}),
      headers: {
        "Authorization": "Bearer ${access_token.$}",
        "App-Language": app_language.$,
        "Content-Type": "application/json"
      },
    );

    log('URL (delete) : ${response.request?.url}');
    log('Response : ${response.body}');
  }
}
