class GetShopSearchDetails {
  List<GetShop>? shop;

  GetShopSearchDetails({this.shop});

  factory GetShopSearchDetails.fromJson(Map<String, dynamic> json) {
    return GetShopSearchDetails(
      shop: json['Shop'] != null
          ? List<GetShop>.from(
              json['Shop'].map((item) => GetShop.fromJson(item)))
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (shop != null) {
      data['Shop'] = shop!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class GetShop {
  dynamic? id;
  dynamic? sellerId;
  String? subCategoryId;
  String? query;
  String? todayOffer;
  List<ShopTime>? shopTimes;
  String? sponsored;
  List<String>? subCategoryName;
  String? shopAddress;
  String? shopDistance;
  dynamic? shopRating;
  dynamic? reviewsCount;
  String? phone;
  String? shopName;
  String? shopLogo;
  dynamic? count;
  String? type;
  String? typeString;

  GetShop({
    this.id,
    this.sellerId,
    this.subCategoryId,
    this.query,
    this.todayOffer,
    this.shopTimes,
    this.sponsored,
    this.subCategoryName,
    this.shopAddress,
    this.shopDistance,
    this.shopRating,
    this.reviewsCount,
    this.phone,
    this.shopName,
    this.shopLogo,
    this.count,
    this.type,
    this.typeString,
  });

  factory GetShop.fromJson(Map<String, dynamic> json) {
    return GetShop(
      id: json['id'],
      sellerId: json['seller_id'],
      subCategoryId: json['subCategoryId'],
      query: json['query'],
      todayOffer: json['todayOffer'],
      shopTimes: json['shop_times'] != null
          ? (json['shop_times'] as List)
              .map((i) => ShopTime.fromJson(i))
              .toList()
          : null,
      sponsored: json['sponsored'],
      subCategoryName: json['subCategoryName'] is String
          ? [json['subCategoryName']]
          : json['subCategoryName'] != null
              ? List<String>.from(json['subCategoryName'])
              : [],
      shopAddress: json['shopAddress'],
      shopDistance: json['shopDistance'],
      shopRating: json['shopRating'],
      reviewsCount: json['reviewsCount'],
      phone: json['phone'],
      shopName: json['shopName'],
      shopLogo: json['shopLogo'],
      count: json['count'],
      type: json['type'],
      typeString: json['type_string'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['seller_id'] = sellerId;
    data['subCategoryId'] = subCategoryId;
    data['query'] = query;
    data['todayOffer'] = todayOffer;
    data['shop_times'] = shopTimes?.map((v) => v.toJson()).toList();
    data['sponsored'] = sponsored;
    data['subCategoryName'] = subCategoryName;
    data['shopAddress'] = shopAddress;
    data['shopDistance'] = shopDistance;
    data['shopRating'] = shopRating;
    data['reviewsCount'] = reviewsCount;
    data['phone'] = phone;
    data['shopName'] = shopName;
    data['shopLogo'] = shopLogo;
    data['count'] = count;
    data['type'] = type;
    data['type_string'] = typeString;
    return data;
  }
}

class ShopTime {
  int? id;
  String? day;
  String? firstOpenTime;
  String? firstCloseTime;
  String? secondOpenTime;
  String? secondCloseTime;
  bool? isClosed;
  bool? isLunch;

  ShopTime({
    this.id,
    this.day,
    this.firstOpenTime,
    this.firstCloseTime,
    this.secondOpenTime,
    this.secondCloseTime,
    this.isClosed,
    this.isLunch,
  });

  factory ShopTime.fromJson(Map<String, dynamic> json) {
    return ShopTime(
      id: json['id'],
      day: json['day'],
      firstOpenTime: json['first_open_time'],
      firstCloseTime: json['first_close_time'],
      secondOpenTime: json['second_open_time'],
      secondCloseTime: json['second_close_time'],
      isClosed: json['is_closed'],
      isLunch: json['is_lunch'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['day'] = day;
    data['first_open_time'] = firstOpenTime;
    data['first_close_time'] = firstCloseTime;
    data['second_open_time'] = secondOpenTime;
    data['second_close_time'] = secondCloseTime;
    data['is_closed'] = isClosed;
    data['is_lunch'] = isLunch;
    return data;
  }
}

class GetProductSearchDetails {
  List<GetProduct>? product;

  GetProductSearchDetails({this.product});

  GetProductSearchDetails.fromJson(Map<String, dynamic> json) {
    if (json['Product'] != null) {
      product = <GetProduct>[];
      json['Product'].forEach((v) {
        product!.add(new GetProduct.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.product != null) {
      data['Product'] = this.product!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class GetProduct {
  dynamic? id;
  String? sellerAddress;
  dynamic? rating;
  dynamic? askForPrice;
  dynamic? sellerId;
  String? sellerPhone;
  String? distance;
  String? query;
  String? price;
  String? image;
  String? subCategory;
  dynamic? subCategoryId; // Updated to dynamic
  dynamic? count;
  String? type;
  String? typeString;

  GetProduct({
    this.id,
    this.sellerAddress,
    this.rating,
    this.askForPrice,
    this.sellerId,
    this.sellerPhone,
    this.distance,
    this.query,
    this.price,
    this.image,
    this.subCategory,
    this.subCategoryId, // Updated to dynamic
    this.count,
    this.type,
    this.typeString,
  });

  factory GetProduct.fromJson(Map<String, dynamic> json) {
    return GetProduct(
      id: json['id'],
      sellerAddress: json['seller_address'],
      rating: json['rating'],
      askForPrice: json['ask_for_price'],
      sellerId: json['seller_id'],
      sellerPhone: json['seller_phone'],
      distance: json['distance'],
      query: json['query'],
      price: json['price'],
      image: json['image'],
      subCategory: json['sub_category'],
      subCategoryId: json['sub_category_id'] is dynamic
          ? json['sub_category_id'] as dynamic
          : int.tryParse(json['sub_category_id'] ?? ''),
      count: json['count'],
      type: json['type'],
      typeString: json['type_string'],
    );
  }

  // factory GetProduct.fromJson(Map<String, dynamic> json) {
  //   return GetProduct(
  //     id: json['id'],
  //     sellerAddress: json['seller_address'],
  //     rating: json['rating'],
  //     askForPrice: json['ask_for_price'],
  //     sellerId: json['seller_id'],
  //     sellerPhone: json['seller_phone'],
  //     distance: json['distance'],
  //     query: json['query'],
  //     price: json['price'],
  //     image: json['image'],
  //     subCategory: json['sub_category'],
  //     subCategoryId: json['sub_category_id'] is dynamic
  //         ? json['sub_category_id'] as dynamic
  //         : dynamic.tryParse(json['sub_category_id'] ?? ''), // Handle both dynamic and String
  //     count: json['count'],
  //     type: json['type'],
  //     typeString: json['type_string'],
  //   );
  // }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['seller_address'] = sellerAddress;
    data['rating'] = rating;
    data['ask_for_price'] = askForPrice;
    data['seller_id'] = sellerId;
    data['seller_phone'] = sellerPhone;
    data['distance'] = distance;
    data['query'] = query;
    data['price'] = price;
    data['image'] = image;
    data['sub_category'] = subCategory;
    data['sub_category_id'] = subCategoryId; // Updated to dynamic
    data['count'] = count;
    data['type'] = type;
    data['type_string'] = typeString;
    return data;
  }
}
