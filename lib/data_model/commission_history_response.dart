class CommissionHistoryResponse {
  bool _success;
  int _status;
  String _message;
  List<HistoryData> _historyData;

  CommissionHistoryResponse({
    required bool success,
    required int status,
    required String message,
    required List<HistoryData> historyData,
  })  : _success = success,
        _status = status,
        _message = message,
        _historyData = historyData;

  bool get success => _success;

  set success(bool success) => _success = success;

  int get status => _status;

  set status(int status) => _status = status;

  String get message => _message;

  set message(String message) => _message = message;

  List<HistoryData> get historyData => _historyData;

  set historyData(List<HistoryData> historyData) => _historyData = historyData;

  CommissionHistoryResponse.fromJson(Map<String, dynamic> json)
      : _success = json['success'],
        _status = json['status'],
        _message = json['message'],
        _historyData = (json['data'] as List)
            .map((e) => HistoryData.fromJson(e as Map<String, dynamic>))
            .toList();

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = _success;
    data['status'] = _status;
    data['message'] = _message;
    data['data'] = _historyData.map((v) => v.toJson()).toList();
    return data;
  }
}

class HistoryData {
  String _sellerName;
  String _contactNo;
  String _email;
  String _date;
  String _sellerPack;
  double _amount;

  HistoryData({
    required String sellerName,
    required String contactNo,
    required String email,
    required String date,
    required String sellerPack,
    required double amount,
  })  : _sellerName = sellerName,
        _contactNo = contactNo,
        _email = email,
        _date = date,
        _sellerPack = sellerPack,
        _amount = amount;

  String get sellerName => _sellerName;

  set sellerName(String sellerName) => _sellerName = sellerName;

  String get contactNo => _contactNo;

  set contactNo(String contactNo) => _contactNo = contactNo;

  String get email => _email;

  set email(String email) => _email = email;

  String get date => _date;

  set date(String date) => _date = date;

  String get sellerPack => _sellerPack;

  set sellerPack(String sellerPack) => _sellerPack = sellerPack;

  double get amount => _amount;

  set amount(double amount) => _amount = amount;

  HistoryData.fromJson(Map<String, dynamic> json)
      : _sellerName = json['sellerName'],
        _contactNo = json['contactNo'],
        _email = json['email'],
        _date = json['date'],
        _sellerPack = json['sellerPack'],
        _amount = (json['amount'] as num).toDouble();

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['sellerName'] = _sellerName;
    data['contactNo'] = _contactNo;
    data['email'] = _email;
    data['date'] = _date;
    data['sellerPack'] = _sellerPack;
    data['amount'] = _amount;
    return data;
  }
}
