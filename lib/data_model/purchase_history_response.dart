class PurchaseHistoryResponse {
  bool? _success;
  int? _status;
  List<HistoryData> _historyData = []; // Initialize here

  PurchaseHistoryResponse({
    required bool success,
    required int status,
    List<HistoryData>? data,
  })  : _success = success,
        _status = status,
        _historyData = data ?? []; // Initialize here

  bool? get success => _success;

  set success(bool? success) => _success = success;

  int? get status => _status;

  set status(int? status) => _status = status;

  List<HistoryData> get historyData => _historyData;

  set historyData(List<HistoryData> historyData) => _historyData = historyData;

  PurchaseHistoryResponse.fromJson(Map<String, dynamic> json) {
    _success = json['success'];
    _status = json['status'];
    if (json['data'] != null) {
      _historyData = <HistoryData>[];
      json['data'].forEach((v) {
        _historyData.add(HistoryData.fromJson(v));
      });
    } else {
      _historyData = [];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['success'] = _success;
    data['status'] = _status;
    data['data'] = _historyData.map((v) => v.toJson()).toList();
    return data;
  }
}

class HistoryData {
  int? _id;
  int? _userId;
  String? _paymentMethod;
  int? _offlinePayment;
  String? _receipt;
  int? _amount;
  String? _status;
  String? _pincode;
  String? _companyName;
  String? _packageName;
  String? _paymentDetails;
  String? _startDate;
  String? _expiryDate;

  HistoryData({
    int? id,
    int? userId,
    String? paymentMethod,
    int? offlinePayment,
    String? receipt,
    int? amount,
    String? status,
    String? pincode,
    String? companyName,
    String? packageName,
    String? paymentDetails,
    String? startDate,
    String? expiryDate,
  })  : _id = id,
        _userId = userId,
        _paymentMethod = paymentMethod,
        _offlinePayment = offlinePayment,
        _receipt = receipt,
        _amount = amount,
        _status = status,
        _pincode = pincode,
        _companyName = companyName,
        _packageName = packageName,
        _paymentDetails = paymentDetails,
        _startDate = startDate,
        _expiryDate = expiryDate;

  int? get id => _id;

  set id(int? id) => _id = id;

  int? get userId => _userId;

  set userId(int? userId) => _userId = userId;

  String? get paymentMethod => _paymentMethod;

  set paymentMethod(String? paymentMethod) => _paymentMethod = paymentMethod;

  int? get offlinePayment => _offlinePayment;

  set offlinePayment(int? offlinePayment) => _offlinePayment = offlinePayment;

  String? get receipt => _receipt;

  set receipt(String? receipt) => _receipt = receipt;

  int? get amount => _amount;

  set amount(int? amount) => _amount = amount;

  String? get status => _status;

  set status(String? status) => _status = status;

  String? get pincode => _pincode;

  set pincode(String? pincode) => _pincode = pincode;

  String? get companyName => _companyName;

  set companyName(String? companyName) => _companyName = companyName;

  String? get packageName => _packageName;

  set packageName(String? packageName) => _packageName = packageName;

  String? get paymentDetails => _paymentDetails;

  set paymentDetails(String? paymentDetails) =>
      _paymentDetails = paymentDetails;

  String? get startDate => _startDate;

  set startDate(String? startDate) => _startDate = startDate;

  String? get expiryDate => _expiryDate;

  set expiryDate(String? expiryDate) => _expiryDate = expiryDate;

  HistoryData.fromJson(Map<String, dynamic> json) {
    _id = json['id'];
    _userId = json['user_id'];
    _paymentMethod = json['payment_method'];
    _offlinePayment = json['offline_payment'];
    _receipt = json['receipt'];
    _amount = json['amount'];
    _status = json['status'];
    _pincode = json['pincode'];
    _companyName = json['company_name'];
    _packageName = json['packageName'];
    _paymentDetails = json['payment_details'];
    _startDate = json['start_date'];
    _expiryDate = json['expiry_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = _id;
    data['user_id'] = _userId;
    data['payment_method'] = _paymentMethod;
    data['offline_payment'] = _offlinePayment;
    data['receipt'] = _receipt;
    data['amount'] = _amount;
    data['status'] = _status;
    data['pincode'] = _pincode;
    data['company_name'] = _companyName;
    data['packageName'] = _packageName;
    data['payment_details'] = _paymentDetails;
    data['start_date'] = _startDate;
    data['expiry_date'] = _expiryDate;
    return data;
  }
}

// class PurchaseHistoryResponse {
//   bool? _success;
//   int? _status;
//   List<HistoryData> _historyData;
//
//   PurchaseHistoryResponse(
//       {required bool success, required int status, List<HistoryData> data}) {
//     if (success != null) {
//       this._success = success;
//     }
//     if (status != null) {
//       this._status = status;
//     }
//     if (data != null) {
//       this._historyData = data;
//     }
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
//   List<HistoryData> get historyData => _historyData;
//
//   set historyData(List<HistoryData> historyData) => _historyData = historyData;
//
//   PurchaseHistoryResponse.fromJson(Map<String, dynamic> json) {
//     _success = json['success'];
//     _status = json['status'];
//     if (json['data'] != null) {
//       _historyData = <HistoryData>[];
//       json['data'].forEach((v) {
//         _historyData.add(new HistoryData.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['success'] = this._success;
//     data['status'] = this._status;
//     if (this._historyData != null) {
//       data['data'] = this._historyData.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
// class HistoryData {
//   int _id;
//   int _userId;
//   String _paymentMethod;
//   int _offlinePayment;
//   String _reciept;
//   int _amount;
//   String _status;
//   String _pincode;
//   String _companyName;
//   String _packageName;
//   String _paymentDetails;
//   String _startDate;
//   String _expiryDate;
//
//   HistoryData(
//       {int id,
//       int userId,
//       String paymentMethod,
//       int offlinePayment,
//       String reciept,
//       int amount,
//       String status,
//       String pincode,
//       String companyName,
//       String packageName,
//       String paymentDetails,
//       String startDate,
//       String expiryDate}) {
//     if (id != null) {
//       this._id = id;
//     }
//     if (userId != null) {
//       this._userId = userId;
//     }
//     if (paymentMethod != null) {
//       this._paymentMethod = paymentMethod;
//     }
//     if (offlinePayment != null) {
//       this._offlinePayment = offlinePayment;
//     }
//     if (reciept != null) {
//       this._reciept = reciept;
//     }
//     if (amount != null) {
//       this._amount = amount;
//     }
//     if (status != null) {
//       this._status = status;
//     }
//     if (pincode != null) {
//       this._pincode = pincode;
//     }
//     if (companyName != null) {
//       this._companyName = companyName;
//     }
//     if (packageName != null) {
//       this._packageName = packageName;
//     }
//     if (paymentDetails != null) {
//       this._paymentDetails = paymentDetails;
//     }
//     if (startDate != null) {
//       this._startDate = startDate;
//     }
//     if (expiryDate != null) {
//       this._expiryDate = expiryDate;
//     }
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
//   String get paymentMethod => _paymentMethod;
//
//   set paymentMethod(String paymentMethod) => _paymentMethod = paymentMethod;
//
//   int get offlinePayment => _offlinePayment;
//
//   set offlinePayment(int offlinePayment) => _offlinePayment = offlinePayment;
//
//   String get reciept => _reciept;
//
//   set reciept(String reciept) => _reciept = reciept;
//
//   int get amount => _amount;
//
//   set amount(int amount) => _amount = amount;
//
//   String get status => _status;
//
//   set status(String status) => _status = status;
//
//   String get pincode => _pincode;
//
//   set pincode(String value) => _pincode = value;
//
//   String get companyName => _companyName;
//
//   set companyName(String companyName) => _companyName = companyName;
//
//   String get packageName => _packageName;
//
//   set packageName(String packageName) => _packageName = packageName;
//
//   String get paymentDetails => _paymentDetails;
//
//   set paymentDetails(String paymentDetails) => _paymentDetails = paymentDetails;
//
//   String get startDate => _startDate;
//
//   set startDate(String startDate) => _startDate = startDate;
//
//   String get expiryDate => _expiryDate;
//
//   set expiryDate(String expiryDate) => _expiryDate = expiryDate;
//
//   HistoryData.fromJson(Map<String, dynamic> json) {
//     _id = json['id'];
//     _userId = json['user_id'];
//     _paymentMethod = json['payment_method'];
//     _offlinePayment = json['offline_payment'];
//     _reciept = json['reciept'];
//     _amount = json['amount'];
//     _status = json['status'];
//     _pincode = json['pincode'];
//     _companyName = json['company_name'];
//     _packageName = json['packageName'];
//     _paymentDetails = json['payment_details'];
//     _startDate = json['start_date'];
//     _expiryDate = json['expiry_date'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this._id;
//     data['user_id'] = this._userId;
//     data['payment_method'] = this._paymentMethod;
//     data['offline_payment'] = this._offlinePayment;
//     data['reciept'] = this._reciept;
//     data['amount'] = this._amount;
//     data['status'] = this._status;
//     data['pincode'] = this._pincode;
//     data['company_name'] = this._companyName;
//     data['packageName'] = this._packageName;
//     data['payment_details'] = this._paymentDetails;
//     data['start_date'] = this._startDate;
//     data['expiry_date'] = this._expiryDate;
//     return data;
//   }
// }
