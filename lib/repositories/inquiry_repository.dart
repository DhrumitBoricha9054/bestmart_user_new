import 'dart:convert';
import 'dart:developer';

import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/custom/toast_component.dart';
import 'package:active_ecommerce_flutter/data_model/inquiry_list_master.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:http/http.dart' as http;

class InquiryRepository {
  Future<void> sendInquiryApi({
    int? prodId,
    String? subCategoryId,
    String? productName,
    String? buyerId,
    String? name,
    int? contact,
    String? email,
    String? fullAddress,
    String? userCity,
    String? userDistrict,
    String? userState,
    String? lat,
    String? long,
    String? sellerId,
    String? isCustomerInterested,
    required Function onSuccess,
    required Function onFailed,
  }) async {
    Map<String, dynamic> params = <String, dynamic>{};
    if (prodId != null) {
      params['product_id'] = prodId;
    }
    params['sub_category_id'] = subCategoryId;
    if (buyerId != null) {
      params['buyer_id'] = buyerId;
    }

    if (sellerId != null) {
      params['seller_id'] = sellerId;
    }

    // if (sellerId != null) {
    //   params['user_id'] = sellerId;
    // }

    params['name'] = name;
    if (productName != null) {
      params['product_name'] = productName;
    }

    params['contact'] = contact;

    if (email != null) {
      params['email'] = email;
    }

    params['city'] = userCity;
    params['district'] = userDistrict;
    params['state'] = userState;
    params['lat'] = lat;
    params['long'] = long;
    params['is_customer_interested'] = isCustomerInterested;
    if (fullAddress != null) {
      params['address'] = fullAddress;
    }

    log('Api Parameters............ : ${jsonEncode(params)}');
    Uri url = Uri.parse("${AppConfig.BASE_URL}/send-inquiry");
    try {
      final response = await http.post(
        url,
        body: jsonEncode(params),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "App-Language": app_language.$,
        },
      );
      log('URL : ${response.request?.url}');
      log('Response (sendInquiryApi) : ${response.body}');
      Map<String, dynamic> message = jsonDecode(response.body);
      if (message["success"]) {
        ToastComponent.showDialog('${message['message']}');
        onSuccess();
      } else {
        onSuccess();
        ToastComponent.showDialog('${message['message']}');
      }
      log('message : ${message['message']}');
    } on Exception catch (e) {
      if (onFailed != null) onFailed();
      log("Exception : $e");
    }
    // String message = jsonDecode(response.body);
    // log(message);
  }

  Future<InquiryListMaster> getInquiryList({
    int page = 1,
    required Function onFailed,
  }) async {
    try {
      Uri url = Uri.parse("${AppConfig.BASE_URL}/inquiry-user-list");

      log("get inquiry list url " + url.toString());
      log("Token ${access_token.$}");
      log("Params ${jsonEncode({"page": page, "user_id": "${user_id.$}"})}");

      final response = await http.post(
        url,
        headers: {
          "Authorization": "Bearer ${access_token.$}",
          "App-Language": app_language.$,
          "content-type": "application/json",
        },
        body: jsonEncode({"page": page, "user_id": "${user_id.$}"}),
      );

      log("response ${response.body}");
      return InquiryListMaster.fromJson(json.decode(response.body));
    } on Exception catch (e) {
      if (onFailed != null) {
        onFailed();
      }
      return InquiryListMaster(); // Return a default value
    }
  }

// Future<InquiryListMaster> getInquiryList(
//     {page = 1, required Function onFailed}) async {
//   try {
//     Uri url = Uri.parse("${AppConfig.BASE_URL}/inquiry-user-list");
//
//     log("get inquiry list url " + url.toString());
//     log("Token ${access_token.$}");
//     log("Params ${jsonEncode({"page": page, "user_id": "${user_id.$}"})}");
//
//     final response = await http.post(url,
//         headers: {
//           "Authorization": "Bearer ${access_token.$}",
//           "App-Language": app_language.$,
//           "content-type": "application/json"
//         },
//         body: jsonEncode({"page": page, "user_id": "${user_id.$}"}));
//     log("response ${response.body}");
//     return InquiryListMaster.fromJson(json.decode(response.body));
//   } on Exception catch (e) {
//     // TODO
//     if (onFailed != null) onFailed();
//   }
// }
}
