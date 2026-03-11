
import 'dart:convert';

List<BestSellerListByCategoryModel> searchCategorySellerFromJson(String str) {
  final jsonData = json.decode(str);
  return List<BestSellerListByCategoryModel>.from(
      jsonData['data'].map((x) => BestSellerListByCategoryModel.fromJson(x))
  );
}


class BestSellerListByCategoryModel {
  List<BestSellerListByCategory>? _data;
  bool? _success;
  int? _status;

  BestSellerListByCategoryModel(
      {List<BestSellerListByCategory>? data, bool? success, int? status}) {
    if (data != null) {
      this._data = data;
    }
    if (success != null) {
      this._success = success;
    }
    if (status != null) {
      this._status = status;
    }
  }

  List<BestSellerListByCategory>? get data => _data;
  set data(List<BestSellerListByCategory>? data) => _data = data;
  bool? get success => _success;
  set success(bool? success) => _success = success;
  int? get status => _status;
  set status(int? status) => _status = status;

  BestSellerListByCategoryModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      _data = <BestSellerListByCategory>[];
      json['data'].forEach((v) {
        _data!.add(new BestSellerListByCategory.fromJson(v));
      });
    }
    _success = json['success'];
    _status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this._data != null) {
      data['data'] = this._data!.map((v) => v.toJson()).toList();
    }
    data['success'] = this._success;
    data['status'] = this._status;
    return data;
  }
}

class BestSellerListByCategory {
  int? _id;
  String? _shopName;
  int? _shopId;
  String? _shopLogo;
  String? _shopAddress;
  String? _todayOffer;
  String? _youtubeShortsLink;
  String? _youtubeShortsDescription;
  List<String>? _subCategoryId;
  String? _phone;
  List<String>? _subCategoryName;
  dynamic _shopRating;
  String? _shopDistance;

  BestSellerListByCategory(
      {int? id,
        String? shopName,
        int? shopId,
        String? shopLogo,
        String? shopAddress,
        String? todayOffer,
        String? youtubeShortsLink,
        String? youtubeShortsDescription,
        List<String>? subCategoryId,
        String? phone,
        List<String>? subCategoryName,
        dynamic shopRating,
        String? shopDistance}) {
    if (id != null) {
      this._id = id;
    }
    if (shopName != null) {
      this._shopName = shopName;
    }
    if (shopId != null) {
      this._shopId = shopId;
    }
    if (shopLogo != null) {
      this._shopLogo = shopLogo;
    }
    if (shopAddress != null) {
      this._shopAddress = shopAddress;
    }
    if (todayOffer != null) {
      this._todayOffer = todayOffer;
    }
    if (youtubeShortsLink != null) {
      this._youtubeShortsLink = youtubeShortsLink;
    }
    if (youtubeShortsDescription != null) {
      this._youtubeShortsDescription = youtubeShortsDescription;
    }
    if (subCategoryId != null) {
      this._subCategoryId = subCategoryId;
    }
    if (phone != null) {
      this._phone = phone;
    }
    if (subCategoryName != null) {
      this._subCategoryName = subCategoryName;
    }
    if (shopRating != null) {
      this._shopRating = shopRating;
    }
    if (shopDistance != null) {
      this._shopDistance = shopDistance;
    }
  }

  int? get id => _id;
  set id(int? id) => _id = id;
  String? get shopName => _shopName;
  set shopName(String? shopName) => _shopName = shopName;
  int? get shopId => _shopId;
  set shopId(int? shopId) => _shopId = shopId;
  String? get shopLogo => _shopLogo;
  set shopLogo(String? shopLogo) => _shopLogo = shopLogo;
  String? get shopAddress => _shopAddress;
  set shopAddress(String? shopAddress) => _shopAddress = shopAddress;
  String? get todayOffer => _todayOffer;
  set todayOffer(String? todayOffer) => _todayOffer = todayOffer;
  String? get youtubeShortsLink => _youtubeShortsLink;
  set youtubeShortsLink(String? youtubeShortsLink) => _youtubeShortsLink = youtubeShortsLink;
  String? get youtubeShortsDescription => _youtubeShortsDescription;
  set youtubeShortsDescription(String? youtubeShortsDescription) => _youtubeShortsDescription = youtubeShortsDescription;
  List<String>? get subCategoryId => _subCategoryId;
  set subCategoryId(List<String>? subCategoryId) =>
      _subCategoryId = subCategoryId;
  String? get phone => _phone;
  set phone(String? phone) => _phone = phone;
  List<String>? get subCategoryName => _subCategoryName;
  set subCategoryName(List<String>? subCategoryName) =>
      _subCategoryName = subCategoryName;
  dynamic get shopRating => _shopRating;
  set shopRating(dynamic shopRating) => _shopRating = shopRating;
  String? get shopDistance => _shopDistance;
  set shopDistance(String? shopDistance) => _shopDistance = shopDistance;

  BestSellerListByCategory.fromJson(Map<String, dynamic> json) {
    _id = json['id'];
    _shopName = json['shopName'];
    _shopId = json['shopId'];
    _shopLogo = json['shopLogo'];
    _shopAddress = json['shopAddress'];
    _todayOffer = json['todayOffer'];
    _youtubeShortsLink = json['youtubeShortsLink'] ?? "";
    _youtubeShortsDescription = json['youtubeShortsDescription'] ?? "";
    _subCategoryId = json['subCategoryId'].cast<String>();
    _phone = json['phone'];
    _subCategoryName = json['subCategoryName'].cast<String>();
    _shopRating = json['shopRating'];
    _shopDistance = json['shopDistance'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this._id;
    data['shopName'] = this._shopName;
    data['shopId'] = this._shopId;
    data['shopLogo'] = this._shopLogo;
    data['shopAddress'] = this._shopAddress;
    data['todayOffer'] = this._todayOffer;
    data['youtubeShortsLink'] = this._youtubeShortsLink;
    data['youtubeShortsDescription'] = this._youtubeShortsDescription;
    data['subCategoryId'] = this._subCategoryId;
    data['phone'] = this._phone;
    data['subCategoryName'] = this._subCategoryName;
    data['shopRating'] = this._shopRating;
    data['shopDistance'] = this._shopDistance;
    return data;
  }
}
