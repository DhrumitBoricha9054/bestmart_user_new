// To parse this JSON data, do
//
//     final searchSuggestionResponse = searchSuggestionResponseFromJson(jsonString);

import 'dart:convert';

SearchSuggestionResponse searchSuggestionResponseFromJson(String str) {
  final jsonData = json.decode(str);
  return SearchSuggestionResponse.fromJson(jsonData);
}

String searchSuggestionResponseToJson(List<SearchSuggestionResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SearchSuggestionResponse {
  List<Shop>? shop;
  List<Category>? category;
  List<ProductSearch>? product;
  List<PopularSuggestion>? popularSuggestion;

  SearchSuggestionResponse(
      {this.shop, this.category, this.product, this.popularSuggestion});

  SearchSuggestionResponse.fromJson(Map<String, dynamic> json) {
    if (json['Shop'] != null) {
      shop = <Shop>[];
      json['Shop'].forEach((v) {
        shop!.add(new Shop.fromJson(v));
      });
    }
    if (json['Category'] != null) {
      category = <Category>[];
      json['Category'].forEach((v) {
        category!.add(new Category.fromJson(v));
      });
    }
    if (json['Product'] != null) {
      product = <ProductSearch>[];
      json['Product'].forEach((v) {
        product!.add(new ProductSearch.fromJson(v));
      });
    }
    if (json['popular_suggestion'] != null) {
      popularSuggestion = <PopularSuggestion>[];
      json['popular_suggestion'].forEach((v) {
        popularSuggestion!.add(new PopularSuggestion.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.shop != null) {
      data['Shop'] = this.shop!.map((v) => v.toJson()).toList();
    }
    if (this.category != null) {
      data['Category'] = this.category!.map((v) => v.toJson()).toList();
    }
    if (this.product != null) {
      data['Product'] = this.product!.map((v) => v.toJson()).toList();
    }
    if (this.popularSuggestion != null) {
      data['popular_suggestion'] =
          this.popularSuggestion!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

// class Shop {
//   int? id;
//   String? query;
//   String? address;
//   String? logo;
//   int? count;
//   String? type;
//   String? typeString;
//   int? sellerId;
//   int? subCategoryId;
//
//   Shop(
//       {this.id,
//       this.query,
//       this.address,
//       this.logo,
//       this.count,
//       this.type,
//       this.typeString,
//       this.sellerId,
//       this.subCategoryId});
//
//   Shop.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     query = json['query'];
//     address = json['address'];
//     logo = json['logo'];
//     count = json['count'];
//     type = json['type'];
//     typeString = json['type_string'];
//     sellerId = json['seller_id'];
//     subCategoryId = json['sub_category_id'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['query'] = this.query;
//     data['address'] = this.address;
//     data['logo'] = this.logo;
//     data['count'] = this.count;
//     data['type'] = this.type;
//     data['type_string'] = this.typeString;
//     data['seller_id'] = this.sellerId;
//     data['sub_category_id'] = this.subCategoryId;
//     return data;
//   }
// }

// class ProductSearch {
//   int? productId;
//   String? query;
//   String? price;
//   String? image;
//   String? subCategory;
//   int? count;
//   String? type;
//   String? typeString;
//   int? subCategoryId;
//
//   ProductSearch({
//     this.productId,
//     this.query,
//     this.price,
//     this.image,
//     this.subCategory,
//     this.count,
//     this.type,
//     this.typeString,
//     this.subCategoryId,
//   });
//
//   ProductSearch.fromJson(Map<String, dynamic> json) {
//     productId = json['product_id'];
//     query = json['query'];
//     price = json['price'];
//     image = json['image'];
//     subCategory = json['sub_category'];
//     count = json['count'];
//     type = json['type'];
//     typeString = json['type_string'];
//     subCategoryId = json['sub_category_id'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['product_id'] = this.productId;
//     data['query'] = this.query;
//     data['price'] = this.price;
//     data['image'] = this.image;
//     data['sub_category'] = this.subCategory;
//     data['count'] = this.count;
//     data['type'] = this.type;
//     data['type_string'] = this.typeString;
//     data['sub_category_id'] = this.subCategoryId;
//     return data;
//   }
// }

class Shop {
  int? id;
  int? sellerId;
  List<String>? subCategoryIdList;
  String? query;
  String? address;
  String? logo;
  String? shopIcon;
  int? count;
  String? type;
  String? typeString;

  Shop({
    this.id,
    this.sellerId,
    this.subCategoryIdList,
    this.query,
    this.address,
    this.logo,
    this.shopIcon,
    this.count,
    this.type,
    this.typeString,
  });

  Shop.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sellerId = json['seller_id'];

    if (json['sub_category_id'] != null) {
      if (json['sub_category_id'] is List) {
        subCategoryIdList = List<String>.from(json['sub_category_id']);
      } else if (json['sub_category_id'] is String) {
        subCategoryIdList = [json['sub_category_id']];
      }
    }

    query = json['query'];
    address = json['address'];
    logo = json['logo'];
    shopIcon = json['shop_icon'];
    count = json['count'];
    type = json['type'];
    typeString = json['type_string'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['seller_id'] = this.sellerId;
    if (this.subCategoryIdList != null && this.subCategoryIdList!.isNotEmpty) {
      data['sub_category_id'] = this.subCategoryIdList!.join(',');
    }
    data['query'] = this.query;
    data['address'] = this.address;
    data['logo'] = this.logo;
    data['shop_icon'] = this.shopIcon;
    data['count'] = this.count;
    data['type'] = this.type;
    data['type_string'] = this.typeString;
    return data;
  }
}

class Category {
  int? id;
  String? query;
  String? category;
  int? count;
  String? type;
  String? typeString;
  String? categoryIcon;

  Category(
      {this.id,
      this.query,
      this.category,
      this.count,
      this.type,
      this.typeString,
      this.categoryIcon});

  Category.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    query = json['query'];
    category = json['category'];
    count = json['count'];
    type = json['type'];
    typeString = json['type_string'];
    categoryIcon = json['category_icon'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['query'] = this.query;
    data['category'] = this.category;
    data['count'] = this.count;
    data['type'] = this.type;
    data['type_string'] = this.typeString;
    data['category_icon'] = this.categoryIcon;
    return data;
  }
}

class ProductSearch {
  int? productId;
  int? sellerId;
  String? query;
  String? price;
  String? image;
  String? productIcon;
  String? subCategory;
  int? count;
  String? type;
  String? typeString;
  int? subCategoryId;

  ProductSearch({
    this.productId,
    this.sellerId,
    this.query,
    this.price,
    this.image,
    this.productIcon,
    this.subCategory,
    this.count,
    this.type,
    this.typeString,
    this.subCategoryId,
  });

  ProductSearch.fromJson(Map<String, dynamic> json) {
    productId = json['product_id'] is int
        ? json['product_id']
        : int.tryParse(json['product_id']?.toString() ?? '');
    sellerId = json['seller_id'] is int
        ? json['seller_id']
        : int.tryParse(json['seller_id']?.toString() ?? '');
    query = json['query'];
    price = json['price'];
    image = json['image'];
    productIcon = json['product_icon'];
    subCategory = json['sub_category'];
    count = json['count'] is int
        ? json['count']
        : int.tryParse(json['count']?.toString() ?? '');
    type = json['type'];
    typeString = json['type_string'];
    subCategoryId = json['sub_category_id'] is int
        ? json['sub_category_id']
        : int.tryParse(json['sub_category_id']?.toString() ?? '');
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['product_id'] = this.productId;
    data['seller_id'] = this.sellerId;
    data['query'] = this.query;
    data['price'] = this.price;
    data['image'] = this.image;
    data['product_icon'] = this.productIcon;
    data['sub_category'] = this.subCategory;
    data['count'] = this.count;
    data['type'] = this.type;
    data['type_string'] = this.typeString;
    data['sub_category_id'] = this.subCategoryId;
    return data;
  }
}

class PopularSuggestion {
  String? query;
  String? typeString;

  PopularSuggestion({this.query, this.typeString});

  PopularSuggestion.fromJson(Map<String, dynamic> json) {
    query = json['query'];
    typeString = json['type_string'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['query'] = this.query;
    data['type_string'] = this.typeString;
    return data;
  }
}
