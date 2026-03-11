class SearchProdPin {
  List<SearchData>? _searchData;
  Links? _links;
  Meta? _meta;
  bool? _success;
  int? _status;

  SearchProdPin({
    List<SearchData>? searchData,
    Links? links,
    Meta? meta,
    bool? success,
    int? status,
  })  : _searchData = searchData,
        _links = links,
        _meta = meta,
        _success = success,
        _status = status;

  List<SearchData>? get searchData => _searchData;

  set searchData(List<SearchData>? searchData) => _searchData = searchData;

  Links? get links => _links;

  set links(Links? links) => _links = links;

  Meta? get meta => _meta;

  set meta(Meta? meta) => _meta = meta;

  bool? get success => _success;

  set success(bool? success) => _success = success;

  int? get status => _status;

  set status(int? status) => _status = status;

  SearchProdPin.fromJson(Map<String, dynamic> json)
      : _searchData = json['data'] != null
            ? List<SearchData>.from(
                json['data'].map((x) => SearchData.fromJson(x)))
            : null,
        _links = json['links'] != null ? Links.fromJson(json['links']) : null,
        _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null,
        _success = json['success'],
        _status = json['status'];

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (_searchData != null) {
      data['data'] = _searchData!.map((x) => x.toJson()).toList();
    }
    if (_links != null) {
      data['links'] = _links!.toJson();
    }
    if (_meta != null) {
      data['meta'] = _meta!.toJson();
    }
    data['success'] = _success;
    data['status'] = _status;
    return data;
  }
}

class SearchData {
  int? _id;
  String? _name;
  String? _thumbnailImage;
  bool? _hasDiscount;
  String? _discount;
  String? _strokedPrice;
  String? _mainPrice;
  int? _rating;
  int? _sales;
  String? _subCategoryId;
  String? _subcategoryName;
  Links? _links;

  SearchData(
      {int? id,
      String? name,
      String? thumbnailImage,
      bool? hasDiscount,
      String? discount,
      String? strokedPrice,
      String? mainPrice,
      int? rating,
      int? sales,
      String? subCategoryId,
      Links? links}) {
    _id = id;
    _name = name;
    _thumbnailImage = thumbnailImage;
    _hasDiscount = hasDiscount;
    _discount = discount;
    _strokedPrice = strokedPrice;
    _mainPrice = mainPrice;
    _rating = rating;
    _sales = sales;
    _subCategoryId = subCategoryId;
    _subcategoryName = subcategoryName;
    _links = links;
  }

  String? get subcategoryName => _subcategoryName;

  set subcategoryName(String? value) {
    _subcategoryName = value;
  }

  int? get id => _id;

  set id(int? id) => _id = id!;

  String? get name => _name;

  set name(String? name) => _name = name!;

  String? get thumbnailImage => _thumbnailImage;

  set thumbnailImage(String? thumbnailImage) =>
      _thumbnailImage = thumbnailImage!;

  bool? get hasDiscount => _hasDiscount;

  set hasDiscount(bool? hasDiscount) => _hasDiscount = hasDiscount!;

  String? get discount => _discount;

  set discount(String? discount) => _discount = discount!;

  String? get strokedPrice => _strokedPrice;

  set strokedPrice(String? strokedPrice) => _strokedPrice = strokedPrice!;

  String? get mainPrice => _mainPrice;

  set mainPrice(String? mainPrice) => _mainPrice = mainPrice!;

  int? get rating => _rating;

  set rating(int? rating) => _rating = rating!;

  int? get sales => _sales;

  set sales(int? sales) => _sales = sales!;

  Links? get links => _links;

  set links(Links? links) => _links = links;

  String? get subCategoryId => _subCategoryId;

  set subCategoryId(String? value) {
    _subCategoryId = value;
  }

  SearchData.fromJson(Map<String, dynamic> json) {
    _id = json['id'];
    _name = json['name'];
    _thumbnailImage = json['thumbnail_image'];
    _hasDiscount = json['has_discount'];
    _discount = json['discount'];
    _strokedPrice = json['stroked_price'];
    _mainPrice = json['main_price'];
    _rating = json['rating'];
    _sales = json['sales'];
    _subCategoryId = json['sub_category_id'] != null
        ? json['sub_category_id'].toString()
        : "";
    _subcategoryName = json['sub_category_name'] != null
        ? json['sub_category_name'].toString()
        : "";
    _links = json['links'] != null ? Links.fromJson(json['links']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = _id;
    data['name'] = _name;
    data['thumbnail_image'] = _thumbnailImage;
    data['has_discount'] = _hasDiscount;
    data['discount'] = _discount;
    data['stroked_price'] = _strokedPrice;
    data['main_price'] = _mainPrice;
    data['rating'] = _rating;
    data['sales'] = _sales;
    data['sub_category_id'] = _subCategoryId;
    data['sub_category_name'] = _subcategoryName;
    if (_links != null) {
      data['links'] = _links!.toJson();
    }
    return data;
  }
}

class ProductLinks {
  String? _details;

  ProductLinks({String? details}) {
    _details = details;
  }

  String? get details => _details;

  set details(String? details) => _details = details;

  ProductLinks.fromJson(Map<String, dynamic> json) {
    _details = json['details'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['details'] = _details;
    return data;
  }
}

class PageLinks {
  late String _first;
  late String _last;
  late String? _prev;
  late String? _next;
  late int _currentPage;
  late int _from;
  late int _lastPage;

  PageLinks({
    required String first,
    required String last,
    String? prev,
    String? next,
    required int currentPage,
    required int from,
    required int lastPage,
  }) {
    _first = first;
    _last = last;
    _prev = prev;
    _next = next;
    _currentPage = currentPage;
    _from = from;
    _lastPage = lastPage;
  }

  String get first => _first;

  set first(String first) => _first = first;

  String get last => _last;

  set last(String last) => _last = last;

  String? get prev => _prev;

  set prev(String? prev) => _prev = prev;

  String? get next => _next;

  set next(String? next) => _next = next;

  int get currentPage => _currentPage;

  set currentPage(int currentPage) => _currentPage = currentPage;

  int get from => _from;

  set from(int from) => _from = from;

  int get lastPage => _lastPage;

  set lastPage(int lastPage) => _lastPage = lastPage;

  PageLinks.fromJson(Map<String, dynamic> json) {
    _first = json['first'];
    _last = json['last'];
    _prev = json['prev'];
    _next = json['next'];
    _currentPage = json['current_page'];
    _from = json['from'];
    _lastPage = json['last_page'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['first'] = _first;
    data['last'] = _last;
    data['prev'] = _prev;
    data['next'] = _next;
    data['current_page'] = _currentPage;
    data['from'] = _from;
    data['last_page'] = _lastPage;
    return data;
  }
}

class Meta {
  int _currentPage;
  int _from;
  int _lastPage;
  List<Links> _links;
  String _path;
  int _perPage;
  int _to;
  int _total;

  Meta({
    required int currentPage,
    required int from,
    required int lastPage,
    required List<Links> links,
    required String path,
    required int perPage,
    required int to,
    required int total,
  })  : _currentPage = currentPage,
        _from = from,
        _lastPage = lastPage,
        _links = links,
        _path = path,
        _perPage = perPage,
        _to = to,
        _total = total;

  int get currentPage => _currentPage;

  set currentPage(int currentPage) => _currentPage = currentPage;

  int get from => _from;

  set from(int from) => _from = from;

  int get lastPage => _lastPage;

  set lastPage(int lastPage) => _lastPage = lastPage;

  List<Links> get links => _links;

  set links(List<Links> links) => _links = links;

  String get path => _path;

  set path(String path) => _path = path;

  int get perPage => _perPage;

  set perPage(int perPage) => _perPage = perPage;

  int get to => _to;

  set to(int to) => _to = to;

  int get total => _total;

  set total(int total) => _total = total;

  Meta.fromJson(Map<String, dynamic> json)
      : _currentPage = json['current_page'],
        _from = json['from'],
        _lastPage = json['last_page'],
        _links = (json['links'] as List<dynamic>)
            .map((e) => Links.fromJson(e as Map<String, dynamic>))
            .toList(),
        _path = json['path'],
        _perPage = json['per_page'],
        _to = json['to'],
        _total = json['total'];

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['current_page'] = _currentPage;
    data['from'] = _from;
    data['last_page'] = _lastPage;
    data['links'] = _links.map((v) => v.toJson()).toList();
    data['path'] = _path;
    data['per_page'] = _perPage;
    data['to'] = _to;
    data['total'] = _total;
    return data;
  }
}

class Links {
  late String _url;
  late String _label;
  late bool _active;

  Links({String? url, String? label, bool? active}) {
    _url = url ?? '';
    _label = label ?? '';
    _active = active ?? false;
  }

  String get url => _url;

  set url(String url) => _url = url;

  String get label => _label;

  set label(String label) => _label = label;

  bool get active => _active;

  set active(bool active) => _active = active;

  Links.fromJson(Map<String, dynamic> json)
      : _url = json['url'] ?? '',
        _label = json['label'] ?? '',
        _active = json['active'] ?? false;

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['url'] = _url;
    data['label'] = _label;
    data['active'] = _active;
    return data;
  }
}

// class SearchProdPin {
//   List<SearchData> _searchData;
//   Links _links;
//   Meta _meta;
//   bool _success;
//   int _status;
//
//   SearchProdPin(
//       {List<SearchData> searchData,
//       Links links,
//       Meta meta,
//       bool success,
//       int status}) {
//     if (searchData != null) {
//       this._searchData = searchData;
//     }
//     if (links != null) {
//       this._links = links;
//     }
//     if (meta != null) {
//       this._meta = meta;
//     }
//     if (success != null) {
//       this._success = success;
//     }
//     if (status != null) {
//       this._status = status;
//     }
//   }
//
//   List<SearchData> get searchData => _searchData;
//
//   set searchData(List<SearchData> searchData) => _searchData = searchData;
//
//   Links get links => _links;
//
//   set links(Links links) => _links = links;
//
//   Meta get meta => _meta;
//
//   set meta(Meta meta) => _meta = meta;
//
//   bool get success => _success;
//
//   set success(bool success) => _success = success;
//
//   int get status => _status;
//
//   set status(int status) => _status = status;
//
//   SearchProdPin.fromJson(Map<String, dynamic> json) {
//     if (json['data'] != null) {
//       _searchData = <SearchData>[];
//       json['data'].forEach((v) {
//         _searchData.add(new SearchData.fromJson(v));
//       });
//     }
//     _links = json['links'] != null ? new Links.fromJson(json['links']) : null;
//     _meta = json['meta'] != null ? new Meta.fromJson(json['meta']) : null;
//     _success = json['success'];
//     _status = json['status'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this._searchData != null) {
//       data['data'] = this._searchData.map((v) => v.toJson()).toList();
//     }
//     if (this._links != null) {
//       data['links'] = this._links.toJson();
//     }
//     if (this._meta != null) {
//       data['meta'] = this._meta.toJson();
//     }
//     data['success'] = this._success;
//     data['status'] = this._status;
//     return data;
//   }
// }

// class SearchData {
//   int? _id;
//   String? _name;
//   String? _thumbnailImage;
//   bool? _hasDiscount;
//   String? _discount;
//   String? _strokedPrice;
//   String? _mainPrice;
//   int? _rating;
//   int? _sales;
//   String? _subCategoryId;
//   String? _subcategoryName;
//   Links? _links;
//
//   SearchData(
//       {int? id,
//       String? name,
//       String? thumbnailImage,
//       bool? hasDiscount,
//       String? discount,
//       String? strokedPrice,
//       String? mainPrice,
//       int? rating,
//       int? sales,
//       String? subCategoryId,
//       Links? links}) {
//     if (id != null) {
//       this._id = id;
//     }
//     if (name != null) {
//       this._name = name;
//     }
//     if (thumbnailImage != null) {
//       this._thumbnailImage = thumbnailImage;
//     }
//     if (hasDiscount != null) {
//       this._hasDiscount = hasDiscount;
//     }
//     if (discount != null) {
//       this._discount = discount;
//     }
//     if (strokedPrice != null) {
//       this._strokedPrice = strokedPrice;
//     }
//     if (mainPrice != null) {
//       this._mainPrice = mainPrice;
//     }
//     if (rating != null) {
//       this._rating = rating;
//     }
//     if (sales != null) {
//       this._sales = sales;
//     }
//     if (links != null) {
//       this._links = links;
//     }
//     if (subCategoryId != null) {
//       this._subCategoryId = subCategoryId;
//     }
//   }
//
//   String get subcategoryName => _subcategoryName;
//
//   set subcategoryName(String value) {
//     _subcategoryName = value;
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
//   String get thumbnailImage => _thumbnailImage;
//
//   set thumbnailImage(String thumbnailImage) => _thumbnailImage = thumbnailImage;
//
//   bool get hasDiscount => _hasDiscount;
//
//   set hasDiscount(bool hasDiscount) => _hasDiscount = hasDiscount;
//
//   String get discount => _discount;
//
//   set discount(String discount) => _discount = discount;
//
//   String get strokedPrice => _strokedPrice;
//
//   set strokedPrice(String strokedPrice) => _strokedPrice = strokedPrice;
//
//   String get mainPrice => _mainPrice;
//
//   set mainPrice(String mainPrice) => _mainPrice = mainPrice;
//
//   int get rating => _rating;
//
//   set rating(int rating) => _rating = rating;
//
//   int get sales => _sales;
//
//   set sales(int sales) => _sales = sales;
//
//   Links get links => _links;
//
//   set links(Links links) => _links = links;
//
//   String get subCategoryId => _subCategoryId;
//
//   set subCategoryId(String value) {
//     _subCategoryId = value;
//   }
//
//   SearchData.fromJson(Map<String, dynamic> json) {
//     _id = json['id'];
//     _name = json['name'];
//     _thumbnailImage = json['thumbnail_image'];
//     _hasDiscount = json['has_discount'];
//     _discount = json['discount'];
//     _strokedPrice = json['stroked_price'];
//     _mainPrice = json['main_price'];
//     _rating = json['rating'];
//     _sales = json['sales'];
//     _subCategoryId = json['sub_category_id'] != null
//         ? json['sub_category_id'].toString()
//         : "";
//     _subcategoryName = json['sub_category_name'] != null
//         ? json['sub_category_name'].toString()
//         : "";
//     _links = json['links'] != null ? new Links.fromJson(json['links']) : null;
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this._id;
//     data['name'] = this._name;
//     data['thumbnail_image'] = this._thumbnailImage;
//     data['has_discount'] = this._hasDiscount;
//     data['discount'] = this._discount;
//     data['stroked_price'] = this._strokedPrice;
//     data['main_price'] = this._mainPrice;
//     data['rating'] = this._rating;
//     data['sales'] = this._sales;
//     data['sub_category_id'] = this._subCategoryId;
//     data['sub_category_name'] = this._subcategoryName;
//     if (this._links != null) {
//       data['links'] = this._links.toJson();
//     }
//     return data;
//   }
// }

// class ProductLinks {
//   String? _details;
//
//   ProductLinks({String details}) {
//     if (details != null) {
//       this._details = details;
//     }
//   }
//
//   String get details => _details;
//
//   set details(String details) => _details = details;
//
//   ProductLinks.fromJson(Map<String, dynamic> json) {
//     _details = json['details'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['details'] = this._details;
//     return data;
//   }
// }

// class PageLinks {
//   String _first;
//   String _last;
//   Null _prev;
//   Null _next;
//
//   PageLinks({String first, String last, Null prev, Null next}) {
//     if (first != null) {
//       this._first = first;
//     }
//     if (last != null) {
//       this._last = last;
//     }
//     if (prev != null) {
//       this._prev = prev;
//     }
//     if (next != null) {
//       this._next = next;
//     }
//   }
//
//   String get first => _first;
//
//   set first(String first) => _first = first;
//
//   String get last => _last;
//
//   set last(String last) => _last = last;
//
//   Null get prev => _prev;
//
//   set prev(Null prev) => _prev = prev;
//
//   Null get next => _next;
//
//   set next(Null next) => _next = next;
//
//   PageLinks.fromJson(Map<String, dynamic> json) {
//     _first = json['first'];
//     _last = json['last'];
//     _prev = json['prev'];
//     _next = json['next'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['first'] = this._first;
//     data['last'] = this._last;
//     data['prev'] = this._prev;
//     data['next'] = this._next;
//     return data;
//   }
// }

// class Meta {
//   int _currentPage;
//   int _from;
//   int _lastPage;
//   List<Links> _links;
//   String _path;
//   int _perPage;
//   int _to;
//   int _total;
//
//   Meta(
//       {int currentPage,
//       int from,
//       int lastPage,
//       List<Links> links,
//       String path,
//       int perPage,
//       int to,
//       int total}) {
//     if (currentPage != null) {
//       this._currentPage = currentPage;
//     }
//     if (from != null) {
//       this._from = from;
//     }
//     if (lastPage != null) {
//       this._lastPage = lastPage;
//     }
//     if (links != null) {
//       this._links = links;
//     }
//     if (path != null) {
//       this._path = path;
//     }
//     if (perPage != null) {
//       this._perPage = perPage;
//     }
//     if (to != null) {
//       this._to = to;
//     }
//     if (total != null) {
//       this._total = total;
//     }
//   }
//
//   int get currentPage => _currentPage;
//
//   set currentPage(int currentPage) => _currentPage = currentPage;
//
//   int get from => _from;
//
//   set from(int from) => _from = from;
//
//   int get lastPage => _lastPage;
//
//   set lastPage(int lastPage) => _lastPage = lastPage;
//
//   List<Links> get links => _links;
//
//   set links(List<Links> links) => _links = links;
//
//   String get path => _path;
//
//   set path(String path) => _path = path;
//
//   int get perPage => _perPage;
//
//   set perPage(int perPage) => _perPage = perPage;
//
//   int get to => _to;
//
//   set to(int to) => _to = to;
//
//   int get total => _total;
//
//   set total(int total) => _total = total;
//
//   Meta.fromJson(Map<String, dynamic> json) {
//     _currentPage = json['current_page'];
//     _from = json['from'];
//     _lastPage = json['last_page'];
//     if (json['links'] != null) {
//       _links = <Links>[];
//       json['links'].forEach((v) {
//         _links.add(new Links.fromJson(v));
//       });
//     }
//     _path = json['path'];
//     _perPage = json['per_page'];
//     _to = json['to'];
//     _total = json['total'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['current_page'] = this._currentPage;
//     data['from'] = this._from;
//     data['last_page'] = this._lastPage;
//     if (this._links != null) {
//       data['links'] = this._links.map((v) => v.toJson()).toList();
//     }
//     data['path'] = this._path;
//     data['per_page'] = this._perPage;
//     data['to'] = this._to;
//     data['total'] = this._total;
//     return data;
//   }
// }

// class Links {
//   String _url;
//   String _label;
//   bool _active;
//
//   Links({String url, String label, bool active}) {
//     if (url != null) {
//       this._url = url;
//     }
//     if (label != null) {
//       this._label = label;
//     }
//     if (active != null) {
//       this._active = active;
//     }
//   }
//
//   String get url => _url;
//
//   set url(String url) => _url = url;
//
//   String get label => _label;
//
//   set label(String label) => _label = label;
//
//   bool get active => _active;
//
//   set active(bool active) => _active = active;
//
//   Links.fromJson(Map<String, dynamic> json) {
//     _url = json['url'];
//     _label = json['label'];
//     _active = json['active'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['url'] = this._url;
//     data['label'] = this._label;
//     data['active'] = this._active;
//     return data;
//   }
// }
