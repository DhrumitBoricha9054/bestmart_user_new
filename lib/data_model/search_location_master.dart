class SearchLocationMaster {
  List<LocationDetails>? _data;
  int? _success;
  String? _message;

  SearchLocationMaster({List<LocationDetails>? data, int? success, String? message}) {
    this._data = data;
    this._success = success;
    this._message = message;
  }

  List<LocationDetails>? get data => _data;
  set data(List<LocationDetails>? data) => _data = data;
  int? get success => _success;
  set success(int? success) => _success = success;
  String? get message => _message;
  set message(String? message) => _message = message;

  SearchLocationMaster.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      _data = <LocationDetails>[];
      json['data'].forEach((v) {
        _data!.add(LocationDetails.fromJson(v));
      });
    }
    _success = json['success'];
    _message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this._data != null) {
      data['data'] = this._data!.map((v) => v.toJson()).toList();
    }
    data['success'] = this._success;
    data['message'] = this._message;
    return data;
  }
}

class LocationDetails {
  int? _id;
  String? _pincode;
  String? _city;
  String? _state;
  String? _district;
  double? _latitude;
  double? _longitude;

  LocationDetails(
      {int? id,
        String? pincode,
        String? city,
        String? state,
        String? district,
        double? latitude,
        double? longitude}) {
    if (id != null) {
      this._id = id;
    }
    if (pincode != null) {
      this._pincode = pincode;
    }
    if (city != null) {
      this._city = city;
    }
    if (state != null) {
      this._state = state;
    }
    if (district != null) {
      this._district = district;
    }
    if (latitude != null) {
      this._latitude = latitude;
    }
    if (longitude != null) {
      this._longitude = longitude;
    }
  }

  int? get id => _id;
  set id(int? id) => _id = id;
  String? get pincode => _pincode;
  set pincode(String? pincode) => _pincode = pincode;
  String? get city => _city;
  set city(String? city) => _city = city;
  String? get state => _state;
  set state(String? state) => _state = state;
  String? get district => _district;
  set district(String? district) => _district = district;
  double? get latitude => _latitude;
  set latitude(double? latitude) => _latitude = latitude;
  double? get longitude => _longitude;
  set longitude(double? longitude) => _longitude = longitude;

  LocationDetails.fromJson(Map<String, dynamic> json) {
    _id = json['id'];
    _pincode = json['pincode'];
    _city = json['city'];
    _state = json['state'];
    _district = json['district'];
    _latitude = json['latitude'];
    _longitude = json['longitude'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this._id;
    data['pincode'] = this._pincode;
    data['city'] = this._city;
    data['state'] = this._state;
    data['district'] = this._district;
    data['latitude'] = this._latitude;
    data['longitude'] = this._longitude;
    return data;
  }
}

// class SearchLocationMaster {
//   List<LocationDetails>? _data;
//   int? _success;
//   String? _message;
//
//   SearchLocationMaster({List<LocationDetails> data, int success, String message}) {
//     if (data != null) {
//       this._data = data;
//     }
//     if (success != null) {
//       this._success = success;
//     }
//     if (message != null) {
//       this._message = message;
//     }
//   }
//
//   List<LocationDetails> get data => _data;
//   set data(List<LocationDetails> data) => _data = data;
//   int get success => _success;
//   set success(int success) => _success = success;
//   String get message => _message;
//   set message(String message) => _message = message;
//
//   SearchLocationMaster.fromJson(Map<String, dynamic> json) {
//     if (json['data'] != null) {
//       _data = <LocationDetails>[];
//       json['data'].forEach((v) {
//         _data.add(new LocationDetails.fromJson(v));
//       });
//     }
//     _success = json['success'];
//     _message = json['message'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this._data != null) {
//       data['data'] = this._data.map((v) => v.toJson()).toList();
//     }
//     data['success'] = this._success;
//     data['message'] = this._message;
//     return data;
//   }
// }
//
// class LocationDetails {
//   int? _id;
//   String? _pincode;
//   String? _city;
//   String? _state;
//   String? _district;
//
//   LocationDetails({int id, String pincode, String city, String state, String district}) {
//     if (id != null) {
//       this._id = id;
//     }
//     if (pincode != null) {
//       this._pincode = pincode;
//     }
//     if (city != null) {
//       this._city = city;
//     }
//     if (state != null) {
//       this._state = state;
//     }
//     if (district != null) {
//       this._district = district;
//     }
//   }
//
//   int get id => _id;
//   set id(int id) => _id = id;
//   String get pincode => _pincode;
//   set pincode(String pincode) => _pincode = pincode;
//   String get city => _city;
//   set city(String city) => _city = city;
//   String get state => _state;
//   set state(String state) => _state = state;
//   String get district => _district;
//   set district(String district) => _district = district;
//
//   LocationDetails.fromJson(Map<String, dynamic> json) {
//     _id = json['id'];
//     _pincode = json['pincode'].toString();
//     _city = json['city'];
//     _state = json['state'];
//     _district = json['district'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this._id;
//     data['pincode'] = this._pincode;
//     data['city'] = this._city;
//     data['state'] = this._state;
//     data['district'] = this._district;
//     return data;
//   }
// }