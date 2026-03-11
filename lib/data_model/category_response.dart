import 'dart:convert';

CategoryResponse categoryResponseFromJson(String str) =>
    CategoryResponse.fromJson(json.decode(str));

String categoryResponseToJson(CategoryResponse data) =>
    json.encode(data.toJson());

class CategoryResponse {
  CategoryResponse({
    required this.categories,
    this.success,
    this.status,
  });

  List<Category> categories;
  bool? success;
  int? status;

  factory CategoryResponse.fromJson(Map<String, dynamic>? json) {
    if (json == null || json['data'] == null) {
      throw Exception("Invalid JSON format or data is null");
    }
    // Ensure 'data' is a list
    if (json['data'] is! List<dynamic>) {
      throw Exception("'data' should be a List in the JSON");
    }

    return CategoryResponse(
      categories: (json['data'] as List<dynamic>)
          .map((categoryJson) => Category.fromJson(categoryJson))
          .toList(),
      success: json['success'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(categories.map((x) => x.toJson())),
    "success": success,
    "status": status,
  };
}

class Category {
  Category({
    this.id,
    this.name,
    this.banner,
    this.icon,
    this.number_of_children,
    this.links,
  });

  int? id;
  String? name;
  String? banner;
  String? icon;
  int? number_of_children;
  Links? links;

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json["id"] ?? 0, // Example default value, adjust as needed
      name: json["name"] ?? "",
      banner: json["banner"] ?? "",
      icon: json["icon"] ?? "",
      number_of_children: json["number_of_children"] ?? 0, // Example default value
      links: json["links"] != null ? Links.fromJson(json["links"]) : Links(),
    );
  }


  // factory Category.fromJson(Map<String, dynamic> json) {
  //   return Category(
  //     id: json["id"] ?? 0, // Example default value, adjust as needed
  //     name: json["name"] ?? "",
  //     banner: json["banner"] ?? "",
  //     icon: json["icon"] ?? "",
  //     number_of_children: json["number_of_children"] ?? 0, // Example default value
  //     links: Links.fromJson(json["links"]),
  //   );
  // }

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "banner": banner,
    "icon": icon,
    "number_of_children": number_of_children,
    "links": links?.toJson(),
  };
}

class Links {
  Links({
    this.products,
    this.subCategories,
  });

  String? products;
  String? subCategories;

  factory Links.fromJson(Map<String, dynamic> json) {
    return Links(
      products: json["products"] ?? "", // Example default value
      subCategories: json["sub_categories"] ?? "", // Example default value
    );
  }

  Map<String, dynamic> toJson() => {
    "products": products,
    "sub_categories": subCategories,
  };
}

