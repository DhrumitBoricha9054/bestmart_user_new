import 'dart:convert';
import 'dart:developer';
import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/data_model/slider_response.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:http/http.dart' as http;

class SlidersRepository {
  Future<SliderResponse> getSliders(Map<String, dynamic> params) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/sliders");
    final response = await http.post(
      url,
      body: jsonEncode(params),
      headers: {
        "App-Language": app_language.$,
        "Content-Type": "application/json"
      },
    );
    log('URL (getSliders) : ${jsonEncode(params)}');
    log('URL (getSliders) : ${response.request?.url}');
    log('Response : ${response.body}');

    return sliderResponseFromJson(response.body);
  }

  Future<SliderResponse> getBannerOneImages() async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/banners-one");
    final response = await http.get(
      url,
      headers: {
        "App-Language": app_language.$,
      },
    );

    log('URL (getBannerOneImages) |${app_language.$}| : ${response.request?.url}');
    log('Response (getBannerOneImages) : ${response.body}');

    return sliderResponseFromJson(response.body);
  }

  Future<SliderResponse> getBannerTwoImages() async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/banners-two");
    final response = await http.get(
      url,
      headers: {
        "App-Language": app_language.$,
      },
    );

    log('URL (getBannerTwoImages) : ${response.request?.url}');
    log('Response : ${response.body}');

    return sliderResponseFromJson(response.body);
  }

  Future<SliderResponse> getBannerThreeImages() async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/banners-three");
    final response = await http.get(
      url,
      headers: {
        "App-Language": app_language.$,
      },
    );

    log('URL (getBannerThreeImages) : ${response.request?.url}');
    log('Response : ${response.body}');

    return sliderResponseFromJson(response.body);
  }
}
