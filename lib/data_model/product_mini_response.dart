// To parse this JSON data, do
//
//     final productMiniResponse = productMiniResponseFromJson(jsonString);
//https://app.quicktype.io/
import 'dart:convert';
import 'dart:developer';

// ProductMiniResponse productMiniResponseFromJson(String str) =>
//     ProductMiniResponse.fromJson(json.decode(str));
//
// String productMiniResponseToJson(ProductMiniResponse data) =>
//     json.encode(data.toJson());
//
// class ProductMiniResponse {
//   ProductMiniResponse({
//     required this.products,
//     this.meta,
//     this.success,
//     this.status,
//   });
//
//   List<Product> products;
//   bool? success;
//   int? status;
//   Meta? meta;
//
//   factory ProductMiniResponse.fromJson(Map<String, dynamic> json) =>
//       ProductMiniResponse(
//         products:
//             List<Product>.from(json["data"].map((x) => Product.fromJson(x))),
//         meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
//         success: json["success"],
//         status: json["status"],
//       );
//
//   Map<String, dynamic> toJson() => {
//         "data": List<dynamic>.from(products.map((x) => x.toJson())),
//         "meta": meta == null ? null : meta?.toJson(),
//         "success": success,
//         "status": status,
//       };
// }



ProductMiniResponse productMiniResponseFromJson(String str) {
  try {
    final jsonData = json.decode(str);
    if (jsonData is! Map<String, dynamic>) {
      throw FormatException('Expected a Map<String, dynamic> but got ${jsonData.runtimeType}');
    }
    return ProductMiniResponse.fromJson(jsonData);
  } catch (e) {
    log('Error parsing JSON: $e');
    log('JSON String: $str');
    throw FormatException('Invalid JSON format');
  }
}

String productMiniResponseToJson(ProductMiniResponse data) =>
    json.encode(data.toJson());

class ProductMiniResponse {
  ProductMiniResponse({
    required this.products,
    this.meta,
    this.success,
    this.status,
  });

  List<Product> products;
  bool? success;
  int? status;
  Meta? meta;

  factory ProductMiniResponse.fromJson(Map<String, dynamic> json) =>
      ProductMiniResponse(
        products:
        List<Product>.from(json["data"].map((x) => Product.fromJson(x))),
        meta: json["meta"] == null ? null : Meta.fromJson(json["meta"]),
        success: json["success"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(products.map((x) => x.toJson())),
    "meta": meta == null ? null : meta?.toJson(),
    "success": success,
    "status": status,
  };
}

class Product {
  Product(
      {this.id,
      this.name,
      this.sellerName,
      this.sellerAdd,
      this.thumbnail_image,
      this.main_price,
      this.stroked_price,
      this.has_discount,
      this.discount,
      this.rating,
      this.sales,
      required this.links,
      this.isAskPrice,
      this.shopDistance});

  int? id;
  String? name;
  String? sellerName;
  String? sellerAdd;
  String? thumbnail_image;
  String? main_price;
  String? stroked_price;
  bool? has_discount;
  var discount;
  int? rating;
  int? sales;
  String? isAskPrice;
  String? shopDistance;
  Links links;

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json["id"],
        name: json["name"],
        sellerName: json["sellerName"],
        sellerAdd: json["sellerAdd"],
        thumbnail_image: json["thumbnail_image"],
        main_price: json["main_price"],
        stroked_price: json["stroked_price"],
        has_discount: json["has_discount"],
        discount: json["discount"],
        rating: json["rating"].toInt(),
        sales: json["sales"],
        links: Links.fromJson(json["links"]),
        isAskPrice: json["ask_for_price"].toString(),
        shopDistance: json["shopDistance"].toString(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "sellerName": sellerName,
        "sellerAdd": sellerAdd,
        "thumbnail_image": thumbnail_image,
        "main_price": main_price,
        "stroked_price": stroked_price,
        "has_discount": has_discount,
        "discount": discount,
        "rating": rating,
        "sales": sales,
        "links": links.toJson(),
        "ask_for_price": isAskPrice,
        "shopDistance": shopDistance,
      };

  bool matches(Product selectedProduct) {
    // Use name or other relevant properties for filtering
    return this.name == selectedProduct.name;
  }

}

class Links {
  Links({
    this.details,
  });

  String? details;

  factory Links.fromJson(Map<String, dynamic> json) => Links(
        details: json["details"],
      );

  Map<String, dynamic> toJson() => {
        "details": details,
      };
}

class Meta {
  Meta({
    this.currentPage,
    this.from,
    this.lastPage,
    this.path,
    this.perPage,
    this.to,
    this.total,
  });

  int? currentPage;
  int? from;
  int? lastPage;
  String? path;
  int? perPage;
  int? to;
  int? total;

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
        currentPage: json["current_page"],
        from: json["from"],
        lastPage: json["last_page"],
        path: json["path"],
        perPage: json["per_page"],
        to: json["to"],
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "current_page": currentPage,
        "from": from,
        "last_page": lastPage,
        "path": path,
        "per_page": perPage,
        "to": to,
        "total": total,
      };
}
