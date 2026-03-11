// class BusinessPartnerMaster {
//   BusinessPartnerDetails _result;
//   bool? _success;
//   int? _status;
//
//   BusinessPartnerMaster(
//       {required BusinessPartnerDetails result,
//       required bool success,
//       required int status}) {
//     if (result != null) {
//       this._result = result;
//     }
//     if (success != null) {
//       this._success = success;
//     }
//     if (status != null) {
//       this._status = status;
//     }
//   }
//
//   BusinessPartnerDetails get result => _result;
//
//   set result(BusinessPartnerDetails result) => _result = result;
//
//   bool get success => _success;
//
//   set success(bool success) => _success = success;
//
//   int get status => _status;
//
//   set status(int status) => _status = status;
//
//   BusinessPartnerMaster.fromJson(Map<String, dynamic> json) {
//     _result = json['result'] != null
//         ? new BusinessPartnerDetails.fromJson(json['result'])
//         : null;
//     _success = json['success'];
//     _status = json['status'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this._result != null) {
//       data['result'] = this._result.toJson();
//     }
//     data['success'] = this._success;
//     data['status'] = this._status;
//     return data;
//   }
// }

/// upper old code

class BusinessPartnerMaster {
  BusinessPartnerDetails? _result;
  bool? _success;
  int? _status;

  BusinessPartnerMaster({
    required BusinessPartnerDetails result,
    required bool success,
    required int status,
  })  : _result = result,
        _success = success,
        _status = status;

  BusinessPartnerDetails? get result => _result;

  set result(BusinessPartnerDetails? result) => _result = result;

  bool? get success => _success;

  set success(bool? success) => _success = success;

  int? get status => _status;

  set status(int? status) => _status = status;

  BusinessPartnerMaster.fromJson(Map<String, dynamic> json)
      : _result = json['result'] != null
            ? BusinessPartnerDetails.fromJson(json['result'])
            : null,
        _success = json['success'],
        _status = json['status'];

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (_result != null) {
      data['result'] = _result!.toJson();
    }
    data['success'] = _success;
    data['status'] = _status;
    return data;
  }
}

class BusinessPartnerDetails {
  int? _id;
  int? _userId;
  int? _packageId;
  String? _pincode;
  int? _sharing;
  int? _limitation;
  String? _partnerType;
  String? _city;
  String? _state;
  String? _expiryDate;
  String? _createdAt;
  String? _updatedAt;
  CustomerPackage? _customerPackage;

  // Constructor
  BusinessPartnerDetails({
    int? id,
    int? userId,
    int? packageId,
    String? pincode,
    int? sharing,
    int? limitation,
    String? partnerType,
    String? city,
    String? state,
    String? expiryDate,
    String? createdAt,
    String? updatedAt,
    CustomerPackage? customerPackage,
  })  : _id = id,
        _userId = userId,
        _packageId = packageId,
        _pincode = pincode,
        _sharing = sharing,
        _limitation = limitation,
        _partnerType = partnerType,
        _city = city,
        _state = state,
        _expiryDate = expiryDate,
        _createdAt = createdAt,
        _updatedAt = updatedAt,
        _customerPackage = customerPackage;

  // Getters and setters
  int? get id => _id;
  set id(int? id) => _id = id;

  int? get userId => _userId;
  set userId(int? userId) => _userId = userId;

  int? get packageId => _packageId;
  set packageId(int? packageId) => _packageId = packageId;

  String? get pincode => _pincode;
  set pincode(String? pincode) => _pincode = pincode;

  int? get sharing => _sharing;
  set sharing(int? sharing) => _sharing = sharing;

  int? get limitation => _limitation;
  set limitation(int? limitation) => _limitation = limitation;

  String? get partnerType => _partnerType;
  set partnerType(String? partnerType) => _partnerType = partnerType;

  String? get city => _city;
  set city(String? city) => _city = city;

  String? get state => _state;
  set state(String? state) => _state = state;

  String? get expiryDate => _expiryDate;
  set expiryDate(String? expiryDate) => _expiryDate = expiryDate;

  String? get createdAt => _createdAt;
  set createdAt(String? createdAt) => _createdAt = createdAt;

  String? get updatedAt => _updatedAt;
  set updatedAt(String? updatedAt) => _updatedAt = updatedAt;

  CustomerPackage? get customerPackage => _customerPackage;
  set customerPackage(CustomerPackage? customerPackage) =>
      _customerPackage = customerPackage;

  // JSON serialization
  BusinessPartnerDetails.fromJson(Map<String, dynamic> json)
      : _id = json['id'],
        _userId = json['user_id'],
        _packageId = json['package_id'],
        _pincode = json['pincode'],
        _sharing = json['sharing'],
        _limitation = json['limitation'],
        _partnerType = json['partner_type'],
        _city = json['city'],
        _state = json['state'],
        _expiryDate = json['expiry_date'],
        _createdAt = json['created_at'],
        _updatedAt = json['updated_at'],
        _customerPackage = CustomerPackage.fromJson(json['customer_package']);

  Map<String, dynamic> toJson() {
    return {
      'id': _id,
      'user_id': _userId,
      'package_id': _packageId,
      'pincode': _pincode,
      'city': _city,
      'state': _state,
      'sharing': _sharing,
      'limitation': _limitation,
      'partner_type': _partnerType,
      'expiry_date': _expiryDate,
      'created_at': _createdAt,
      'updated_at': _updatedAt,
      'customer_package': _customerPackage?.toJson(),
    };
  }
}


class CustomerPackage {
  int? _id;
  String? _name;
  int? _amount;
  int? _limitation;
  int? _sharing;
  int? _productUpload;
  String? _logo;
  String? _createdAt;
  String? _updatedAt;

  // Constructor
  CustomerPackage({
    int? id,
    String? name,
    int? amount,
    int? limitation,
    int? sharing,
    int? productUpload,
    String? logo,
    String? createdAt,
    String? updatedAt,
  })  : _id = id,
        _name = name,
        _amount = amount,
        _limitation = limitation,
        _sharing = sharing,
        _productUpload = productUpload,
        _logo = logo,
        _createdAt = createdAt,
        _updatedAt = updatedAt;

  // Getters and setters
  int? get id => _id;
  set id(int? id) => _id = id;

  String? get name => _name;
  set name(String? name) => _name = name;

  int? get amount => _amount;
  set amount(int? amount) => _amount = amount;

  int? get limitation => _limitation;
  set limitation(int? limitation) => _limitation = limitation;

  int? get sharing => _sharing;
  set sharing(int? sharing) => _sharing = sharing;

  int? get productUpload => _productUpload;
  set productUpload(int? productUpload) => _productUpload = productUpload;

  String? get logo => _logo;
  set logo(String? logo) => _logo = logo;

  String? get createdAt => _createdAt;
  set createdAt(String? createdAt) => _createdAt = createdAt;

  String? get updatedAt => _updatedAt;
  set updatedAt(String? updatedAt) => _updatedAt = updatedAt;

  // JSON serialization
  CustomerPackage.fromJson(Map<String, dynamic> json)
      : _id = json['id'],
        _name = json['name'],
        _amount = json['amount'],
        _limitation = json['limitation'],
        _sharing = json['sharing'],
        _productUpload = json['product_upload'],
        _logo = json['logo'],
        _createdAt = json['created_at'],
        _updatedAt = json['updated_at'];

  Map<String, dynamic> toJson() {
    return {
      'id': _id,
      'name': _name,
      'amount': _amount,
      'limitation': _limitation,
      'sharing': _sharing,
      'product_upload': _productUpload,
      'logo': _logo,
      'created_at': _createdAt,
      'updated_at': _updatedAt,
    };
  }
}


// class BusinessPartnerDetails {
//   int _id;
//   int _userId;
//   int _packageId;
//   String _pincode;
//   int _sharing;
//   int _limitation;
//   String _partnerType;
//   String _city;
//   String _state;
//   String _expiryDate;
//   String _createdAt;
//   String _updatedAt;
//   CustomerPackage _customerPackage;
//
//   int get limitation => _limitation;
//
//   set limitation(int value) {
//     _limitation = value;
//   }
//
//   int get id => _id;
//
//   set id(int id) => _id = id;
//
//   int get userId => _userId;
//
//   set userId(int userId) => _userId = userId;
//
//   int get packageId => _packageId;
//
//   set packageId(int packageId) => _packageId = packageId;
//
//   String get pincode => _pincode;
//
//   set pincode(String pincode) => _pincode = pincode;
//
//   int get sharing => _sharing;
//
//   set sharing(int sharing) => _sharing = sharing;
//
//   String get partnerType => _partnerType;
//
//   set partnerType(String partnerType) => _partnerType = partnerType;
//
//   String get expiryDate => _expiryDate;
//
//   set expiryDate(String expiryDate) => _expiryDate = expiryDate;
//
//   String get createdAt => _createdAt;
//
//   set createdAt(String createdAt) => _createdAt = createdAt;
//
//   String get updatedAt => _updatedAt;
//
//   set updatedAt(String updatedAt) => _updatedAt = updatedAt;
//
//   CustomerPackage get customerPackage => _customerPackage;
//
//   set customerPackage(CustomerPackage customerPackage) =>
//       _customerPackage = customerPackage;
//
//   String get city => _city;
//
//   set city(String value) {
//     _city = value;
//   }
//
//   BusinessPartnerDetails.fromJson(Map<String, dynamic> json) {
//     _id = json['id'];
//     _userId = json['user_id'];
//     _packageId = json['package_id'];
//     _pincode = json['pincode'];
//     _sharing = json['sharing'];
//     _limitation = json['limitation'];
//     _partnerType = json['partner_type'];
//     _expiryDate = json['expiry_date'];
//     _createdAt = json['created_at'];
//     _updatedAt = json['updated_at'];
//     _city = json['city'];
//     _state = json['state'];
//     _customerPackage = (json['customer_package'] != null
//         ? new CustomerPackage.fromJson(json['customer_package'])
//         : null);
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this._id;
//     data['user_id'] = this._userId;
//     data['package_id'] = this._packageId;
//     data['pincode'] = this._pincode;
//     data['city'] = this._city;
//     data['state'] = this._state;
//     data['sharing'] = this._sharing;
//     data['limitation'] = this._limitation;
//     data['partner_type'] = this._partnerType;
//     data['expiry_date'] = this._expiryDate;
//     data['created_at'] = this._createdAt;
//     data['updated_at'] = this._updatedAt;
//     if (this._customerPackage != null) {
//       data['customer_package'] = this._customerPackage.toJson();
//     }
//     return data;
//   }
//
//   String get state => _state;
//
//   set state(String value) {
//     _state = value;
//   }
// }
//
// class CustomerPackage {
//   int _id;
//   String _name;
//   int _amount;
//   int _limitation;
//   int _sharing;
//   int _productUpload;
//   String _logo;
//   String _createdAt;
//   String _updatedAt;
//
//   CustomerPackage(
//       {required int id,
//       required String name,
//       required int amount,
//       required int limitation,
//       required int sharing,
//       required int productUpload,
//       required String logo,
//       required String createdAt,
//       required String updatedAt}) {
//     if (id != null) {
//       this._id = id;
//     }
//     if (name != null) {
//       this._name = name;
//     }
//     if (amount != null) {
//       this._amount = amount;
//     }
//     if (limitation != null) {
//       this._limitation = limitation;
//     }
//     if (sharing != null) {
//       this._sharing = sharing;
//     }
//     if (productUpload != null) {
//       this._productUpload = productUpload;
//     }
//     if (logo != null) {
//       this._logo = logo;
//     }
//     if (createdAt != null) {
//       this._createdAt = createdAt;
//     }
//     if (updatedAt != null) {
//       this._updatedAt = updatedAt;
//     }
//   }
//
//   int get id => _id;
//
//   set id(int id) => _id = id;
//
//   String get name => _name;
//
//   set name(String name) => _name = name;
//
//   int get amount => _amount;
//
//   set amount(int amount) => _amount = amount;
//
//   int get limitation => _limitation;
//
//   set limitation(int limitation) => _limitation = limitation;
//
//   int get sharing => _sharing;
//
//   set sharing(int sharing) => _sharing = sharing;
//
//   int get productUpload => _productUpload;
//
//   set productUpload(int productUpload) => _productUpload = productUpload;
//
//   String get logo => _logo;
//
//   set logo(String logo) => _logo = logo;
//
//   String get createdAt => _createdAt;
//
//   set createdAt(String createdAt) => _createdAt = createdAt;
//
//   String get updatedAt => _updatedAt;
//
//   set updatedAt(String updatedAt) => _updatedAt = updatedAt;
//
//   CustomerPackage.fromJson(Map<String, dynamic> json) {
//     _id = json['id'];
//     _name = json['name'];
//     _amount = json['amount'];
//     _limitation = json['limitation'];
//     _sharing = json['sharing'];
//     _productUpload = json['product_upload'];
//     _logo = json['logo'];
//     _createdAt = json['created_at'];
//     _updatedAt = json['updated_at'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this._id;
//     data['name'] = this._name;
//     data['amount'] = this._amount;
//     data['limitation'] = this._limitation;
//     data['sharing'] = this._sharing;
//     data['product_upload'] = this._productUpload;
//     data['logo'] = this._logo;
//     data['created_at'] = this._createdAt;
//     data['updated_at'] = this._updatedAt;
//     return data;
//   }
// }
