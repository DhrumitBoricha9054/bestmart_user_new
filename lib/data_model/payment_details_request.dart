// class PaymentDetailsRequest {
//   String _userId = '';
//   String _packageId = '';
//   String _method = '';
//   PaymentDetails _paymentDetails;
//   String _gstNumber = '';
//   String _status = '';
//   String _companyName = '';
//
//   PaymentDetailsRequest(
//       {String? userId,
//       String? packageId,
//       String? method,
//       required PaymentDetails paymentDetails,
//       String? gstNumber,
//       String? status,
//       String? companyName}) {
//     if (userId != null) {
//       this._userId = userId;
//     }
//     if (packageId != null) {
//       this._packageId = packageId;
//     }
//     if (method != null) {
//       this._method = method;
//     }
//     if (paymentDetails != null) {
//       this._paymentDetails = paymentDetails;
//     }
//
//     if (gstNumber != null) {
//       this._gstNumber = gstNumber;
//     }
//     if (status != null) {
//       this._status = status;
//     }
//     if (companyName != null) {
//       this._companyName = companyName;
//     }
//   }
//
//   String get userId => _userId;
//
//   set userId(String userId) => _userId = userId;
//
//   String get packageId => _packageId;
//
//   set packageId(String packageId) => _packageId = packageId;
//
//   String get method => _method;
//
//   set method(String method) => _method = method;
//
//   PaymentDetails get paymentDetails => _paymentDetails;
//
//   set paymentDetails(PaymentDetails paymentDetails) =>
//       _paymentDetails = paymentDetails;
//
//   String get gstNumber => _gstNumber;
//
//   set gstNumber(String gstNumber) => _gstNumber = gstNumber;
//
//   String get status => _status;
//
//   set status(String status) => _status = status;
//
//   String get companyName => _companyName;
//
//   set companyName(String companyName) => _companyName = companyName;
//
//   PaymentDetailsRequest.fromJson(Map<String, dynamic> json) {
//     _userId = json['userId'];
//     _packageId = json['packageId'];
//     _method = json['method'];
//     _paymentDetails = (json['payment_details'] != null
//         ? new PaymentDetails.fromJson(json['payment_details'])
//         : null)!;
//     _gstNumber = json['gstNumber'];
//     _status = json['status'];
//     _companyName = json['companyName'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['userId'] = this._userId;
//     data['packageId'] = this._packageId;
//     data['method'] = this._method;
//
//     if (this._paymentDetails != null) {
//       data['payment_details'] = this._paymentDetails.toJson();
//     }
//     if (this._gstNumber != null) {
//       data['gstNumber'] = this._gstNumber;
//     }
//     data['status'] = this._status;
//     if (this._companyName != null) {
//       data['companyName'] = this._companyName;
//     }
//     return data;
//   }
// }
//
// class PaymentDetails {
//   String _id = '';
//   String _method = '';
//   String _amount = '';
//   String _currency = '';
//
//   PaymentDetails(
//       {required String id,
//       required String method,
//       required String amount,
//       required String currency}) {
//     if (id != null) {
//       this._id = id;
//     }
//     if (method != null) {
//       this._method = method;
//     }
//     if (amount != null) {
//       this._amount = amount;
//     }
//     if (currency != null) {
//       this._currency = currency;
//     }
//   }
//
//   String get id => _id;
//
//   set id(String id) => _id = id;
//
//   String get method => _method;
//
//   set method(String method) => _method = method;
//
//   String get amount => _amount;
//
//   set amount(String amount) => _amount = amount;
//
//   String get currency => _currency;
//
//   set currency(String currency) => _currency = currency;
//
//   PaymentDetails.fromJson(Map<String, dynamic> json) {
//     _id = json['id'];
//     _method = json['payWith'];
//     _amount = json['amount'];
//     _currency = json['currency'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this._id;
//     data['payWith'] = this._method;
//     data['amount'] = this._amount;
//     data['currency'] = this._currency;
//     return data;
//   }
// }

/// upper side old model

class PaymentDetailsRequest {
  String _userId;
  String _packageId;
  String _method;
  PaymentDetails _paymentDetails;
  String _gstNumber;
  String _status;
  String _companyName;

  PaymentDetailsRequest(
      {String? userId,
      String? packageId,
      String? method,
      PaymentDetails? paymentDetails,
      String? gstNumber,
      String? status,
      String? companyName})
      : _userId = userId ?? '',
        _packageId = packageId ?? '',
        _method = method ?? '',
        _paymentDetails = paymentDetails ?? PaymentDetails(),
        _gstNumber = gstNumber ?? '',
        _status = status ?? '',
        _companyName = companyName ?? '';

  String get userId => _userId;

  set userId(String userId) => _userId = userId;

  String get packageId => _packageId;

  set packageId(String packageId) => _packageId = packageId;

  String get method => _method;

  set method(String method) => _method = method;

  PaymentDetails get paymentDetails => _paymentDetails;

  set paymentDetails(PaymentDetails paymentDetails) =>
      _paymentDetails = paymentDetails;

  String get gstNumber => _gstNumber;

  set gstNumber(String gstNumber) => _gstNumber = gstNumber;

  String get status => _status;

  set status(String status) => _status = status;

  String get companyName => _companyName;

  set companyName(String companyName) => _companyName = companyName;

  PaymentDetailsRequest.fromJson(Map<String, dynamic> json)
      : _userId = json['userId'] ?? '',
        _packageId = json['packageId'] ?? '',
        _method = json['method'] ?? '',
        _paymentDetails = PaymentDetails.fromJson(json['payment_details']),
        _gstNumber = json['gstNumber'] ?? '',
        _status = json['status'] ?? '',
        _companyName = json['companyName'] ?? '';

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userId'] = this._userId;
    data['packageId'] = this._packageId;
    data['method'] = this._method;

    data['payment_details'] = this._paymentDetails.toJson();

    data['gstNumber'] = this._gstNumber;
    data['status'] = this._status;
    data['companyName'] = this._companyName;

    return data;
  }
}

class PaymentDetails {
  String _id = '';
  String _method = '';
  String _amount = '';
  String _currency = '';

  PaymentDetails({String? id, String? method, String? amount, String? currency})
      : _id = id ?? '',
        _method = method ?? '',
        _amount = amount ?? '',
        _currency = currency ?? '';

  String get id => _id;

  set id(String id) => _id = id;

  String get method => _method;

  set method(String method) => _method = method;

  String get amount => _amount;

  set amount(String amount) => _amount = amount;

  String get currency => _currency;

  set currency(String currency) => _currency = currency;

  PaymentDetails.fromJson(Map<String, dynamic> json)
      : _id = json['id'],
        _method = json['payWith'],
        _amount = json['amount'],
        _currency = json['currency'];

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this._id;
    data['payWith'] = this._method;
    data['amount'] = this._amount;
    data['currency'] = this._currency;
    return data;
  }
}
