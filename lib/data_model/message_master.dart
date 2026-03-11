class MessageMaster {
  bool _success;
  int _status;
  String _message;

  MessageMaster({
    required bool success,
    required int status,
    required String message,
  })  : _success = success,
        _status = status,
        _message = message;

  bool get success => _success;
  set success(bool success) => _success = success;

  int get status => _status;
  set status(int status) => _status = status;

  String get message => _message;
  set message(String message) => _message = message;

  MessageMaster.fromJson(Map<String, dynamic> json)
      : _success = json['success'] ?? false,
        _status = json['status'] ?? 0,
        _message = json['message'] ?? "";

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = _success;
    data['status'] = _status;
    data['message'] = _message;
    return data;
  }
}
