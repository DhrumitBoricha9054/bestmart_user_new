import 'dart:developer';

import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/data_model/pickup_points_response.dart';
import 'package:http/http.dart' as http;

class PickupPointRepository {
  Future<PickupPointListResponse> getPickupPointListResponse() async {
    Uri url = Uri.parse('${AppConfig.BASE_URL}/pickup-list');

    final response = await http.get(url);

    log("URL (getPickupPointListResponse) : ${response.request?.url}");
    log("Response : ${response.body}");

    //print("response ${response.body}");

    return pickupPointListResponseFromJson(response.body);
  }
}
