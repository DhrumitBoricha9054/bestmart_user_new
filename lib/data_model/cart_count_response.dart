import 'dart:convert';

class CartCountResponse {
  final int count;
  final bool status;

  CartCountResponse({required this.count, required this.status});

  factory CartCountResponse.fromJson(Map<String, dynamic> json) {
    return CartCountResponse(
      count: json['count'] ?? 0,
      status: json['status'] ?? false,
    );
  }
}

CartCountResponse cartCountResponseFromJson(String str) {
  final jsonData = json.decode(str);
  return CartCountResponse.fromJson(jsonData);
}

// import 'dart:convert';
//
// CartCountResponse cartCountResponseFromJson(String str) =>
//     CartCountResponse.fromJson(json.decode(str));
//
// String cartCountResponseToJson(CartCountResponse data) =>
//     json.encode(data.toJson());
//
// class CartCountResponse {
//   CartCountResponse({
//     required this.count,
//     required this.status,
//   });
//
//   int count;
//   bool status;
//
//   factory CartCountResponse.fromJson(Map<String, dynamic> json) =>
//       CartCountResponse(
//         count: json["count"],
//         status: json["status"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "count": count,
//         "status": status,
//       };
// }
