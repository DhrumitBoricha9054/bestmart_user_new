class InquiryListMaster {
  bool _success;
  int _status;
  String _message;
  int _inquiryUnreadCount;
  List<InquiryDetails> _data;

  InquiryListMaster({
    bool success = false,
    int status = 0,
    String message = "",
    int inquiryUnreadCount = 0,
    List<InquiryDetails> data = const [],
  })  : _success = success,
        _status = status,
        _message = message,
        _inquiryUnreadCount = inquiryUnreadCount,
        _data = data;

  int get inquiryUnreadCount => _inquiryUnreadCount;

  set inquiryUnreadCount(int value) {
    _inquiryUnreadCount = value;
  }

  bool get success => _success;

  set success(bool success) => _success = success;

  int get status => _status;

  set status(int status) => _status = status;

  String get message => _message;

  set message(String message) => _message = message;

  List<InquiryDetails> get data => _data;

  set data(List<InquiryDetails> data) => _data = data;

  InquiryListMaster.fromJson(Map<String, dynamic> json)
      : _success = json['success'] ?? false,
        _status = json['status'] ?? 0,
        _message = json['message'] ?? "",
        _inquiryUnreadCount = json['unReadInquiryCount'] ?? 0,
        _data = (json['data'] as List? ?? [])
            .map((e) => InquiryDetails.fromJson(e as Map<String, dynamic>))
            .toList();

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = _success;
    data['status'] = _status;
    data['message'] = _message;
    data['unReadInquiryCount'] = _inquiryUnreadCount;
    data['data'] = _data.map((v) => v.toJson()).toList();
    return data;
  }
}

class InquiryDetails {
  int _inquiryId;
  String _distance;
  String _inquiryDate;
  CustomerInfo _customerInfo;
  ProductInfo _productInfo;
  SubCategoryInfo _subCategoryInfo;
  ShopInfo _shopInfo;
  int _isRead;

  InquiryDetails({
    required int inquiryId,
    required String distance,
    required String inquiryDate,
    required CustomerInfo customerInfo,
    required ProductInfo productInfo,
    required SubCategoryInfo subCategoryInfo,
    required ShopInfo shopInfo,
    required int isRead,
  })  : _inquiryId = inquiryId,
        _distance = distance,
        _inquiryDate = inquiryDate,
        _customerInfo = customerInfo,
        _productInfo = productInfo,
        _subCategoryInfo = subCategoryInfo,
        _shopInfo = shopInfo,
        _isRead = isRead;

  SubCategoryInfo get subCategoryInfo => _subCategoryInfo;

  set subCategoryInfo(SubCategoryInfo value) {
    _subCategoryInfo = value;
  }

  ShopInfo get shopInfo => _shopInfo;

  set shopInfo(ShopInfo value) {
    _shopInfo = value;
  }

  int get isRead => _isRead;

  set isRead(int value) {
    _isRead = value;
  }

  String get inquiryDate => _inquiryDate;

  set inquiryDate(String value) {
    _inquiryDate = value;
  }

  String get distance => _distance;

  set distance(String value) {
    _distance = value;
  }

  int get inquiryId => _inquiryId;

  set inquiryId(int inquiryId) => _inquiryId = inquiryId;

  CustomerInfo get customerInfo => _customerInfo;

  set customerInfo(CustomerInfo customerInfo) => _customerInfo = customerInfo;

  ProductInfo get productInfo => _productInfo;

  set productInfo(ProductInfo productInfo) => _productInfo = productInfo;

  InquiryDetails.fromJson(Map<String, dynamic> json)
      : _inquiryId = json['inquiryId'] ?? 0, // Provide default value
        _distance = json['Distance'] ?? '',
        _inquiryDate = json['created_at'] ?? '',
        _isRead = json['isRead'] ?? 0, // Provide default value
        _customerInfo = CustomerInfo.fromJson(json['SellerInfo']),
        _productInfo = ProductInfo.fromJson(json['productInfo']),
        _subCategoryInfo = SubCategoryInfo.fromJson(json['subCategoryInfo']),
        _shopInfo = ShopInfo.fromJson(json['ShopInfo']);

  // InquiryDetails.fromJson(Map<String, dynamic> json)
  //     : _inquiryId = json['inquiryId'],
  //       _distance = json['Distance'],
  //       _inquiryDate = json['created_at'],
  //       _isRead = json['isRead'],
  //       _customerInfo = CustomerInfo.fromJson(json['SellerInfo']),
  //       _productInfo = ProductInfo.fromJson(json['productInfo']),
  //       _subCategoryInfo = SubCategoryInfo.fromJson(json['subCategoryInfo']);

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['inquiryId'] = _inquiryId;
    data['Distance'] = _distance;
    data['created_at'] = _inquiryDate;
    data['isRead'] = _isRead;
    data['SellerInfo'] = _customerInfo.toJson();
    data['productInfo'] = _productInfo.toJson();
    data['subCategoryInfo'] = _subCategoryInfo.toJson();
    data['ShopInfo'] = _shopInfo.toJson();
    return data;
  }
}

class CustomerInfo {
  String _name;
  String _image;
  String _address;
  String _userId;
  String _mobile;
  String _lat;
  String _long;

  CustomerInfo({
    required String name,
    required String image,
    required String address,
    required String userId,
    required String mobile,
    required String lat,
    required String long,
  })  : _name = name,
        _image = image,
        _address = address,
        _userId = userId,
        _mobile = mobile,
        _lat = lat,
        _long = long;

  String get userId => _userId;

  set userId(String value) {
    _userId = value;
  }

  String get name => _name;

  set name(String name) => _name = name;

  String get image => _image;

  set image(String image) => _image = image;

  String get address => _address;

  set address(String address) => _address = address;

  String get mobile => _mobile;

  set mobile(String value) {
    _mobile = value;
  }

  CustomerInfo.fromJson(Map<String, dynamic> json)
      : _name = json['name'] ?? '',
        _image = json['image'] ?? '',
        _address = json['address'] ?? '',
        _userId = json['userId']?.toString() ?? '0',
        _mobile = json['mobile']?.toString() ?? '',
        _lat = json['latitude']?.toString() ?? '0.0',
        _long = json['longitude']?.toString() ?? '0.0';

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = _name;
    data['image'] = _image;
    data['address'] = _address;
    data['userId'] = _userId;
    data['mobile'] = _mobile;
    data['lattitude'] = _lat;
    data['longitude'] = _long;
    return data;
  }
}

class ProductInfo {
  String _productName;
  String _productPrice;
  String _productImage;
  String _subCategory;

  ProductInfo({
    required String productName,
    required String productPrice,
    required String productImage,
    required String subCategory,
  })  : _productName = productName,
        _productPrice = productPrice,
        _productImage = productImage,
        _subCategory = subCategory;

  String get subCategory => _subCategory;

  set subCategory(String value) {
    _subCategory = value;
  }

  String get productName => _productName;

  set productName(String productName) => _productName = productName;

  String get productPrice => _productPrice;

  set productPrice(String productPrice) => _productPrice = productPrice;

  String get productImage => _productImage;

  set productImage(String productImage) => _productImage = productImage;

  ProductInfo.fromJson(Map<String, dynamic> json)
      : _productName = json['productName'] ?? '',
        _productPrice = json['productPrice']?.toString() ?? '',
        _productImage = json['productImage'] ?? '',
        _subCategory = json['sub_category_id']?.toString() ?? '';

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['productName'] = _productName;
    data['productPrice'] = _productPrice;
    data['productImage'] = _productImage;
    data['sub_category_id'] = _subCategory;
    return data;
  }
}

class SubCategoryInfo {
  String _subCategoryName;
  String _subCategoryId;

  SubCategoryInfo({
    required String subCategoryName,
    required String subCategoryId,
  })  : _subCategoryName = subCategoryName,
        _subCategoryId = subCategoryId;

  String get subCategoryName => _subCategoryName;

  set subCategoryName(String value) {
    _subCategoryName = value;
  }

  String get subCategoryId => _subCategoryId;

  set subCategoryId(String value) {
    _subCategoryId = value;
  }

  SubCategoryInfo.fromJson(Map<String, dynamic> json)
      : _subCategoryName = json['subCategoryName']?.toString() ?? '',
        _subCategoryId = json['subCategoryId']?.toString() ?? '';

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['subCategoryName'] = _subCategoryName;
    data['subCategoryId'] = _subCategoryId;
    return data;
  }
}

class ShopInfo {
  String _shopName;
  String _shopId;

  ShopInfo({
    required String shopName,
    required String shopId,
  })  : _shopName = shopName,
        _shopId = shopId;

  String get shopName => _shopName;

  set shopName(String value) {
    _shopName = value;
  }

  String get shopId => _shopId;

  set shopId(String value) {
    _shopId = value;
  }

  ShopInfo.fromJson(Map<String, dynamic> json)
      : _shopName = json['shopName']?.toString() ?? '',
        _shopId = json['shopId']?.toString() ?? '';

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['shopName'] = _shopName;
    data['shopId'] = _shopId;
    return data;
  }
}

// class InquiryListMaster {
//   bool _success;
//   int _status;
//   String _message;
//   int _inquiryUnreadCount;
//   List<InquiryDetails> _data;
//
//   InquiryListMaster(
//       {bool success, int status, String message, List<InquiryDetails> data}) {
//     if (success != null) {
//       this._success = success;
//     }
//     if (status != null) {
//       this._status = status;
//     }
//     if (message != null) {
//       this._message = message;
//     }
//     if (data != null) {
//       this._data = data;
//     }
//   }
//
//   int get inquiryUnreadCount => _inquiryUnreadCount ?? 0;
//
//   set inquiryUnreadCount(int value) {
//     _inquiryUnreadCount = value;
//   }
//
//   bool get success => _success;
//
//   set success(bool success) => _success = success;
//
//   int get status => _status;
//
//   set status(int status) => _status = status;
//
//   String get message => _message;
//
//   set message(String message) => _message = message;
//
//   List<InquiryDetails> get data => _data;
//
//   set data(List<InquiryDetails> data) => _data = data;
//
//   InquiryListMaster.fromJson(Map<String, dynamic> json) {
//     _success = json['success'];
//     _status = json['status'];
//     _message = json['message'];
//     _inquiryUnreadCount = json['unReadInquiryCount'];
//     if (json['data'] != null) {
//       _data = <InquiryDetails>[];
//       json['data'].forEach((v) {
//         _data.add(new InquiryDetails.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['success'] = this._success;
//     data['status'] = this._status;
//     data['message'] = this._message;
//     data['unReadInquiryCount'] = this._inquiryUnreadCount;
//     if (this._data != null) {
//       data['data'] = this._data.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
// class InquiryDetails {
//   int _inquiryId;
//   String _distance;
//   String _inquiryDate;
//   CustomerInfo _customerInfo;
//   ProductInfo _productInfo;
//   SubCategoryInfo _subCategoryInfo;
//   int _isRead;
//
//   InquiryDetails(
//       {int inquiryId, CustomerInfo customerInfo, ProductInfo productInfo}) {
//     if (inquiryId != null) {
//       this._inquiryId = inquiryId;
//     }
//     if (customerInfo != null) {
//       this._customerInfo = customerInfo;
//     }
//     if (productInfo != null) {
//       this._productInfo = productInfo;
//     }
//   }
//
//   SubCategoryInfo get subCategoryInfo => _subCategoryInfo;
//
//   set subCategoryInfo(SubCategoryInfo value) {
//     _subCategoryInfo = value;
//   }
//
//   int get isRead => _isRead;
//
//   set isRead(int value) {
//     _isRead = value;
//   }
//
//   String get inquiryDate => _inquiryDate;
//
//   set inquiryDate(String value) {
//     _inquiryDate = value;
//   }
//
//   String get distance => _distance;
//
//   set distance(String value) {
//     _distance = value;
//   }
//
//   int get inquiryId => _inquiryId;
//
//   set inquiryId(int inquiryId) => _inquiryId = inquiryId;
//
//   CustomerInfo get customerInfo => _customerInfo;
//
//   set customerInfo(CustomerInfo customerInfo) => _customerInfo = customerInfo;
//
//   ProductInfo get productInfo => _productInfo;
//
//   set productInfo(ProductInfo productInfo) => _productInfo = productInfo;
//
//   InquiryDetails.fromJson(Map<String, dynamic> json) {
//     _inquiryId = json['inquiryId'];
//     _distance = json['Distance'];
//     _inquiryDate = json['created_at'];
//     _isRead = json['isRead'];
//
//     _customerInfo = json['SellerInfo'] != null
//         ? new CustomerInfo.fromJson(json['SellerInfo'])
//         : null;
//     _productInfo = json['productInfo'] != null
//         ? new ProductInfo.fromJson(json['productInfo'])
//         : null;
//
//     _subCategoryInfo = json['subCategoryInfo'] != null
//         ? new SubCategoryInfo.fromJson(json['subCategoryInfo'])
//         : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['inquiryId'] = this._inquiryId;
//     data['Distance'] = this._distance;
//     data['created_at'] = this._inquiryDate;
//     data['isRead'] = this._isRead;
//
//     if (this._customerInfo != null) {
//       data['SellerInfo'] = this._customerInfo.toJson();
//     }
//     if (this._productInfo != null) {
//       data['productInfo'] = this._productInfo.toJson();
//     }
//     if (this._subCategoryInfo != null) {
//       data['subCategoryInfo'] = this._subCategoryInfo.toJson();
//     }
//     return data;
//   }
// }
//
// class CustomerInfo {
//   String _name;
//   String _image;
//   String _address;
//   String _userId;
//   String _mobile;
//   String _lat;
//   String _long;
//
//   CustomerInfo({String name, String image, String address}) {
//     if (name != null) {
//       this._name = name;
//     }
//     if (image != null) {
//       this._image = image;
//     }
//     if (address != null) {
//       this._address = address;
//     }
//   }
//
//   String get userId => _userId;
//
//   set userId(String value) {
//     _userId = value;
//   }
//
//   String get name => _name;
//
//   set name(String name) => _name = name;
//
//   String get image => _image;
//
//   set image(String image) => _image = image;
//
//   String get address => _address;
//
//   set address(String address) => _address = address;
//
//   String get mobile => _mobile;
//
//   set mobile(String value) {
//     _mobile = value;
//   }
//
//   CustomerInfo.fromJson(Map<String, dynamic> json) {
//     _name = json['name'];
//     _image = json['image'];
//     _address = json['address'];
//     _userId = json['userId'].toString();
//     _mobile = json['mobile'].toString();
//     _lat = json['lattitude'].toString() ?? "0.0";
//     _long = json['longitude'].toString() ?? "0.0";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['name'] = this._name;
//     data['image'] = this._image;
//     data['address'] = this._address;
//     data['userId'] = this._userId;
//     data['mobile'] = this._mobile;
//     data['lattitude'] = this._lat ?? 0.0;
//     data['longitude'] = this._long ?? 0.0;
//     return data;
//   }
// }
//
// class ProductInfo {
//   String _productName;
//   String _productPrice;
//   String _productImage;
//   String _subCategory;
//
//   ProductInfo({String productName, String productPrice, String productImage}) {
//     if (productName != null) {
//       this._productName = productName;
//     }
//     if (productPrice != null) {
//       this._productPrice = productPrice;
//     }
//     if (productImage != null) {
//       this._productImage = productImage;
//     }
//   }
//
//   String get subCategory => _subCategory;
//
//   set subCategory(String value) {
//     _subCategory = value;
//   }
//
//   String get productName => _productName;
//
//   set productName(String productName) => _productName = productName;
//
//   String get productPrice => _productPrice;
//
//   set productPrice(String productPrice) => _productPrice = productPrice;
//
//   String get productImage => _productImage;
//
//   set productImage(String productImage) => _productImage = productImage;
//
//   ProductInfo.fromJson(Map<String, dynamic> json) {
//     _productName = json['productName'];
//     _productPrice = json['productPrice'].toString();
//     _productImage = json['productImage'];
//     _subCategory = json['sub_category_id'].toString() ?? "";
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['productName'] = this._productName;
//     data['productPrice'] = this._productPrice;
//     data['productImage'] = this._productImage;
//     data['sub_category_id'] = this._subCategory;
//     return data;
//   }
// }
//
// class SubCategoryInfo {
//   String _subCategoryName;
//   String _subCategoryId;
//
//   SubCategoryInfo({String subCategoryName, String subCategoryId}) {
//     if (subCategoryName != null) {
//       this._subCategoryName = subCategoryName;
//     }
//     if (subCategoryId != null) {
//       this._subCategoryName = subCategoryId;
//     }
//   }
//
//   String get subCategoryName => _subCategoryName;
//
//   set subCategoryName(String value) {
//     _subCategoryName = value;
//   }
//
//   SubCategoryInfo.fromJson(Map<String, dynamic> json) {
//     _subCategoryName = json['subCategoryName'].toString();
//     _subCategoryId = json['subCategoryId'].toString();
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['subCategoryName'] = this._subCategoryName;
//     data['subCategoryId'] = this._subCategoryId;
//     return data;
//   }
//
//   String get subCategoryId => _subCategoryId;
//
//   set subCategoryId(String value) {
//     _subCategoryId = value;
//   }
// }
