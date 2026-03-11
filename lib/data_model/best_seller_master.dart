import 'get_search_details.dart';

class BestSellerMaster {
  List<BestSellerDetails> data;
  bool? success;
  int? status;

  BestSellerMaster({required this.data, this.success, this.status});

  BestSellerMaster.fromJson(Map<String, dynamic> json)
      : data = List<BestSellerDetails>.empty(
            growable: true), // Initialize data here
        success = json['success'],
        status = json['status'] {
    if (json['data'] != null) {
      data = <BestSellerDetails>[];
      json['data'].forEach((v) {
        data.add(BestSellerDetails.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (this.data.isNotEmpty) {
      data['data'] = this.data.map((v) => v.toJson()).toList();
    }
    data['success'] = success;
    data['status'] = status;
    return data;
  }
}

class BestSellerDetails {
  int? id;
  String? shopName;
  String? shopId;
  String? shopLogo;
  String? shopAddress;
  String? shopRating;
  String? shopDistance;
  String? todayOffer;
  String? youtubeShortsLink;
  String? youtubeShortsDescription;
  List<ShopTime>? shopTimes;
  String? phone;
  List<dynamic> subCategoryIdList = [];
  List<dynamic> subcategoryNameList = [];

  BestSellerDetails({
    this.id,
    this.shopName,
    this.shopLogo,
    this.shopAddress,
    this.shopRating,
    this.shopDistance,
    this.todayOffer,
    this.youtubeShortsLink,
    this.youtubeShortsDescription,
    this.shopTimes,
    this.phone
  });

  BestSellerDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    shopName = json['shopName'];
    shopLogo = json['shopLogo'];
    shopAddress = json['shopAddress'];
    shopRating = json['shopRating'].toString();
    shopDistance = json['shopDistance'];
    shopId = json['shopId'].toString();
    todayOffer = json['todayOffer'] ?? "";
    youtubeShortsLink = json['youtubeShortsLink'] ?? "";
    youtubeShortsDescription = json['youtubeShortsDescription'] ?? "";
    shopTimes = json['shop_times'] != null
        ? (json['shop_times'] as List).map((i) => ShopTime.fromJson(i)).toList()
        : null;
    subCategoryIdList = json['subCategoryId'] ?? "";
    subcategoryNameList = json['subCategoryName'] ?? "";
    phone = json['phone'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['shopName'] = this.shopName;
    data['shopLogo'] = this.shopLogo;
    data['shopAddress'] = this.shopAddress;
    data['shopRating'] = this.shopRating;
    data['shopDistance'] = this.shopDistance;
    data['shopId'] = this.shopId;
    data['todayOffer'] = this.todayOffer;
    data['youtubeShortsLink'] = this.youtubeShortsLink;
    data['youtubeShortsDescription'] = this.youtubeShortsDescription;
    data['shop_times'] = shopTimes?.map((v) => v.toJson()).toList();

    data['subCategoryId'] = this.subCategoryIdList;
    data['subCategoryName'] = this.subcategoryNameList;

    data['phone'] = this.phone;

    return data;
  }
}
