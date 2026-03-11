import 'dart:async';
import 'dart:convert';
import 'dart:developer' as dev;
import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/custom/box_decorations.dart';
import 'package:active_ecommerce_flutter/custom/common_functions.dart';
import 'package:active_ecommerce_flutter/data_model/best_seller_master.dart';
import 'package:active_ecommerce_flutter/data_model/google_address_m.dart'
    as google_address;
import 'package:active_ecommerce_flutter/data_model/product_mini_response.dart';
import 'package:active_ecommerce_flutter/data_model/search_location_master.dart';
import 'package:active_ecommerce_flutter/helpers/auth_helper.dart';
import 'package:active_ecommerce_flutter/helpers/events.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/helpers/shimmer_helper.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/presenter/cart_counter.dart';
import 'package:active_ecommerce_flutter/repositories/category_repository.dart';
import 'package:active_ecommerce_flutter/repositories/product_repository.dart';
import 'package:active_ecommerce_flutter/repositories/sliders_repository.dart';
import 'package:active_ecommerce_flutter/screens/category_products.dart';
import 'package:active_ecommerce_flutter/screens/filter.dart';
import 'package:active_ecommerce_flutter/screens/referrals_contact_no_view.dart';
import 'package:active_ecommerce_flutter/screens/seller_card.dart';
import 'package:active_ecommerce_flutter/ui_elements/mini_product_card.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../l10n/app_localizations.dart';import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/referral_service.dart';
import '../custom/input_decorations.dart';
import '../data_model/get_search_details.dart';
import '../fresh_page.dart';
import 'main.dart';
import '../helpers/common_utils.dart';
import '../repositories/inquiry_repository.dart';
import '../repositories/notification_repository.dart';
import '../repositories/shop_repository.dart';
import '../utils/dynamic_link_view.dart';
import 'location_screen.dart';
import 'notification_screen.dart';
import 'package:http/http.dart' as http;

class Home extends StatefulWidget {
  Home(
      {Key? key,
      this.title,
      this.show_back_button = false,
      go_back = true,
      this.counter})
      : super(key: key);

  final CartCounter? counter;
  final String? title;
  bool show_back_button;
  bool? go_back;

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> with TickerProviderStateMixin {
  final List<Map<String, String>> offerAndRewards = [
    {"id": "00000", "name": "Refer & Earn", "img": "assets/Refer.png"},
    {"id": "11111", "name": "Rewards", "img": "assets/rewards.png"},
    {"id": "22222", "name": "Offers", "img": "assets/Offers.png"},
  ];

  final List<Map<String, String>> items = [
    {'id': '1481', 'name': 'Electrician', 'image': 'assets/Electrician.png'},
    {'id': '4000', 'name': 'Plumber', 'image': 'assets/Plumber.png'},
    {'id': '695', 'name': 'Carpenter', 'image': 'assets/Carpenter.png'},
    {'id': '3708', 'name': 'Painter', 'image': 'assets/Painters.png'},
    {'id': '3876', 'name': 'Photographer', 'image': 'assets/Photographer.png'},
    {'id': '5597', 'name': 'Driver', 'image': 'assets/Driver.png'},
    {'id': '5598', 'name': 'AC Technician', 'image': 'assets/AC_Service.png'},
    {'id': '5599', 'name': 'Freelancer', 'image': 'assets/Freelancer.png'},
    {
      'id': '5601',
      'name': 'Construction Labor',
      'image': 'assets/Construction_Labour.png'
    },
    {'id': '1293', 'name': 'Doctor', 'image': 'assets/Doctors.png'},
    {'id': '5600', 'name': 'Delivery Boy', 'image': 'assets/Delivery_Boys.png'},
    {
      'id': '4293',
      'name': 'Real Estate Agent',
      'image': 'assets/Real_Estate_Agent.png'
    },
    // Add more items as needed
  ];

  final List<Map<String, String>> topCategories = [
    {"id": "1603", "name": "Event management", "image": 'assets/Events.png'},
    {"id": "1952", "name": "Furniture", "image": 'assets/furniture.png'},
    {"id": "5595", "name": "Fashions", "image": 'assets/fashions.png'},
    {
      "id": "5596",
      "name": "Packers & Movers",
      "image": 'assets/packers_movers.png'
    },
    // Add more categories as needed
  ];

  final List<Map<String, String>> categories = [
    {"id": "1603", "name": "Event management", "image": 'assets/Events.png'},
    {"id": "1952", "name": "Furniture", "image": 'assets/furniture.png'},
    {"id": "5595", "name": "Fashions", "image": 'assets/fashions.png'},
    {
      "id": "5596",
      "name": "Packers & Movers",
      "image": 'assets/packers_movers.png'
    },
    {"id": "414", "name": "Beauty Parlor", "image": 'assets/Beauty.png'},
    {"id": "956", "name": "Computers", "image": 'assets/Computers.png'},
    {"id": "2369", "name": "Hospitals", "image": 'assets/Hospitals.png'},
    {"id": "2777", "name": "Labs", "image": 'assets/Labs.png'},
    {"id": "5146", "name": "Travels", "image": 'assets/Travels.png'},
    {"id": "4510", "name": "Schools", "image": 'assets/Schools.png'},
    {"id": "1067", "name": "Courier Service", "image": 'assets/Courier.png'},
    {"id": "2384", "name": "PG/Hostels", "image": 'assets/Hostels.png'},
    // Add more categories as needed
  ];

  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  int _current_slider = 0;
  ScrollController? _allProductScrollController;
  ScrollController? _featuredCategoryScrollController;
  ScrollController _mainScrollController = ScrollController();
  String kGoogleApiKey = AppConfig.googleApiKey;

  late AnimationController pirated_logo_controller;
  Animation? pirated_logo_animation;

  var _carouselImageList = [];
  var _bannerOneImageList = [];
  var _bannerTwoImageList = [];
  var _featuredCategoryList = [];
  List<BestSellerDetails> _shopList = [];

  String? _currentAddress = "";
  late Position _currentPosition;

  bool _isCategoryInitial = true;

  bool _isCarouselInitial = true;
  bool _isBannerOneInitial = true;
  bool _isBannerTwoInitial = true;
  bool _isFetchingCarousel = false;
  bool _hasInitialized = false;

  List<Product> _featuredProductList = [];
  bool _isFeaturedProductInitial = true;
  int _totalFeaturedProductData = 0;
  int _featuredProductPage = 1;
  bool _showFeaturedLoadingContainer = false;

  List<Product> _allProductList = [];
  bool _isAllProductInitial = true;
  int _totalAllProductData = 0;
  int _allProductPage = 1;
  bool _showAllLoadingContainer = false;
  int _cartCount = 0;
  List<LocationDetails> pinCodeList = [];
  late TextEditingController locationSearchController = TextEditingController();
  String cityName = '';
  int notificationCount = 0;
  String selectedProductName = "";
  int bestSellerOffset = 0;
  bool isBestmartApi = false;

  double userCurrentLat = 0.0;
  double userCurrentLong = 0.0;

  bool _isLoading = false;
  String _resultMessage = '';

  bool _isFirstVisit = true; // Track if this is the first visit
  Timer? _bottomSheetTimer;

  // @override
  // void initState() {
  //   super.initState();
  //   getUserDetails();
  //   getNotificatioList();
  //   checkLocationServices();
  //   _getPinCode();
  //   SystemChrome.setSystemUIOverlayStyle(
  //     SystemUiOverlayStyle(
  //         statusBarColor: Colors.white,
  //         systemNavigationBarDividerColor: Colors.white,
  //         statusBarIconBrightness: Brightness.dark),
  //   );
  //
  //   print("access_token................${access_token.$}");
  //   if (userCurrentLat == 0.0 && userCurrentLong == 0.0) {
  //     _getCurrentPosition();
  //   }
  //   if (lat.$.isEmpty) {
  //     _getCurrentPosition();
  //   } else {
  //     locationSearchController.text = fullAddress.$;
  //     setState(() {
  //       fetchAll("Init State");
  //     });
  //   }
  //
  //   setState(() {
  //     fetchAll("Init State");
  //   });
  //
  //
  //   if (AppConfig.purchase_code == "") {
  //     setState(() {
  //       initPiratedAnimation();
  //     });
  //   }
  //   _mainScrollController.addListener(() {
  //     if (_mainScrollController.position.pixels ==
  //         _mainScrollController.position.maxScrollExtent) {
  //       setState(() {
  //         checkLocationServices();
  //         _allProductPage++;
  //       });
  //       _showAllLoadingContainer = true;
  //
  //       if (!isBestmartApi) {
  //         fetchShopData();
  //         bestSellerOffset = bestSellerOffset + 10;
  //       }
  //       setState(() {
  //         fetchAllProducts();
  //       });
  //     }
  //   });
  // }

  @override
  void initState() {
    super.initState();
    getUserDetails();
    getNotificatioList();
    checkLocationServices();
    //Bottom sheet show Pincode//
    print(userPinCode);
    print(userPinCode);
    print(userPinCode);
    print(userPinCode);
    print(userPinCode);
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
          statusBarColor: Colors.white,
          systemNavigationBarDividerColor: Colors.white,
          statusBarIconBrightness: Brightness.dark),
    );
    print("access_token................${access_token.$}");
    if (userCurrentLat == 0.0 && userCurrentLong == 0.0) {
      _getCurrentPosition();
    }
    if (lat.$.isEmpty) {
      _getCurrentPosition();
    } else {
      locationSearchController.text = fullAddress.$;
      fetchAll("Init State");
    }
    if (AppConfig.purchase_code == "") {
      setState(() {
        initPiratedAnimation();
      });
    }
    _mainScrollController.addListener(() {
      if (_mainScrollController.position.pixels ==
          _mainScrollController.position.maxScrollExtent) {
        setState(() {
          checkLocationServices();
          _allProductPage++;
        });
        _showAllLoadingContainer = true;

        if (!isBestmartApi) {
          fetchShopData();
          bestSellerOffset = bestSellerOffset + 10;
        }
        setState(() {
          fetchAllProducts();
        });
      }
    });
  }

  Future<void> _sendMail() async {
    // Validate inputs
    if (user_phone.$.isEmpty) {
      setState(() {
        _resultMessage = 'Please fill all fields';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _resultMessage = 'Sending mail...';
    });

    try {
      // API URL
      final url =
          Uri.parse('https://bestmart.in/api/v2/sendMailBussinessOwner');

      // Print URL
      print('API URL: $url');

      // Request body
      final Map<String, dynamic> requestBody = {
        'phone': user_phone.$,
        'user_id': user_id.$,
      };

      // Print request body before encoding
      print('Request Body (Map): $requestBody');

      // Encode to JSON
      final String encodedBody = json.encode(requestBody);
      print('Request Body (JSON): $encodedBody');

      // Headers
      final Map<String, String> headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

      // Print headers
      print('Headers: $headers');

      // Make POST request
      print('Making POST request...');
      final response = await http
          .post(
            url,
            headers: headers,
            body: encodedBody,
          )
          .timeout(Duration(seconds: 30));

      // Print response details
      print('Response Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
      print('Response Headers: ${response.headers}');

      // Handle response
      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);

        setState(() {
          _isLoading = false;
          _resultMessage = responseData['message'] ?? 'Mail sent successfully!';
        });
        Navigator.of(context, rootNavigator: true).pop();
        showSuccessDialog(context);
      } else {
        print('Request failed with status: ${response.statusCode}');
        throw Exception(
            'Failed to send mail. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error occurred: $e');
      setState(() {
        _isLoading = false;
        _resultMessage = 'Error: $e';
      });

      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    } finally {
      print('Request completed');
    }
  }

  void getNotificatioList() async {
    await NotificationsRepository().getUserNotificationList(onFailed: () {
      // showRedToast("Oops something went wrong", context);
    }).then((value) {
      if (value != null && value.success != null && value.success!) {
        notificationCount = value.unReadCount!;
        print("Unread Count => ${notificationCount}");
      } else {
        //  showRedToast("Failed to get notification", context);
      }
      //setState(() {});
    });
  }

  void showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Success icon
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                SizedBox(height: 20),

                // Success message
                Text(
                  "Thank you!",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 10),

                Text(
                  "Our agent will contact you shortly.",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 30),

                // OK button
                Container(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context, rootNavigator: true).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      "OK",
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  fetchShopData() async {
    print("plz come to fetchShopData.............");
    isBestmartApi = true;
    if (bestSellerOffset == 0) {
      _shopList.clear();
    }
    var shopResponse = await ShopRepository().getBestSellerList(params: {
      "latitude": lat.$,
      "longitude": long.$,
      "offset": bestSellerOffset
    });
    print("shopResponse................");
    _shopList.addAll(shopResponse.data);
    isBestmartApi = false;
  }

  void getUserDetails() {
    access_token.load().whenComplete(() {
      AuthHelper().fetch_and_set();
    });
  }

  /// upper old code

  Future<bool> _handleLocationPermission() async {
    try {
      bool serviceEnabled;
      LocationPermission permission;

      serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        await Geolocator.openLocationSettings();
        print("Service is Disabled");
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text(
                'Location services are disabled. Please enable the services')));
        return false;
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Location permissions are denied')));
          fetchAll("LocationPermission.denied");
          return false;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        fetchAll("LocationPermission.deniedForever");
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text(
                'Location permissions are permanently denied, we cannot request permissions.')));
        return false;
      }

      return true;
    } catch (e) {
      // You may log the exception or handle it as needed
      print(e);
      // Return false to indicate that location permission could not be handled
      return false;
    }
  }

  Future<void> _getCurrentPosition() async {
    final hasPermission = await _handleLocationPermission();
    if (hasPermission != null && !hasPermission) return;
    await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high)
        .then((Position position) async {
      setState(() => _currentPosition = position);
      lat.$ = position.latitude.toString();
      lat.save();
      long.$ = position.longitude.toString();
      long.save();
      // _onRefresh();
      bestSellerOffset = 0;

      await _getAddressFromLatLng(_currentPosition);
      dev.log('-----$_currentAddress-----');
    }).catchError((e) {
      print(e.toString());
    });
  }

  Future<void> _getAddressFromLatLng(Position position) async {
    await placemarkFromCoordinates(
            _currentPosition.latitude, _currentPosition.longitude)
        .then((List<Placemark> placemarks) {
      Placemark place = placemarks[0];

      String fullAdd =
          '${place.thoroughfare} ${place.subLocality}, ${place.administrativeArea} - ${place.postalCode}';

      // , ${place.subAdministrativeArea}

      _currentAddress = locationSearchController.text = fullAdd;
      userCity = '${place.subAdministrativeArea}';
      userArea = place.subLocality ?? '';
      getUserCurrentAddress(
          lattitude: position.latitude, longitude: position.longitude);
      userCurrentLat = position.latitude;
      userCurrentLong = position.longitude;

      fullAddress.$ = fullAdd;
      fullAddress.save();
      setState(() {});
    }).catchError((e) {
      print(e.toString());
    });
  }

  getCartCount() {
    Provider.of<CartCounter>(context, listen: false).getCount();
  }

  fetchAll(String from) {
    // Prevent multiple initializations during app startup
    if (from == "Init State" && _hasInitialized) {
      return;
    }
    if (from == "Init State") {
      _hasInitialized = true;
    }
    
    getCartCount();
    fetchCarouselImages();
    fetchBannerOneImages();
    fetchBannerTwoImages();
    fetchFeaturedCategories();
    fetchFeaturedProducts("fetchAll");
    fetchAllProducts();
    fetchShopData();
  }

  fetchCarouselImages() async {
    // Prevent multiple simultaneous fetches
    if (_isFetchingCarousel) {
      return;
    }
    
    _isFetchingCarousel = true;
    try {
      Map<String, dynamic> map = Map();
      if (userPinCode != null && userPinCode.isNotEmpty) {
        map["pincode"] = userPinCode;
      }
      if (userState != null && userState.isNotEmpty) {
        map["state"] = userState;
      }
      if (userDistrict != null && userDistrict.isNotEmpty) {
        map["district"] = userDistrict;
      }

      var carouselResponse = await SlidersRepository().getSliders(map);

      if (carouselResponse != null && carouselResponse.sliders != null && carouselResponse.sliders.isNotEmpty) {
        List<String> newCarouselList = [];
        carouselResponse.sliders.forEach((slider) {
          if (slider.photo != null && slider.photo!.isNotEmpty) {
            newCarouselList.add(slider.photo!);
          }
        });
        // Only update if data has changed to prevent unnecessary rebuilds
        bool needsUpdate = _carouselImageList.length != newCarouselList.length;
        if (!needsUpdate) {
          for (int i = 0; i < newCarouselList.length; i++) {
            if (i >= _carouselImageList.length || _carouselImageList[i] != newCarouselList[i]) {
              needsUpdate = true;
              break;
            }
          }
        }
        
        if (needsUpdate) {
          _carouselImageList = newCarouselList;
          _isCarouselInitial = false;
          if (mounted) {
            setState(() {});
          }
        } else if (_isCarouselInitial) {
          // If initial state and data is same, just mark as not initial
          _isCarouselInitial = false;
          if (mounted) {
            setState(() {});
          }
        }
      } else {
        // Handle empty or null response
        if (_carouselImageList.isNotEmpty || _isCarouselInitial) {
          _carouselImageList = [];
          _isCarouselInitial = false;
          if (mounted) {
            setState(() {});
          }
        }
      }
    } catch (e) {
      // Handle error
      print('Error fetching carousel images: $e');
      if (_carouselImageList.isNotEmpty || _isCarouselInitial) {
        _carouselImageList = [];
        _isCarouselInitial = false;
        if (mounted) {
          setState(() {});
        }
      }
    } finally {
      _isFetchingCarousel = false;
    }
  }

  fetchBannerOneImages() async {
    var bannerOneResponse = await SlidersRepository().getBannerOneImages();
    _bannerOneImageList.clear();
    bannerOneResponse.sliders.forEach((slider) {
      if (slider.photo != null && slider.photo!.isNotEmpty) {
        _bannerOneImageList.add(slider.photo!);
      }
    });
    _isBannerOneInitial = false;
    if (mounted) {
      setState(() {});
    }
  }

  fetchBannerTwoImages() async {
    var bannerTwoResponse = await SlidersRepository().getBannerTwoImages();
    _bannerTwoImageList.clear();
    bannerTwoResponse.sliders.forEach((slider) {
      if (slider.photo != null && slider.photo!.isNotEmpty) {
        _bannerTwoImageList.add(slider.photo!);
      }
    });
    _isBannerTwoInitial = false;
    if (mounted) {
      setState(() {});
    }
  }

  fetchFeaturedCategories() async {
    var categoryResponse = await CategoryRepository().getFeaturedCategories();
    if (categoryResponse.categories.isEmpty) {
      _featuredCategoryList.clear();
    }
    _featuredCategoryList.addAll(categoryResponse.categories);
    _isCategoryInitial = false;
    setState(() {});
  }

  void fetchFeaturedProducts(String from) async {
    try {
      var productResponse = await ProductRepository().getFeaturedProducts(
        page: _featuredProductPage,
        pincode: userPinCode,
      );

      if (_featuredProductPage == 1) {
        _featuredProductList.clear();
      }

      if (productResponse.products != null &&
          productResponse.products.isNotEmpty) {
        _featuredProductList.addAll(productResponse.products);
        _isFeaturedProductInitial = false;
        _totalFeaturedProductData = productResponse.meta?.total ?? 0;
        _showFeaturedLoadingContainer = false;
        setState(() {});
      }
    } catch (e) {
      // Handle exceptions gracefully
      print('Error fetching featured products: $e');
      // Optionally, show an error message to the user
    }
  }

  fetchAllProducts() async {
    ProductMiniResponse productResponse = await ProductRepository()
        .getFilteredProducts(page: _allProductPage, pincode: userPinCode);
    if (_allProductPage == 1) {
      _allProductList.clear();
    }
    if (productResponse.products != null &&
        productResponse.products.isNotEmpty) {
      _allProductList.addAll(productResponse.products);
      _isAllProductInitial = false;
      _totalAllProductData = productResponse.meta?.total ?? 0;
      _showAllLoadingContainer = false;
      setState(() {});
    } else {
      _showAllLoadingContainer = false;
      setState(() {});
    }
  }

  reset() {
    _carouselImageList.clear();
    _bannerOneImageList.clear();
    _bannerTwoImageList.clear();
    _featuredCategoryList.clear();
    _isCarouselInitial = true;
    _isBannerOneInitial = true;
    _isBannerTwoInitial = true;
    _isCategoryInitial = true;
    _cartCount = 0;
    setState(() {});
    resetFeaturedProductList();
    resetAllProductList();
  }

  Future<void> _onRefresh() async {
    reset();
    fetchAll("On Refresh");
  }

  resetFeaturedProductList() {
    _featuredProductList.clear();
    _isFeaturedProductInitial = true;
    _totalFeaturedProductData = 0;
    _featuredProductPage = 1;
    _showFeaturedLoadingContainer = false;
    setState(() {});
  }

  resetAllProductList() {
    _allProductList.clear();
    _isAllProductInitial = true;
    _totalAllProductData = 0;
    _allProductPage = 1;
    _showAllLoadingContainer = false;
    setState(() {});
  }

  initPiratedAnimation() {
    pirated_logo_controller = AnimationController(
        vsync: this, duration: Duration(milliseconds: 2000));
    pirated_logo_animation = Tween(begin: 40.0, end: 60.0).animate(
        CurvedAnimation(
            curve: Curves.bounceOut, parent: pirated_logo_controller));

    pirated_logo_controller.addStatusListener((AnimationStatus status) {
      if (status == AnimationStatus.completed) {
        pirated_logo_controller.repeat();
      }
    });

    pirated_logo_controller.forward();
  }

  getLatLongFromPinCode(fullAddress) async {
    await get(Uri.parse(
            "https://maps.googleapis.com/maps/api/geocode/json?address=$fullAddress&key=AIzaSyDXb_Mq0lK0KfNT-1l4NxdUEHDNmIcPmFE"))
        .then((value) {
      google_address.GoogleAddressM googleAddressM =
          google_address.GoogleAddressM.fromJson(jsonDecode(value.body));

      List<google_address.Results> resultList = googleAddressM.results;
      lat.$ = resultList.first.geometry.location.lat.toString();
      lat.save();
      long.$ = resultList.first.geometry.location.lng.toString();
      long.save();
      //_onRefresh();
      getUserCurrentAddress(
          lattitude: resultList.first.geometry.location.lat,
          longitude: resultList.first.geometry.location.lng);
      eventBus.fire(OnGetCurrentLocation(resultList.first.geometry.location.lat,
          resultList.first.geometry.location.lng));
    });
  }

  void getUserCurrentAddress({lattitude, longitude}) async {
    try {
      final response = await get(Uri.parse(
          "https://maps.googleapis.com/maps/api/geocode/json?latlng=${lattitude},${longitude}&key=AIzaSyAClfb4M5UcjGjrTMOiuamCcVPPlx_bZWE"));

      print("Response Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        google_address.GoogleAddressM googleAddressM =
            google_address.GoogleAddressM.fromJson(jsonDecode(response.body));
        List<google_address.Results> resultList = googleAddressM.results;

        if (resultList.isNotEmpty) {
          google_address.Results firstAddressResult = resultList.first;

          for (var element in firstAddressResult.addressComponents) {
            if (element.types.first == "locality") {
              userCity = element.longName;
            }
            if (element.types.first == "administrative_area_level_3") {
              userDistrict = element.longName;
            }
            if (element.types.first == "administrative_area_level_1") {
              userState = element.longName;
            }
            if (element.types.first == "postal_code") {
              userPinCode = element.longName;
            }
          }

          fetchAll("getUserCurrentAddress");
          eventBus.fire(LocationChangeEvent(userCity, userPinCode, ""));
          eventBus.fire(OnGetCurrentLocation(lattitude, longitude));

          setState(() {});

          print(
              "Hello ::  $userCity , $userDistrict , $userState , $userPinCode");
        } else {
          print("No results found for the given coordinates.");
        }
      } else {
        print("Failed to fetch address. Status code: ${response.statusCode}");
      }
    } catch (e) {
      print("Error occurred while fetching address: $e");
    }
  }

  // Future<List<LocationDetails>?> searchPinCodes(
  //     {required String search}) async {
  //   String pincode = "";
  //
  //   try {
  //     pincode = search.replaceAll(new RegExp(r'[^0-9]'), '');
  //     if (pincode != null && pincode.length > 2) {
  //       print("Here " + pincode);
  //       search = pincode;
  //     }
  //   } on Exception catch (e) {
  //     // TODO
  //   }
  //
  //   SearchLocationMaster? searchLocationMaster =
  //       await ProductRepository().searchPincodes(pincode: search);
  //   if (searchLocationMaster != null) {
  //     return searchLocationMaster.data;
  //   }
  //   setState(() {});
  // }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        CommonFunctions(context).appExitDialog();
        return widget.go_back ?? false;
      },
      child: Directionality(
        textDirection:
            app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
        child: SafeArea(
          child: Scaffold(
            key: _scaffoldKey,
            extendBody: true,
            body: Stack(
              children: [
                RefreshIndicator(
                  color: MyTheme.accent_color,
                  backgroundColor: Colors.white,
                  onRefresh: _onRefresh,
                  displacement: 0,
                  child: CustomScrollView(
                    controller: _mainScrollController,
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    physics: const BouncingScrollPhysics(
                        parent: AlwaysScrollableScrollPhysics()),
                    slivers: <Widget>[
                      SliverList(
                        delegate: SliverChildListDelegate([
                          Stack(
                            children: [
                              Container(
                                margin: EdgeInsets.only(top: 105.0),
                                child: buildHomeCarouselSlider(context),
                              ),
                              Container(
                                margin: EdgeInsets.only(
                                    top: MediaQuery.of(context).viewInsets.top +
                                        8.0,
                                    left: 18.0,
                                    right: 18.0),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          'assets/app_logo.png',
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.08,
                                          // width: MediaQuery.of(context)
                                          //         .size
                                          //         .height *
                                          //     0.12,
                                        ),

                                        Flexible(
                                          child: TextField(
                                            controller:
                                                this.locationSearchController,
                                            readOnly: true,
                                            decoration: InputDecorations
                                                .buildInputDecoration_2(
                                              hintText: "Ahmedabad-5301532",
                                              icon: Icons.location_on_sharp,
                                              iconColor: MyTheme.dark_grey,
                                              onTap: () async {
                                                // Fetch the current position
                                                await _getCurrentPosition();

                                                // Set the current address
                                                locationSearchController.text =
                                                    _currentAddress ?? '';

                                                // Navigate to the LocationScreen
                                                String selectedLocation =
                                                    await Navigator.push(
                                                  context,
                                                  CupertinoPageRoute(
                                                    builder: (context) =>
                                                        LocationScreen(),
                                                  ),
                                                );

                                                // Update the location search controller and fetch shop data if a location is selected
                                                if (selectedLocation != null) {
                                                  locationSearchController
                                                      .text = selectedLocation;
                                                  fetchShopData();
                                                }
                                              },
                                            ),
                                            onTap: () async {
                                              // Select the entire text when tapping on the field
                                              this
                                                  .locationSearchController
                                                  .selection = TextSelection(
                                                baseOffset: 0,
                                                extentOffset: this
                                                    .locationSearchController
                                                    .text
                                                    .length,
                                              );

                                              // Navigate to the LocationScreen
                                              String selectedLocation =
                                                  await Navigator.push(
                                                context,
                                                CupertinoPageRoute(
                                                  builder: (context) =>
                                                      LocationScreen(),
                                                ),
                                              );

                                              // Update the location search controller and fetch shop data if a location is selected
                                              if (selectedLocation != null) {
                                                locationSearchController.text =
                                                    selectedLocation;
                                                fetchShopData();
                                              }
                                            },
                                          ),
                                        ),
                                        // SizedBox(width: 5),
                                        InkWell(
                                          onTap: () async {
                                            await Navigator.push(context,
                                                CupertinoPageRoute(
                                                    builder: (context) {
                                              return NotificationScreen();
                                            })).then(
                                                (_) => getNotificatioList());
                                          },
                                          child: Container(
                                            height: 35.0,
                                            width: 30.0,
                                            child: Stack(children: [
                                              Align(
                                                alignment: Alignment.center,
                                                child: Icon(
                                                  Icons.notifications,
                                                  color: MyTheme.grey_153,
                                                  size: 25.0,
                                                ),
                                              ),
                                              if (notificationCount != null &&
                                                  notificationCount > 0)
                                                Align(
                                                  alignment: Alignment.topRight,
                                                  child: Container(
                                                    padding:
                                                        EdgeInsets.all(4.0),
                                                    decoration: BoxDecoration(
                                                        color: MyTheme
                                                            .accent_color,
                                                        shape: BoxShape.circle),
                                                    child: Text(
                                                      notificationCount
                                                          .toString(),
                                                      style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 8.0,
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  ),
                                                )
                                            ]),
                                          ),
                                        ),
                                      ],
                                    ),
                                    // GestureDetector(
                                    //   onTap: () async {
                                    //     checkLocationServices();
                                    //     Navigator.push(context,
                                    //         MaterialPageRoute(
                                    //             builder: (context) {
                                    //       return Filter(
                                    //         isFromSearch: true,
                                    //       );
                                    //     }));
                                    //   },
                                    //   child: buildHomeSearchBox(context),
                                    // ),
                                    GestureDetector(
                                      onTap: () async {
                                        bool isLocationEnabled =
                                            await Geolocator
                                                .isLocationServiceEnabled();
                                        if (isLocationEnabled) {
                                          // Location services are on, navigate to the Filter screen
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) {
                                                return Filter(
                                                  isFromSearch: true,
                                                );
                                              },
                                            ),
                                          );
                                        } else {
                                          // Location services are off, show the dialog
                                          _showLocationServiceDialog();
                                        }
                                      },
                                      child: buildHomeSearchBox(context),
                                    ),
                                  ],
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 295, left: 15, right: 15),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "Top categories",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              height: 1,
                                              fontSize: 14),
                                        ),
                                        InkWell(
                                          onTap: () {
                                            showModalBottomSheet<void>(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return Container(
                                                  // height: 400,
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.only(
                                                            topLeft: Radius
                                                                .circular(20),
                                                            topRight:
                                                                Radius.circular(
                                                                    20)),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            left: 15,
                                                            right: 15),
                                                    child:
                                                        SingleChildScrollView(
                                                      child: Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceEvenly,
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: <Widget>[
                                                          SizedBox(
                                                            height: 20,
                                                          ),
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Text(
                                                                "Top categories",
                                                                style: TextStyle(
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    fontSize:
                                                                        14),
                                                              ),
                                                              InkWell(
                                                                onTap: () {
                                                                  Navigator.pop(
                                                                      context);
                                                                },
                                                                child: Icon(
                                                                  Icons
                                                                      .close_rounded,
                                                                  color: MyTheme
                                                                      .accent_color,
                                                                ),
                                                              )
                                                            ],
                                                          ),
                                                          SizedBox(
                                                            height: 20,
                                                          ),
                                                          SizedBox(
                                                            height: 400,
                                                            child:
                                                                LayoutBuilder(
                                                              builder: (context,
                                                                  constraints) {
                                                                int crossAxisCount =
                                                                    4; // Number of columns
                                                                double
                                                                    mainAxisSpacing =
                                                                    10;
                                                                double
                                                                    crossAxisSpacing =
                                                                    25;
                                                                double itemWidth = (constraints
                                                                            .maxWidth -
                                                                        (crossAxisCount -
                                                                                1) *
                                                                            crossAxisSpacing) /
                                                                    crossAxisCount;
                                                                double
                                                                    itemHeight =
                                                                    itemWidth +
                                                                        40; // Adjust height as needed

                                                                return GridView
                                                                    .builder(
                                                                  physics:
                                                                      NeverScrollableScrollPhysics(),
                                                                  // Allow scrolling
                                                                  gridDelegate:
                                                                      SliverGridDelegateWithFixedCrossAxisCount(
                                                                    crossAxisCount:
                                                                        crossAxisCount,
                                                                    childAspectRatio:
                                                                        itemWidth /
                                                                            itemHeight,
                                                                    mainAxisSpacing:
                                                                        mainAxisSpacing,
                                                                    crossAxisSpacing:
                                                                        crossAxisSpacing,
                                                                  ),
                                                                  itemCount:
                                                                      categories
                                                                          .length,
                                                                  itemBuilder:
                                                                      (context,
                                                                          index) {
                                                                    final item =
                                                                        categories[
                                                                            index];
                                                                    return gridItemTopCategoriesView(
                                                                      id: item[
                                                                          'id']!,
                                                                      name: item[
                                                                          'name']!,
                                                                      image: item[
                                                                          'image']!,
                                                                      itemWidth:
                                                                          itemWidth,
                                                                    );
                                                                  },
                                                                );
                                                              },
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height: 60,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                          child: Text(
                                            "View All > ",
                                            style: TextStyle(
                                                fontWeight: FontWeight.w500,
                                                color: Colors.blue,
                                                fontSize: 12),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 8),
                                    SizedBox(
                                      height: 130,
                                      child: LayoutBuilder(
                                        builder: (context, constraints) {
                                          int crossAxisCount =
                                              4; // Number of columns
                                          double mainAxisSpacing = 25;
                                          double crossAxisSpacing = 25;
                                          double itemWidth =
                                              (constraints.maxWidth -
                                                      (crossAxisCount - 1) *
                                                          crossAxisSpacing) /
                                                  crossAxisCount;
                                          double itemHeight = itemWidth +
                                              40; // Adjust height as needed

                                          return GridView.builder(
                                            physics:
                                                NeverScrollableScrollPhysics(),
                                            // Allow scrolling
                                            gridDelegate:
                                                SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount: crossAxisCount,
                                              childAspectRatio:
                                                  itemWidth / itemHeight,
                                              mainAxisSpacing: mainAxisSpacing,
                                              crossAxisSpacing:
                                                  crossAxisSpacing,
                                            ),
                                            itemCount: topCategories.length,
                                            itemBuilder: (context, index) {
                                              final item = topCategories[index];
                                              return gridItemTopCategoriesView(
                                                id: item['id']!,
                                                name: item['name']!,
                                                image: item['image']!,
                                                itemWidth: itemWidth,
                                              );
                                            },
                                          );
                                        },
                                      ),
                                    ),
                                    Container(
                                      clipBehavior: Clip.antiAlias,
                                      decoration: BoxDecoration(
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black26,
                                            blurRadius: 20,
                                            spreadRadius: 0.0,
                                            offset: Offset(0.0, 5.0),
                                          ),
                                        ],
                                        color: Colors.grey[100],
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                                horizontal: 12) +
                                            EdgeInsets.only(top: 12),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Service People",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                            SizedBox(height: 12),
                                            SizedBox(
                                              height: MediaQuery.of(context)
                                                      .size
                                                      .height /
                                                  2.5,
                                              child: LayoutBuilder(
                                                builder:
                                                    (context, constraints) {
                                                  int crossAxisCount = 4;
                                                  double mainAxisSpacing = 0;
                                                  double crossAxisSpacing = 8;
                                                  double itemWidth = (constraints
                                                              .maxWidth -
                                                          (crossAxisCount - 1) *
                                                              crossAxisSpacing) /
                                                      crossAxisCount;
                                                  double itemHeight =
                                                      itemWidth + 30;
                                                  return GridView.builder(
                                                    physics:
                                                        NeverScrollableScrollPhysics(),
                                                    // Allow scrolling
                                                    gridDelegate:
                                                        SliverGridDelegateWithFixedCrossAxisCount(
                                                      crossAxisCount:
                                                          crossAxisCount,
                                                      childAspectRatio:
                                                          itemWidth /
                                                              itemHeight,
                                                      mainAxisSpacing:
                                                          mainAxisSpacing,
                                                      crossAxisSpacing:
                                                          crossAxisSpacing,
                                                    ),
                                                    itemCount: items.length,
                                                    itemBuilder:
                                                        (context, index) {
                                                      final item = items[index];
                                                      return gridItemView(
                                                        id: item['id']!,
                                                        name: item['name']!,
                                                        image: item['image']!,
                                                        itemWidth: itemWidth,
                                                      );
                                                      // return SizedBox();
                                                    },
                                                  );
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 15),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 8),
                                      clipBehavior: Clip.antiAlias,
                                      decoration: BoxDecoration(
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black26,
                                            blurRadius: 20,
                                            spreadRadius: 0.0,
                                            offset: Offset(0.0, 5.0),
                                          ),
                                        ],
                                        color: Colors.grey[100],
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Offer & rewards",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                            ),
                                          ),
                                          SizedBox(height: 8),
                                          SizedBox(
                                            height: MediaQuery.of(context)
                                                    .size
                                                    .height /
                                                10,
                                            child: LayoutBuilder(
                                              builder: (context, constraints) {
                                                int crossAxisCount = 3;
                                                double mainAxisSpacing = 0;
                                                double crossAxisSpacing = 8;
                                                double itemWidth = (constraints
                                                            .maxWidth -
                                                        (crossAxisCount - 1) *
                                                            crossAxisSpacing) /
                                                    crossAxisCount;
                                                double itemHeight =
                                                    itemWidth + 10;
                                                return GridView.builder(
                                                  physics:
                                                      NeverScrollableScrollPhysics(),
                                                  gridDelegate:
                                                      SliverGridDelegateWithFixedCrossAxisCount(
                                                    crossAxisCount:
                                                        crossAxisCount,
                                                    childAspectRatio:
                                                        itemWidth / itemHeight,
                                                    mainAxisSpacing:
                                                        mainAxisSpacing,
                                                    crossAxisSpacing:
                                                        crossAxisSpacing,
                                                  ),
                                                  itemCount:
                                                      offerAndRewards.length,
                                                  itemBuilder:
                                                      (context, index) {
                                                    final offerAndRewardsItem =
                                                        offerAndRewards[index];
                                                    return Column(
                                                      children: [
                                                        GestureDetector(
                                                          onTap: () async {
                                                            if (index == 0) {
                                                              Navigator.push(
                                                                  context,
                                                                  MaterialPageRoute(
                                                                      builder:
                                                                          (context) =>
                                                                              ContactsListScreen()));
                                                            } else if (index ==
                                                                1) {
                                                              debugPrint(
                                                                  "${index.toString()} : Rewards");
                                                            } else if (index ==
                                                                2) {
                                                              // Change to Offer Zone tab (index 4)
                                                              // Pop back to main screen first if needed
                                                              Navigator.of(context).popUntil((route) => route.isFirst);
                                                              // Change tab to Offer Zone
                                                              Future.delayed(Duration(milliseconds: 300), () {
                                                                Main.changeToOfferZoneTab();
                                                              });
                                                            }
                                                          },
                                                          child: SizedBox(
                                                            height: 60,
                                                            width: 60,
                                                            child: ClipOval(
                                                              child: Image.asset(
                                                                  fit: BoxFit
                                                                      .fill,
                                                                  offerAndRewardsItem[
                                                                      "img"]!),
                                                            ),
                                                          ),
                                                        ),
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(top: 2),
                                                          child: SizedBox(
                                                            width: itemWidth,
                                                            child: Text(
                                                              offerAndRewardsItem[
                                                                  "name"]!,
                                                              textAlign:
                                                                  TextAlign
                                                                      .center,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                              maxLines: 2,
                                                              style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                height: 1,
                                                                fontSize: 12,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    );
                                                  },
                                                );
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),

                              // Container(
                              //   margin: EdgeInsets.only(top: 285.0),
                              //   child: SendInquiryWidget(
                              //     pincode: userPinCode,
                              //     cityName: userCity,
                              //     address: locationSearchController.text,
                              //   ),
                              // ),
                            ],
                          )
                        ]),
                      ),
                      SliverList(
                        delegate: SliverChildListDelegate([
                          Padding(
                            padding: const EdgeInsets.fromLTRB(
                              18.0,
                              10,
                              18.0,
                              0.0,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppLocalizations.of(context)!
                                      .home_screen_featured_categories,
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                          ),
                        ]),
                      ),
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: 154,
                          child: buildHomeFeaturedCategories(context),
                        ),
                      ),

                      /// down side featured product section show currently its hide

                      // SliverList(
                      //   delegate: SliverChildListDelegate([
                      //     Container(
                      //       color: MyTheme.accent_color,
                      //       child: Stack(
                      //         children: [
                      //           Container(
                      //             height: 180,
                      //             width: double.infinity,
                      //             child: Row(
                      //               mainAxisAlignment: MainAxisAlignment.end,
                      //               children: [
                      //                 Image.asset("assets/background_1.png")
                      //               ],
                      //             ),
                      //           ),
                      //           Column(
                      //             crossAxisAlignment:
                      //                 CrossAxisAlignment.start,
                      //             children: [
                      //               Padding(
                      //                 padding: const EdgeInsets.only(
                      //                     top: 10.0, right: 18.0, left: 18.0),
                      //                 child: Text(
                      //                   AppLocalizations.of(context)!
                      //                       .home_screen_featured_products,
                      //                   style: TextStyle(
                      //                     color: Colors.white,
                      //                     fontSize: 18,
                      //                     fontWeight: FontWeight.w700,
                      //                   ),
                      //                 ),
                      //               ),
                      //
                      //               buildHomeFeatureProductHorizontalList()
                      //             ],
                      //           ),
                      //         ],
                      //       ),
                      //     ),
                      //   ]),
                      // ),

                      // * =========== >>>>> Best Sellers <<<<< ============ * //

                      // SliverList(
                      //   delegate: SliverChildListDelegate([
                      //     Padding(
                      //       padding: const EdgeInsets.fromLTRB(
                      //         18.0,
                      //         18.0,
                      //         20.0,
                      //         0.0,
                      //       ),
                      //       child: Column(
                      //         crossAxisAlignment: CrossAxisAlignment.start,
                      //         children: [
                      //           Text(
                      //             "Best Sellers",
                      //             style: TextStyle(
                      //                 fontSize: 18,
                      //                 fontWeight: FontWeight.w700),
                      //           ),
                      //         ],
                      //       ),
                      //     ),
                      //     SingleChildScrollView(
                      //       child: Column(
                      //         children: [
                      //           buildBestSellersList(),
                      //           SizedBox(
                      //             height: 10.0,
                      //           ),
                      //           if (_showAllLoadingContainer)
                      //             Align(
                      //               alignment: Alignment.topCenter,
                      //               child: _totalAllProductData ==
                      //                       _allProductList.length
                      //                   ? Text("No more products..")
                      //                   : CircularProgressIndicator(
                      //                       color: MyTheme.accent_color,
                      //                     ),
                      //             )
                      //         ],
                      //       ),
                      //     ),
                      //     Container(
                      //       height: 80,
                      //     )
                      //   ]),
                      // ),

                      SliverList(
                        delegate: SliverChildListDelegate(
                          [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(
                                18.0,
                                0,
                                20.0,
                                0.0,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    // height:
                                    //     MediaQuery.of(context).size.height / 2.95,
                                    width: double.infinity,
                                    clipBehavior: Clip.antiAlias,
                                    margin: EdgeInsets.only(bottom: 20),
                                    decoration: BoxDecoration(
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black26,
                                          blurRadius: 20,
                                          spreadRadius: 0.0,
                                          offset: Offset(0.0, 5.0),
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Container(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 15) +
                                              EdgeInsets.only(top: 10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.white,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Invite friends to get 51 points",
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black),
                                          ),
                                          SizedBox(height: 14),
                                          Text(
                                            "Invite friends to BestMart App get 51 points when your friend sends their first point. They get 51!",
                                            maxLines: 5,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.normal,
                                                color: Colors.black),
                                          ),
                                          SizedBox(height: 14),
                                          Row(
                                            children: [
                                              Text(
                                                "Copy your code",
                                                maxLines: 5,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                    fontSize: 14,
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    color: Colors.black),
                                              ),
                                              SizedBox(width: 5),
                                              Text(
                                                referral_code.$,
                                                maxLines: 5,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black),
                                              ),
                                              SizedBox(width: 5),
                                              GestureDetector(
                                                onTap: () {
                                                  Clipboard.setData(
                                                      ClipboardData(
                                                          text:
                                                              referral_code.$));
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    SnackBar(
                                                        content: Text(
                                                            'Referral code copied!')),
                                                  );
                                                },
                                                child: Icon(
                                                  Icons.copy,
                                                  color: Colors.black,
                                                  size: 16,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Container(
                                            margin: EdgeInsets.only(top: 20),
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 4),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              border: Border.all(
                                                  color: Colors.blueAccent),
                                            ),
                                            child: GestureDetector(
                                              // onTap: () async {
                                              //   final String referralCode =
                                              //       referral_code.$;
                                              //   // Simple link without Firebase
                                              //   final String linkToShare =
                                              //       'I’m inviting you to use BestMart, a platform that connects you with nearby sellers and businesses for all your needs. Here’s my code ($referralCode) – just enter it when you sign up. For every successful referral, you will receive 51 Reward Points.\nInstall App: https://bestmart.in/referral/$referralCode';
                                              //
                                              //   Share.share(linkToShare);
                                              // },
                                              onTap: () async {
                                                // Build your referral message directly
                                                final String referralCode =
                                                    referral_code.$;

                                                // Generate referral URL using the service
                                                final String referralUrl =
                                                    ReferralService
                                                        .generateShareableReferralUrl(
                                                            referralCode);

                                                final String message = '''
I'm inviting you to use BestMart, a platform that connects you with nearby sellers and businesses for all your needs.
Here's my code: $referralCode – just enter it when you sign up.
For every successful referral, you will receive 51 Reward Points.

Install App: $referralUrl
''';

                                                // Open system share sheet
                                                await Share.share(message);
                                              },
                                              // onTap: () async {
                                              //   final String referralCode =
                                              //       referral_code.$;
                                              //   // final String linkToShare =
                                              //   //     'I'm inviting you to use BestMart, a platform that connects you with nearby sellers and businesses for all your needs. Here's my code ( *$referralCode* ) – just enter it when you sign up. For every successful referral, you will receive 51 Reward Points. Start exploring now! \nApp Link: https://bestmart.in/';
                                              //   // Share.share('$linkToShare');
                                              //   String shortLink =
                                              //       await DynamicLinkProvider()
                                              //           .createLink(
                                              //               referral_code.$);
                                              //   final String linkToShare =
                                              //       'I’m inviting you to use BestMart, a platform that connects you with nearby sellers and businesses for all your needs. Here’s my code (${referral_code.$}) – just enter it when you sign up. For every successful referral, you will receive 51 Reward Points.';
                                              //   Share.share(
                                              //       '$linkToShare \nReferral Code Link: $shortLink');
                                              // },
                                              child: Text(
                                                "Invite",
                                                style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.normal,
                                                    fontSize: 14),
                                              ),
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              SizedBox(
                                                height: 140,
                                                child: Image.asset(
                                                    "assets/refer (1).jpg",
                                                    fit: BoxFit.cover),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  // Container(
                                  //   height: 250,
                                  //   width: double.infinity,
                                  //   clipBehavior: Clip.antiAlias,
                                  //   margin: EdgeInsets.only(bottom: 20),
                                  //   decoration: BoxDecoration(
                                  //     boxShadow: [
                                  //       BoxShadow(
                                  //         color: Colors.black26,
                                  //         blurRadius: 20,
                                  //         spreadRadius: 0.0,
                                  //         offset: Offset(0.0, 5.0),
                                  //       ),
                                  //     ],
                                  //     borderRadius: BorderRadius.circular(20),
                                  //   ),
                                  //   child: Container(
                                  //     padding: EdgeInsets.symmetric(
                                  //         horizontal: 15) + EdgeInsets.only(top: 10),
                                  //     decoration: BoxDecoration(
                                  //       borderRadius: BorderRadius.circular(10),
                                  //       color: Colors.white,
                                  //
                                  //     ),
                                  //     child: Stack(
                                  //       children: [
                                  //         Column(
                                  //           crossAxisAlignment:
                                  //               CrossAxisAlignment.start,
                                  //           children: [
                                  //             Text(
                                  //               "Invite friends to get 51 points",
                                  //               maxLines: 1,
                                  //               overflow: TextOverflow.ellipsis,
                                  //               style: TextStyle(
                                  //                   fontSize: 16,
                                  //                   fontWeight: FontWeight.bold,
                                  //                   color: Colors.black),
                                  //             ),
                                  //             SizedBox(height: 14),
                                  //             Text(
                                  //               "Invite friends to BestMart App get 51 points when your friend sends their first point. They grt 51!",
                                  //               maxLines: 5,
                                  //               overflow: TextOverflow.ellipsis,
                                  //               style: TextStyle(
                                  //                   fontSize: 14,
                                  //                   fontWeight:
                                  //                       FontWeight.normal,
                                  //                   color: Colors.black),
                                  //             ),
                                  //             SizedBox(height: 14),
                                  //             Row(
                                  //               children: [
                                  //                 Text(
                                  //                   "Copy your code",
                                  //                   maxLines: 5,
                                  //                   overflow:
                                  //                       TextOverflow.ellipsis,
                                  //                   style: TextStyle(
                                  //                       fontSize: 14,
                                  //                       fontWeight:
                                  //                           FontWeight.normal,
                                  //                       color: Colors.black),
                                  //                 ),
                                  //                 SizedBox(width: 5),
                                  //                 Text(
                                  //                   referral_code.$,
                                  //                   maxLines: 5,
                                  //                   overflow:
                                  //                       TextOverflow.ellipsis,
                                  //                   style: TextStyle(
                                  //                       fontSize: 14,
                                  //                       fontWeight:
                                  //                           FontWeight.bold,
                                  //                       color: Colors.black),
                                  //                 ),
                                  //                 SizedBox(width: 5),
                                  //                 GestureDetector(
                                  //                   onTap: () {
                                  //                     Clipboard.setData(
                                  //                         ClipboardData(
                                  //                             text:
                                  //                                 referral_code
                                  //                                     .$));
                                  //                     ScaffoldMessenger.of(
                                  //                             context)
                                  //                         .showSnackBar(
                                  //                       SnackBar(
                                  //                           content: Text(
                                  //                               'Referral code copied!')),
                                  //                     );
                                  //                   },
                                  //                   child: Icon(
                                  //                     Icons.copy,
                                  //                     color: Colors.black,
                                  //                     size: 18,
                                  //                   ),
                                  //                 ),
                                  //               ],
                                  //             ),
                                  //             Container(
                                  //               margin:
                                  //                   EdgeInsets.only(top: 20),
                                  //               padding: EdgeInsets.symmetric(
                                  //                   horizontal: 10,
                                  //                   vertical: 4),
                                  //               decoration: BoxDecoration(
                                  //                 borderRadius:
                                  //                     BorderRadius.circular(30),
                                  //                 border: Border.all(
                                  //                     color: Colors.blueAccent),
                                  //               ),
                                  //               child: GestureDetector(
                                  //                 onTap: () {
                                  //                   final String referralCode =
                                  //                       referral_code.$;
                                  //                   final String linkToShare =
                                  //                       'I'm inviting you to use BestMart, a platform that connects you with nearby sellers and businesses for all your needs. Here's my code ( *$referralCode* ) – just enter it when you sign up. For every successful referral, you will receive 51 Reward Points. Start exploring now! \nApp Link: https://bestmart.in/';
                                  //                   Share.share(
                                  //                       '$linkToShare');
                                  //                 },
                                  //                 child: Text(
                                  //                   "Invite",
                                  //                   style: TextStyle(
                                  //                       fontWeight:
                                  //                           FontWeight.normal,
                                  //                       fontSize: 14),
                                  //                 ),
                                  //               ),
                                  //             )
                                  //           ],
                                  //         ),
                                  //         Positioned(
                                  //           top: 120,
                                  //           left: 160,
                                  //           child: SizedBox(
                                  //             height: 140,
                                  //             child: Image.asset(
                                  //                 "assets/img_refer.jpg",
                                  //                 fit: BoxFit.cover),
                                  //           ),
                                  //         )
                                  //       ],
                                  //     ),
                                  //   ),
                                  // ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: 30,
                  right: 20,
                  child: GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return Dialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // Close button (X) in top right corner
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        GestureDetector(
                                          onTap: () => Navigator.pop(context),
                                          child: CircleAvatar(
                                            backgroundColor: Colors.black,
                                            radius: 12,
                                            child: Icon(
                                              Icons.close,
                                              color: Colors.white,
                                              size: 20,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    // Person icon
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: Colors.blue,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.person,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                    ),
                                    SizedBox(height: 10),

                                    // Title
                                    Text(
                                      "Need Help?",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                    SizedBox(height: 10),

                                    // Subtitle
                                    Text(
                                      "Are you looking for any service?",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    SizedBox(height: 30),

                                    // Buttons
                                    Column(
                                      children: [
                                        Container(
                                          width: double.infinity,
                                          child: ElevatedButton(
                                            onPressed: _sendMail,
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.blue,
                                              foregroundColor: Colors.white,
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 15),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                            ),
                                            child: Text(
                                              "Buy a product/service",
                                              style: TextStyle(fontSize: 14),
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 15),
                                        Container(
                                          width: double.infinity,
                                          child: ElevatedButton(
                                            onPressed: _sendMail,
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.blue,
                                              foregroundColor: Colors.white,
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 15),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                            ),
                                            child: Text(
                                              "Contact Agent",
                                              style: TextStyle(fontSize: 14),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: Container(
                        width: 35,
                        height: 35,
                        decoration: BoxDecoration(
                          color: Colors.blueAccent,
                          shape: BoxShape.circle,
                          // border: Border.all(color: Colors.white, width: 3),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.blue.withOpacity(0.3),
                                blurRadius: 10),
                          ],
                        ),
                        child: Center(
                          child:
                              Image.asset('assets/chat-icon.jpg', height: 20),
                        ),
                      )),
                )
                /*Align(
                    alignment: Alignment.center,
                    child: buildProductLoadingContainer(),
                  )*/
              ],
            ),
            // floatingActionButton: FloatingActionButton.large(
            //   backgroundColor: Colors.transparent,
            //   elevation: 0,
            //   tooltip: 'Offers',
            //   onPressed: (){
            //     Navigator.push(
            //       context,
            //       MaterialPageRoute(builder: (context) => FreshPage()),
            //     );
            //   },
            //   child: GifView.asset(
            //     'assets/Offers.gif',
            //     height: 100,
            //   ),
            // ),
          ),
        ),
      ),
    );
  }

  // Check if location services are enabled
  Future<void> checkLocationServices() async {
    bool isLocationEnabled = await Geolocator.isLocationServiceEnabled();
    if (!isLocationEnabled) {
      // Show dialog if location services are off
      _showLocationServiceDialog();
    }
  }

  // Show a dialog to prompt the user to enable location services
  void _showLocationServiceDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text('Location Services On'),
        content: Text('Please turn on location services to continue.'),
        actions: [
          TextButton(
            onPressed: () {
              // Open the location settings
              Geolocator.openLocationSettings();
              Navigator.of(context).pop();
            },
            child: Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  Widget gridItemView({
    required String id,
    required String name,
    required String image,
    required double itemWidth,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: () async {
            // Optionally, you could send an API request here
            sendInquiryApi(
              subCategoryId: id,
              selectedCategoryName: name,
            );

            try {
              GetShopSearchDetails shopDetails =
                  await ProductRepository().getSearchDetails(
                type: "Shop",
                subCategoryId: int.tryParse(id),
              );

              // Safely handle potential null and empty list
              final shopSearchDetails = GetShopSearchDetails(
                shop: (shopDetails.shop != null && shopDetails.shop!.isNotEmpty)
                    ? shopDetails.shop // Wrap the single shop in a list
                    : [],
              );

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Filter(
                    searchText: name,
                    searchDetails: shopSearchDetails,
                  ),
                ),
              );
            } catch (e) {
              // Handle errors gracefully
              print('Error fetching shop details: $e');
            }
          },
          child: Container(
            height: itemWidth,
            width: itemWidth,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey[200],
            ),
            child: ClipOval(
              child: Image.asset(
                image,
                fit: BoxFit.cover, // To ensure the image fits nicely
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: SizedBox(
              width: itemWidth,
              child: Text(
                name,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  height: 1,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget gridItemTopCategoriesView({
    required String id,
    required String name,
    required String image,
    required double itemWidth,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: () async {
            // Optionally, you could send an API request here
            sendInquiryApi(
              subCategoryId: id,
              selectedCategoryName: name,
            );
            // Ensure that the response from ProductRepository().getSearchDetails() is in JSON format
            try {
              GetShopSearchDetails shopDetails =
                  await ProductRepository().getSearchDetails(
                type: "Shop",
                subCategoryId: int.tryParse(id),
              );

              // Safely handle potential null and empty list
              final shopSearchDetails = GetShopSearchDetails(
                shop: (shopDetails.shop != null && shopDetails.shop!.isNotEmpty)
                    ? shopDetails.shop // Wrap the single shop in a list
                    : [],
              );

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Filter(
                    searchText: name,
                    searchDetails: shopSearchDetails,
                  ),
                ),
              );
            } catch (e) {
              // Handle errors gracefully
              print('Error fetching shop details: $e');
            }
          },
          child: Container(
            height: itemWidth,
            width: itemWidth,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              border: Border.all(width: 1.0, color: MyTheme.medium_grey),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Image.asset(
                image,
                fit: BoxFit.cover, // To ensure the image fits nicely
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 5),
            child: SizedBox(
              width: itemWidth + 10,
              child: Text(
                name,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  height: 1.2,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void sendInquiryApi(
      {required String selectedCategoryName, required String subCategoryId}) {
    // showProgressDialog();
    InquiryRepository().sendInquiryApi(
      buyerId: user_id.$.toString(),
      contact: int.parse(user_phone.$),
      userCity: userCity,
      userDistrict: userDistrict,
      fullAddress: fullAddress.$,
      userState: userState,
      lat: lat.$,
      long: long.$,
      name: user_name.$,
      email: user_email.$ != null ? user_email.$ : null,
      prodId: 0,
      subCategoryId: subCategoryId,
      productName: selectedCategoryName,
      onFailed: () {
        // hideProgressDialog();
      },
      onSuccess: () {
        // hideProgressDialog();
      },
    );
  }

  Widget buildHomeFeaturedCategories(context) {
    if (_isCategoryInitial && _featuredCategoryList.length == 0) {
      return ShimmerHelper().buildHorizontalGridShimmerWithAxisCount(
          crossAxisSpacing: 14.0,
          mainAxisSpacing: 14.0,
          item_count: 10,
          mainAxisExtent: 170.0,
          controller: _featuredCategoryScrollController);
    } else if (_featuredCategoryList.length > 0) {
      //snapshot.hasData
      return GridView.builder(
          padding:
              const EdgeInsets.only(left: 18, right: 18, top: 13, bottom: 20),
          scrollDirection: Axis.horizontal,
          // controller: _featuredCategoryScrollController,
          itemCount: _featuredCategoryList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 3 / 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            mainAxisExtent: 170.0,
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return CategoryProducts(
                    category_id: _featuredCategoryList[index].id,
                    category_name: _featuredCategoryList[index].name,
                  );
                }));
              },
              child: Container(
                decoration: BoxDecorations.buildBoxDecoration_1(),
                child: Row(
                  children: <Widget>[
                    Flexible(
                      child: Container(
                          child: ClipRRect(
                              borderRadius: BorderRadius.horizontal(
                                  left: Radius.circular(6), right: Radius.zero),
                              child: FadeInImage.assetNetwork(
                                placeholder: 'assets/placeholder.png',
                                image: _featuredCategoryList[index].banner,
                                fit: BoxFit.cover,
                              ))),
                    ),
                    Flexible(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          _featuredCategoryList[index].name,
                          textAlign: TextAlign.left,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                          softWrap: true,
                          style:
                              TextStyle(fontSize: 12, color: MyTheme.font_grey),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          });
    } else if (!_isCategoryInitial && _featuredCategoryList.length == 0) {
      return Container(
        height: 100,
        child: Center(
          child: Text(
            AppLocalizations.of(context)!.home_screen_no_category_found,
            style: TextStyle(color: MyTheme.font_grey),
          ),
        ),
      );
    } else {
      // should not be happening
      return Container(
        height: 100,
      );
    }
  }

  Widget buildHomeFeatureProductHorizontalList() {
    if (_isFeaturedProductInitial == true && _featuredProductList.isEmpty) {
      return Row(
        children: [
          Padding(
              padding: const EdgeInsets.all(16.0),
              child: ShimmerHelper().buildBasicShimmer(
                  height: 120.0,
                  width: (MediaQuery.of(context).size.width - 64) / 3)),
          Padding(
              padding: const EdgeInsets.all(16.0),
              child: ShimmerHelper().buildBasicShimmer(
                  height: 120.0,
                  width: (MediaQuery.of(context).size.width - 64) / 3)),
          Padding(
              padding: const EdgeInsets.all(16.0),
              child: ShimmerHelper().buildBasicShimmer(
                  height: 120.0,
                  width: (MediaQuery.of(context).size.width - 160) / 3)),
        ],
      );
    } else if (_featuredProductList.isNotEmpty) {
      return SingleChildScrollView(
        child: SizedBox(
          height: 370.0,
          child: NotificationListener<ScrollNotification>(
            onNotification: (ScrollNotification scrollInfo) {
              if (scrollInfo.metrics.pixels ==
                  scrollInfo.metrics.maxScrollExtent) {
                setState(() {
                  _featuredProductPage++;
                });
                fetchFeaturedProducts("NotificationListener");
                return true; // Return true to indicate the notification was handled
              }
              return false; // Return false if the notification was not handled
            },
            child: ListView.separated(
              padding: const EdgeInsets.all(18.0),
              separatorBuilder: (context, index) => SizedBox(
                width: 14,
              ),
              itemCount: _totalFeaturedProductData > _featuredProductList.length
                  ? _featuredProductList.length + 1
                  : _featuredProductList.length,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics()),
              itemBuilder: (context, index) {
                return (index == _featuredProductList.length)
                    ? SpinKitFadingFour(
                        itemBuilder: (BuildContext context, int index) {
                          return DecoratedBox(
                            decoration: BoxDecoration(
                              color: Colors.white,
                            ),
                          );
                        },
                      )
                    : MiniProductCard(
                        sellerName:
                            _featuredProductList[index].sellerName ?? '',
                        sellerAddress:
                            _featuredProductList[index].sellerAdd ?? '',
                        id: _featuredProductList[index].id ?? 0,
                        image:
                            _featuredProductList[index].thumbnail_image ?? '',
                        name: _featuredProductList[index].name ?? '',
                        main_price:
                            _featuredProductList[index].main_price ?? '',
                        stroked_price:
                            _featuredProductList[index].stroked_price ?? '',
                        has_discount:
                            _featuredProductList[index].has_discount ?? false,
                      );
              },
            ),
          ),
        ),
      );
    } else {
      return Container(
        height: 130,
        child: Center(
          child: Text(
            AppLocalizations.of(context)!
                .product_details_screen_no_related_product,
            style: TextStyle(color: MyTheme.white),
          ),
        ),
      );
    }
  }

  Widget buildBestSellersList() {
    return ListView.separated(
      itemCount: _shopList.length,
      padding: EdgeInsets.only(top: 20, bottom: 10, left: 18, right: 18),
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      separatorBuilder: (context, index) {
        return Container(
          height: 10.0,
        );
      },
      itemBuilder: (context, index) {
        // 3
        return SellerCard(
          bestSellerDetails: _shopList[index],
        );
      },
    );
  }

  Widget buildHomeCarouselSlider(context) {
    if (_isCarouselInitial && _carouselImageList.length == 0) {
      return Padding(
          padding:
              const EdgeInsets.only(left: 18, right: 18, top: 0, bottom: 20),
          child: ShimmerHelper().buildBasicShimmer(height: 120));
    } else if (_carouselImageList.length > 0) {
      return CarouselSlider(
        options: CarouselOptions(
            viewportFraction: 1,
            initialPage: 0,
            enableInfiniteScroll: true,
            reverse: false,
            autoPlay: true,
            autoPlayInterval: Duration(seconds: 5),
            autoPlayAnimationDuration: Duration(milliseconds: 1000),
            autoPlayCurve: Curves.easeInExpo,
            enlargeCenterPage: false,
            scrollDirection: Axis.horizontal,
            onPageChanged: (index, reason) {
              setState(() {
                _current_slider = index;
                _current_slider = index;
              });
            }),
        items: _carouselImageList.map((i) {
          return Builder(
            builder: (BuildContext context) {
              /// change stack to column by krunal
              return Column(
                children: <Widget>[
                  Padding(
                    padding:
                        const EdgeInsets.only(top: 20, right: 20, left: 20),
                    child: Container(
                        width: double.infinity,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecorations.buildBoxDecoration_1(),
                        foregroundDecoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.all(Radius.circular(15)),
                            gradient: LinearGradient(
                                colors: [
                                  Colors.black12,
                                  Colors.transparent,
                                  Colors.transparent,
                                  Colors.black12
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter)),
                        child: FadeInImage.assetNetwork(
                          placeholder: 'assets/placeholder_rectangle.png',
                          image: i,
                          height: 129.0,
                          fit: BoxFit.fill,
                        )),
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 0),
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        height: 30.0,
                        margin: EdgeInsets.only(bottom: 0.0),
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: _carouselImageList.map((url) {
                            int index = _carouselImageList.indexOf(url);
                            return Container(
                              width: 7.0,
                              height: 7.0,
                              margin: EdgeInsets.symmetric(
                                  vertical: 10.0, horizontal: 4.0),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _current_slider == index
                                    ? MyTheme.accent_color
                                    : MyTheme.grey_153,
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        }).toList(),
      );
    } else if (!_isCarouselInitial && _carouselImageList.length == 0) {
      return Container(
        height: 100,
        child: Center(
          child: Text(
            "",
            style: TextStyle(color: MyTheme.font_grey),
          ),
        ),
      );
    } else {
      // should not be happening
      return Container(
        height: 100,
      );
    }
  }

  buildHomeSearchBox(BuildContext context) {
    return Container(
      height: 42,
      decoration: BoxDecorations.buildBoxDecoration_1border(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              AppLocalizations.of(context)!.home_screen_search,
              style: TextStyle(fontSize: 13.0, color: MyTheme.textfield_grey),
            ),
            Image.asset(
              'assets/search.png',
              height: 16,
              //color: MyTheme.dark_grey,
              color: MyTheme.dark_grey,
            )
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _bottomSheetTimer?.cancel();
    _mainScrollController.dispose();
    access_token.$;
  }
}
