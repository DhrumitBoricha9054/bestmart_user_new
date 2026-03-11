class GoogleAddressM {
  late PlusCode _plusCode;
  late List<Results> _results;
  late String _status;

  GoogleAddressM({
    required PlusCode plusCode,
    required List<Results> results,
    required String status,
  })   : _plusCode = plusCode,
        _results = results,
        _status = status;

  PlusCode get plusCode => _plusCode;

  set plusCode(PlusCode plusCode) => _plusCode = plusCode;

  List<Results> get results => _results;

  set results(List<Results> results) => _results = results;

  String get status => _status;

  set status(String status) => _status = status;

  GoogleAddressM.fromJson(Map<String, dynamic> json)
      : _plusCode = PlusCode.fromJson(json['plus_code'] ?? {}),
        _results = (json['results'] as List?)
            ?.map((e) => Results.fromJson(e ?? {}))
            .toList() ??
            [],
        _status = json['status'] ?? '';

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['plus_code'] = _plusCode.toJson();
    data['results'] = _results.map((v) => v.toJson()).toList();
    data['status'] = _status;
    return data;
  }
}

class PlusCode {
  late String _compoundCode;
  late String _globalCode;

  PlusCode({required String compoundCode, required String globalCode})
      : _compoundCode = compoundCode,
        _globalCode = globalCode;

  String get compoundCode => _compoundCode;

  set compoundCode(String compoundCode) => _compoundCode = compoundCode;

  String get globalCode => _globalCode;

  set globalCode(String globalCode) => _globalCode = globalCode;

  PlusCode.fromJson(Map<String, dynamic> json)
      : _compoundCode = json['compound_code'] ?? '',
        _globalCode = json['global_code'] ?? '';

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['compound_code'] = _compoundCode;
    data['global_code'] = _globalCode;
    return data;
  }
}

class Results {
  late List<AddressComponents> _addressComponents;
  late String _formattedAddress;
  late Geometry _geometry;
  late String _placeId;
  late PlusCode _plusCode;
  late List<String> _types;

  Results({
    required List<AddressComponents> addressComponents,
    required String formattedAddress,
    required Geometry geometry,
    required String placeId,
    required PlusCode plusCode,
    required List<String> types,
  })   : _addressComponents = addressComponents,
        _formattedAddress = formattedAddress,
        _geometry = geometry,
        _placeId = placeId,
        _plusCode = plusCode,
        _types = types;

  List<AddressComponents> get addressComponents => _addressComponents;

  set addressComponents(List<AddressComponents> addressComponents) =>
      _addressComponents = addressComponents;

  String get formattedAddress => _formattedAddress;

  set formattedAddress(String formattedAddress) =>
      _formattedAddress = formattedAddress;

  Geometry get geometry => _geometry;

  set geometry(Geometry geometry) => _geometry = geometry;

  String get placeId => _placeId;

  set placeId(String placeId) => _placeId = placeId;

  PlusCode get plusCode => _plusCode;

  set plusCode(PlusCode plusCode) => _plusCode = plusCode;

  List<String> get types => _types;

  set types(List<String> types) => _types = types;

  Results.fromJson(Map<String, dynamic> json)
      : _addressComponents = (json['address_components'] as List?)
      ?.map((e) => AddressComponents.fromJson(e ?? {}))
      .toList() ??
      [],
        _formattedAddress = json['formatted_address'] ?? '',
        _geometry = Geometry.fromJson(json['geometry'] ?? {}),
        _placeId = json['place_id'] ?? '',
        _plusCode = PlusCode.fromJson(json['plus_code'] ?? {}),
        _types = List<String>.from(json['types'] ?? []);

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['address_components'] =
        _addressComponents.map((v) => v.toJson()).toList();
    data['formatted_address'] = _formattedAddress;
    data['geometry'] = _geometry.toJson();
    data['place_id'] = _placeId;
    data['plus_code'] = _plusCode.toJson();
    data['types'] = _types;
    return data;
  }
}

class AddressComponents {
  late String _longName;
  late String _shortName;
  late List<String> _types;

  AddressComponents({
    required String longName,
    required String shortName,
    required List<String> types,
  })   : _longName = longName,
        _shortName = shortName,
        _types = types;

  String get longName => _longName;

  set longName(String longName) => _longName = longName;

  String get shortName => _shortName;

  set shortName(String shortName) => _shortName = shortName;

  List<String> get types => _types;

  set types(List<String> types) => _types = types;

  AddressComponents.fromJson(Map<String, dynamic> json)
      : _longName = json['long_name'] ?? '',
        _shortName = json['short_name'] ?? '',
        _types = List<String>.from(json['types'] ?? []);

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['long_name'] = _longName;
    data['short_name'] = _shortName;
    data['types'] = _types;
    return data;
  }
}

class Geometry {
  late Location _location;
  late String _locationType;
  late Viewport _viewport;
  late Viewport _bounds;

  Geometry({
    required Location location,
    required String locationType,
    required Viewport viewport,
    required Viewport bounds,
  })   : _location = location,
        _locationType = locationType,
        _viewport = viewport,
        _bounds = bounds;

  Location get location => _location;

  set location(Location location) => _location = location;

  String get locationType => _locationType;

  set locationType(String locationType) => _locationType = locationType;

  Viewport get viewport => _viewport;

  set viewport(Viewport viewport) => _viewport = viewport;

  Viewport get bounds => _bounds;

  set bounds(Viewport bounds) => _bounds = bounds;

  Geometry.fromJson(Map<String, dynamic> json)
      : _location = Location.fromJson(json['location'] ?? {}),
        _locationType = json['location_type'] ?? '',
        _viewport = Viewport.fromJson(json['viewport'] ?? {}),
        _bounds = Viewport.fromJson(json['bounds'] ?? {});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['location'] = _location.toJson();
    data['location_type'] = _locationType;
    data['viewport'] = _viewport.toJson();
    data['bounds'] = _bounds.toJson();
    return data;
  }
}

class Location {
  double _lat;
  double _lng;

  Location({required double lat, required double lng})
      : _lat = lat,
        _lng = lng;

  double get lat => _lat;

  set lat(double lat) => _lat = lat ?? 0.0; // Handle nullable value

  double get lng => _lng;

  set lng(double lng) => _lng = lng ?? 0.0; // Handle nullable value

  Location.fromJson(Map<String, dynamic> json)
      : _lat = json['lat'] ?? 0.0, // Handle nullable value
        _lng = json['lng'] ?? 0.0; // Handle nullable value

  Map<String, dynamic> toJson() {
    return {'lat': _lat, 'lng': _lng};
  }
}

class Viewport {
  late Location _northeast;
  late Location _southwest;

  Viewport({required Location northeast, required Location southwest})
      : _northeast = northeast,
        _southwest = southwest;

  Location get northeast => _northeast;

  set northeast(Location northeast) => _northeast = northeast;

  Location get southwest => _southwest;

  set southwest(Location southwest) => _southwest = southwest;

  Viewport.fromJson(Map<String, dynamic> json)
      : _northeast = Location.fromJson(json['northeast'] ?? {}),
        _southwest = Location.fromJson(json['southwest'] ?? {});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['northeast'] = _northeast.toJson();
    data['southwest'] = _southwest.toJson();
    return data;
  }
}



// class GoogleAddressM {
//   PlusCode _plusCode;
//   List<Results> _results;
//   String _status;
//
//   GoogleAddressM(
//       {required PlusCode plusCode,
//       required List<Results> results,
//       required String status}) {
//     if (plusCode != null) {
//       this._plusCode = plusCode;
//     }
//     if (results != null) {
//       this._results = results;
//     }
//     if (status != null) {
//       this._status = status;
//     }
//   }
//
//   PlusCode get plusCode => _plusCode;
//
//   set plusCode(PlusCode plusCode) => _plusCode = plusCode;
//
//   List<Results> get results => _results;
//
//   set results(List<Results> results) => _results = results;
//
//   String get status => _status;
//
//   set status(String status) => _status = status;
//
//   GoogleAddressM.fromJson(Map<String, dynamic> json) {
//     _plusCode = json['plus_code'] != null
//         ? new PlusCode.fromJson(json['plus_code'])
//         : null;
//     if (json['results'] != null) {
//       _results = <Results>[];
//       json['results'].forEach((v) {
//         _results.add(new Results.fromJson(v));
//       });
//     }
//     _status = json['status'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this._plusCode != null) {
//       data['plus_code'] = this._plusCode.toJson();
//     }
//     if (this._results != null) {
//       data['results'] = this._results.map((v) => v.toJson()).toList();
//     }
//     data['status'] = this._status;
//     return data;
//   }
// }
//
// class PlusCode {
//   String _compoundCode;
//   String _globalCode;
//
//   PlusCode({String compoundCode, String globalCode}) {
//     if (compoundCode != null) {
//       this._compoundCode = compoundCode;
//     }
//     if (globalCode != null) {
//       this._globalCode = globalCode;
//     }
//   }
//
//   String get compoundCode => _compoundCode;
//
//   set compoundCode(String compoundCode) => _compoundCode = compoundCode;
//
//   String get globalCode => _globalCode;
//
//   set globalCode(String globalCode) => _globalCode = globalCode;
//
//   PlusCode.fromJson(Map<String, dynamic> json) {
//     _compoundCode = json['compound_code'];
//     _globalCode = json['global_code'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['compound_code'] = this._compoundCode;
//     data['global_code'] = this._globalCode;
//     return data;
//   }
// }
//
// class Results {
//   List<AddressComponents> _addressComponents;
//   String _formattedAddress;
//   Geometry _geometry;
//   String _placeId;
//   PlusCode _plusCode;
//   List<String> _types;
//
//   Results(
//       {List<AddressComponents> addressComponents,
//       String formattedAddress,
//       Geometry geometry,
//       String placeId,
//       PlusCode plusCode,
//       List<String> types}) {
//     if (addressComponents != null) {
//       this._addressComponents = addressComponents;
//     }
//     if (formattedAddress != null) {
//       this._formattedAddress = formattedAddress;
//     }
//     if (geometry != null) {
//       this._geometry = geometry;
//     }
//     if (placeId != null) {
//       this._placeId = placeId;
//     }
//     if (plusCode != null) {
//       this._plusCode = plusCode;
//     }
//     if (types != null) {
//       this._types = types;
//     }
//   }
//
//   List<AddressComponents> get addressComponents => _addressComponents;
//
//   set addressComponents(List<AddressComponents> addressComponents) =>
//       _addressComponents = addressComponents;
//
//   String get formattedAddress => _formattedAddress;
//
//   set formattedAddress(String formattedAddress) =>
//       _formattedAddress = formattedAddress;
//
//   Geometry get geometry => _geometry;
//
//   set geometry(Geometry geometry) => _geometry = geometry;
//
//   String get placeId => _placeId;
//
//   set placeId(String placeId) => _placeId = placeId;
//
//   PlusCode get plusCode => _plusCode;
//
//   set plusCode(PlusCode plusCode) => _plusCode = plusCode;
//
//   List<String> get types => _types;
//
//   set types(List<String> types) => _types = types;
//
//   Results.fromJson(Map<String, dynamic> json) {
//     if (json['address_components'] != null) {
//       _addressComponents = <AddressComponents>[];
//       json['address_components'].forEach((v) {
//         _addressComponents.add(new AddressComponents.fromJson(v));
//       });
//     }
//     _formattedAddress = json['formatted_address'];
//     _geometry = json['geometry'] != null
//         ? new Geometry.fromJson(json['geometry'])
//         : null;
//     _placeId = json['place_id'];
//     _plusCode = json['plus_code'] != null
//         ? new PlusCode.fromJson(json['plus_code'])
//         : null;
//     _types = json['types'].cast<String>();
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this._addressComponents != null) {
//       data['address_components'] =
//           this._addressComponents.map((v) => v.toJson()).toList();
//     }
//     data['formatted_address'] = this._formattedAddress;
//     if (this._geometry != null) {
//       data['geometry'] = this._geometry.toJson();
//     }
//     data['place_id'] = this._placeId;
//     if (this._plusCode != null) {
//       data['plus_code'] = this._plusCode.toJson();
//     }
//     data['types'] = this._types;
//     return data;
//   }
// }
//
// class AddressComponents {
//   String _longName;
//   String _shortName;
//   List<String> _types;
//
//   AddressComponents({String longName, String shortName, List<String> types}) {
//     if (longName != null) {
//       this._longName = longName;
//     }
//     if (shortName != null) {
//       this._shortName = shortName;
//     }
//     if (types != null) {
//       this._types = types;
//     }
//   }
//
//   String get longName => _longName;
//
//   set longName(String longName) => _longName = longName;
//
//   String get shortName => _shortName;
//
//   set shortName(String shortName) => _shortName = shortName;
//
//   List<String> get types => _types;
//
//   set types(List<String> types) => _types = types;
//
//   AddressComponents.fromJson(Map<String, dynamic> json) {
//     _longName = json['long_name'];
//     _shortName = json['short_name'];
//     _types = json['types'].cast<String>();
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['long_name'] = this._longName;
//     data['short_name'] = this._shortName;
//     data['types'] = this._types;
//     return data;
//   }
// }

// class Geometry {
//   Location _location;
//   String _locationType;
//   Viewport _viewport;
//   Viewport _bounds;
//
//   Geometry(
//       {Location location,
//       String locationType,
//       Viewport viewport,
//       Viewport bounds}) {
//     if (location != null) {
//       this._location = location;
//     }
//     if (locationType != null) {
//       this._locationType = locationType;
//     }
//     if (viewport != null) {
//       this._viewport = viewport;
//     }
//     if (bounds != null) {
//       this._bounds = bounds;
//     }
//   }
//
//   Location get location => _location;
//
//   set location(Location location) => _location = location;
//
//   String get locationType => _locationType;
//
//   set locationType(String locationType) => _locationType = locationType;
//
//   Viewport get viewport => _viewport;
//
//   set viewport(Viewport viewport) => _viewport = viewport;
//
//   Viewport get bounds => _bounds;
//
//   set bounds(Viewport bounds) => _bounds = bounds;
//
//   Geometry.fromJson(Map<String, dynamic> json) {
//     _location = json['location'] != null
//         ? new Location.fromJson(json['location'])
//         : null;
//     _locationType = json['location_type'];
//     _viewport = json['viewport'] != null
//         ? new Viewport.fromJson(json['viewport'])
//         : null;
//     _bounds =
//         json['bounds'] != null ? new Viewport.fromJson(json['bounds']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this._location != null) {
//       data['location'] = this._location.toJson();
//     }
//     data['location_type'] = this._locationType;
//     if (this._viewport != null) {
//       data['viewport'] = this._viewport.toJson();
//     }
//     if (this._bounds != null) {
//       data['bounds'] = this._bounds.toJson();
//     }
//     return data;
//   }
// }

// class Location {
//   double? _lat;
//   double? _lng;
//
//   Location({required double lat, required double lng}) {
//     if (lat != null) {
//       this._lat = lat;
//     }
//     if (lng != null) {
//       this._lng = lng;
//     }
//   }
//
//   double get lat => _lat;
//
//   set lat(double lat) => _lat = lat;
//
//   double get lng => _lng;
//
//   set lng(double lng) => _lng = lng;
//
//   Location.fromJson(Map<String, dynamic> json) {
//     _lat = json['lat'];
//     _lng = json['lng'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['lat'] = this._lat;
//     data['lng'] = this._lng;
//     return data;
//   }
// }
//
// class Viewport {
//   Location _northeast;
//   Location _southwest;
//
//   Viewport({Location northeast, Location southwest}) {
//     if (northeast != null) {
//       this._northeast = northeast;
//     }
//     if (southwest != null) {
//       this._southwest = southwest;
//     }
//   }
//
//   Location get northeast => _northeast;
//
//   set northeast(Location northeast) => _northeast = northeast;
//
//   Location get southwest => _southwest;
//
//   set southwest(Location southwest) => _southwest = southwest;
//
//   Viewport.fromJson(Map<String, dynamic> json) {
//     _northeast = json['northeast'] != null
//         ? new Location.fromJson(json['northeast'])
//         : null;
//     _southwest = json['southwest'] != null
//         ? new Location.fromJson(json['southwest'])
//         : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this._northeast != null) {
//       data['northeast'] = this._northeast.toJson();
//     }
//     if (this._southwest != null) {
//       data['southwest'] = this._southwest.toJson();
//     }
//     return data;
//   }
// }



