// To parse this JSON data, do
//
//     final shopDetailsResponse = shopDetailsResponseFromJson(jsonString);
// https://app.quicktype.io/
import 'dart:convert';

import 'get_search_details.dart';

ShopDetailsResponse shopDetailsResponseFromJson(String str) =>
    ShopDetailsResponse.fromJson(json.decode(str));

String shopDetailsResponseToJson(ShopDetailsResponse data) =>
    json.encode(data.toJson());

class ShopDetailsResponse {
  ShopDetailsResponse({
    required this.shop,
    this.success,
    this.status,
  });

  Shop shop;
  bool? success;
  int? status;

  factory ShopDetailsResponse.fromJson(Map<String, dynamic> json) =>
      ShopDetailsResponse(
        shop: Shop.fromJson(json["data"]),
        success: json["success"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "data": shop.toJson(),
        "success": success,
        "status": status,
      };
}

class Shop {
  Shop({
    this.id,
    this.user_id,
    this.name,
    this.logo,
    required this.sliders,
    this.address,
    this.facebook,
    this.google,
    this.twitter,
    this.true_rating,
    this.rating,
    this.shopTimes,
  });

  int? id;
  int? user_id;
  String? name;
  String? logo;
  List<String> sliders;
  String? address;
  String? facebook;
  String? google;
  String? twitter;
  double? true_rating; // Use double for mixed types
  double? rating; // Use double for mixed types
  List<ShopTime>? shopTimes;

  factory Shop.fromJson(Map<String, dynamic> json) => Shop(
        id: json["id"],
        user_id: json["user_id"],
        name: json["name"],
        logo: json["logo"],
        sliders: List<String>.from(json["sliders"].map((x) => x)),
        address: json["address"] == null ? null : json["address"],
        facebook: json["facebook"] == null ? null : json["facebook"],
        google: json["google"] == null ? null : json["google"],
        twitter: json["twitter"] == null ? null : json["twitter"],
        true_rating: _parseToDouble(json["true_rating"]),
        rating: _parseToDouble(json["rating"]),
        shopTimes: json['shop_times'] != null
            ? (json['shop_times'] as List)
                .map((i) => ShopTime.fromJson(i))
                .toList()
            : null,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": user_id,
        "name": name,
        "logo": logo,
        "sliders": List<dynamic>.from(sliders.map((x) => x)),
        "address": address == null ? null : address,
        "facebook": facebook == null ? null : facebook,
        "google": google == null ? null : google,
        "twitter": twitter == null ? null : twitter,
        "true_rating": true_rating,
        "rating": rating,
        'shop_times': shopTimes?.map((v) => v.toJson()).toList(),
      };

  // Helper function to handle both int and double
  static double? _parseToDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    return null; // Handle unexpected types or throw an error if needed
  }
}

// class Shop {
//   Shop({
//     this.id,
//     this.user_id,
//     this.name,
//     this.logo,
//     required this.sliders,
//     this.address,
//     this.facebook,
//     this.google,
//     this.twitter,
//     this.true_rating,
//     this.rating,
//   });
//
//   int? id;
//   int? user_id;
//   String? name;
//   String? logo;
//   List<String> sliders;
//   String? address;
//   String? facebook;
//   String? google;
//   String? twitter;
//   int? true_rating;
//   int? rating;
//
//   factory Shop.fromJson(Map<String, dynamic> json) => Shop(
//         id: json["id"],
//         user_id: json["user_id"],
//         name: json["name"],
//         logo: json["logo"],
//         sliders: List<String>.from(json["sliders"].map((x) => x)),
//         address: json["address"] == null ? null : json["address"],
//         facebook: json["facebook"] == null ? null : json["facebook"],
//         google: json["google"] == null ? null : json["google"],
//         twitter: json["twitter"] == null ? null : json["twitter"],
//         true_rating: json["true_rating"],
//         rating: json["rating"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "id": id,
//         "user_id": user_id,
//         "name": name,
//         "logo": logo,
//         "sliders": List<dynamic>.from(sliders.map((x) => x)),
//         "address": address == null ? null : address,
//         "facebook": facebook == null ? null : facebook,
//         "google": google == null ? null : google,
//         "twitter": twitter == null ? null : twitter,
//         "true_rating": true_rating,
//         "rating": rating,
//       };
// }
