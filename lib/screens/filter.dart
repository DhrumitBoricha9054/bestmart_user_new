import 'dart:core';
import 'dart:core';
import 'dart:developer';
import 'package:active_ecommerce_flutter/custom/toast_component.dart';
import 'package:active_ecommerce_flutter/custom/useful_elements.dart';
import 'package:active_ecommerce_flutter/data_model/product_mini_response.dart';
import 'package:active_ecommerce_flutter/data_model/search_suggestion_response.dart';
import 'package:active_ecommerce_flutter/helpers/reg_ex_inpur_formatter.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/helpers/shimmer_helper.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/repositories/product_repository.dart';
import 'package:active_ecommerce_flutter/repositories/search_repository.dart';
import 'package:active_ecommerce_flutter/screens/product_details.dart';
import 'package:active_ecommerce_flutter/screens/seller_card.dart';
import 'package:active_ecommerce_flutter/screens/send_inquiry.dart';
import 'package:active_ecommerce_flutter/screens/send_inquiry_shop.dart';
import 'package:active_ecommerce_flutter/ui_elements/product_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_value/shared_value.dart';
import 'package:toast/toast.dart';
import 'package:url_launcher/url_launcher.dart';
import '../custom/box_decorations.dart';
import '../data_model/get_search_details.dart';
import '../data_model/product_details_response.dart';
import '../helpers/common_utils.dart';
import '../repositories/brand_repository.dart';
import '../repositories/category_repository.dart';
import '../repositories/inquiry_repository.dart';
import 'chat_view.dart';
import 'home.dart';
import 'location_screen.dart';
import 'login.dart';
import 'new_seller_details/new_seller_details.dart';

class Filter extends StatefulWidget {
  Filter(
      {Key? key,
      this.selected_filter = "product",
      this.searchText = '',
      this.searchDetails,
      this.isFromSearch = false,
      this.isSearchShow = false})
      : super(key: key);

  final String selected_filter;
  final String searchText;
  bool isFromSearch, isSearchShow;
  final GetShopSearchDetails? searchDetails;

  @override
  _FilterState createState() => _FilterState();
}

class _FilterState extends State<Filter> with SingleTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();

  List<dynamic> _filterBrandList = [];
  List<dynamic> _filterCategoryList = [];
  List<dynamic> _selectedCategories = [];
  List<dynamic> _selectedBrands = [];
  List<dynamic> _searchSuggestionList = [];
  List<Product> _productList = [];

  late AnimationController _controller;
  late Animation<double> _animation;

  List<dynamic> _suggestions = [];

  List<GetShop> shopRelatedDetails = [];
  List<GetProduct> productRelatedDetails = [];

  int shopOffset = 0; // Start with 0 or 1, depending on your API requirement
  bool isShopOffsetApi = false; // Flag to manage offset API calls

  int productOffset = 0; // Initialize the offset for products
  bool isProductOffsetApi = false; // Flag to manage API call status

  int categoryOffset = 0; // Initialize the offset for categories
  bool isCategoryOffsetApi = false; // Flag to manage API call status

  bool _dataNotFound = false;
  GetShop? _selectedShop;
  GetProduct? _selectedProductData;

  late TextEditingController _searchController = TextEditingController();
  late TextEditingController _minPriceController = TextEditingController();
  late TextEditingController _maxPriceController = TextEditingController();

  ScrollController? _scrollController;
  ScrollController _productScrollController = ScrollController();

  final _amountValidator = RegExInputFormatter.withRegex(
      '^\$|^(0|([1-9][0-9]{0,}))(\\.[0-9]{0,})?\$');

  bool _isProductInitial = true;
  int _productPage = 1;
  int _totalProductData = 0;
  bool _showProductLoadingContainer = false;
  bool _filteredBrandsCalled = false;
  bool _filteredCategoriesCalled = false;
  String _searchKey = "";
  var _selectedSort = "";
  String option_key = 'product';
  int bestSellerOffset = 0;
  GoogleMapController? mapController;
  LatLng? _location;

  late GetShopSearchDetails? _searchDetails;

  @override
  void initState() {
    init();
    super.initState();
    // Set the initial state based on the passed searchDetails
    _searchDetails = widget.searchDetails;
    _searchController.text = widget.searchText;
  }

  @override
  void dispose() {
    _productScrollController.dispose();
    _scrollController?.dispose();
    _controller.dispose();
    widget.isFromSearch = false;
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _getLatLng();
  }

  Future<void> _getLatLng() async {
    print('...........called..........');
    final result =
        await getLatLngFromAddress(_selectedShop?.shopAddress ?? fullAddress.$);
    if (result != null) {
      setState(() {
        _location = result;
      });
    }
  }

  Future<LatLng?> getLatLngFromAddress(String address) async {
    try {
      List<Location> locations = await locationFromAddress(address);
      if (locations.isNotEmpty) {
        return LatLng(locations[0].latitude, locations[0].longitude);
      }
    } catch (e) {
      print("Error: $e");
    }
    return null;
  }

  init() {
    fetchProductData();

    fetchFilteredCategories();
    fetchFilteredBrands();

    //set scroll listeners
    _productScrollController.addListener(() {
      if (_productScrollController.position.pixels ==
          _productScrollController.position.maxScrollExtent) {
        setState(() {
          _productPage++;
        });
        _showProductLoadingContainer = true;
        fetchProductData();
      }
    });

    _controller = AnimationController(
      duration: Duration(seconds: 10),
      vsync: this,
    )..repeat();
    _animation = Tween<double>(
      begin: 1.0,
      end: -1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.linear,
      ),
    );
    //fetchShopData();
  }

  fetchFilteredBrands() async {
    var filteredBrandResponse = await BrandRepository().getFilterPageBrands();
    _filterBrandList.addAll(filteredBrandResponse.brands);
    _filteredBrandsCalled = true;
    setState(() {});
  }

  fetchFilteredCategories() async {
    var filteredCategoriesResponse =
        await CategoryRepository().getFilterPageCategories();
    _filterCategoryList.addAll(filteredCategoriesResponse.categories);
    _filteredCategoriesCalled = true;
    setState(() {});
  }

  _applyProductFilter() {
    reset();
    resetProductList();
    fetchProductData();
  }

  Future<void> _onProductListRefresh() async {
    reset();
    resetProductList();
    fetchProductData();
  }

  reset() {
    _searchSuggestionList.clear();
    setState(() {});
  }

  resetProductList() {
    _productList.clear();
    _isProductInitial = true;
    _totalProductData = 0;
    _productPage = 1;
    _showProductLoadingContainer = false;
    setState(() {});
  }

  fetchProductData() async {
    if (widget.searchText != '') {
      _searchKey = widget.searchText;
    }

    var productResponse = await ProductRepository().getFilteredProducts(
        page: _productPage,
        name: _searchKey,
        sort_key: _selectedSort,
        brands: _selectedBrands.join(",").toString(),
        categories: _selectedCategories.join(",").toString(),
        max: _maxPriceController.text.toString(),
        min: _minPriceController.text.toString());

    _productList.addAll(productResponse.products);
    _isProductInitial = false;
    _totalProductData = productResponse.meta?.total ?? 0;
    _showProductLoadingContainer = false;
    setState(() {});
  }

  _onSortChange() {
    reset();
    resetProductList();
    fetchProductData();
  }

  _onSearchSubmit() {
    reset();
    resetProductList();
    fetchProductData();
  }

  Future<void> share(String? link,
      {String? shopName, String? address, String? contact}) async {
    if (link == null || link.isEmpty) {
      CommonUtils.showRedToast("Link is unavailable or invalid", context);
    } else {
      final String message = '''
*Shop Name*: ${shopName ?? "No shop name"}
*Address*: ${address ?? "No address"}
*Contact*: ${contact ?? "No contact"}
*Find more details here*: $link''';
      await Share.share(message);
    }
  }

  Future<void> launchGoogleMaps(SharedValue<String>? latValue,
      SharedValue<String>? longValue, String address) async {
    double? lat = latValue != null ? double.tryParse(latValue.$) : null;
    double? lng = longValue != null ? double.tryParse(longValue.$) : null;

    if (lat != null && lng != null) {
      final url = Uri.parse(
          'https://www.google.com/maps/dir/?api=1&destination=$lat,$lng');
      if (await canLaunchUrl(url)) {
        await launchUrl(url);
      } else {
        final fallbackUrl = Uri.parse(
            'https://www.google.com/maps/dir/?api=1&destination=${Uri.encodeComponent(address)}');
        if (await canLaunchUrl(fallbackUrl)) {
          await launchUrl(fallbackUrl);
        }
      }
    } else {
      final url = Uri.parse(
          'https://www.google.com/maps/dir/?api=1&destination=${Uri.encodeComponent(address)}');
      if (await canLaunchUrl(url)) {
        await launchUrl(url);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: WillPopScope(
        onWillPop: () async {
          if (Navigator.of(context).canPop()) {
            Navigator.of(context).pop();
            return false;
          }
          return false;
        },
        child: Scaffold(
          key: _scaffoldKey,
          backgroundColor: Colors.white,
          // extendBodyBehindAppBar: false,
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 70, left: 15, right: 15),
                child: Column(
                  children: [
                    // Search Bar
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.0),
                        color: Colors.white,
                        border:
                            Border.all(color: MyTheme.accent_color, width: 1),
                      ),
                      height: 45,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          IconButton(
                            icon: Icon(
                              Icons.arrow_back,
                              size: 30,
                              color: MyTheme.accent_color,
                            ),
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: TextField(
                                controller: _searchController,
                                focusNode: FocusNode(),
                                autofocus: widget.isFromSearch ? true : false,
                                decoration: InputDecoration(
                                    hintText: AppLocalizations.of(context)!
                                        .home_screen_search,
                                    border: InputBorder.none,
                                    hintStyle: TextStyle(color: Colors.black)),
                                onChanged: (String pattern) async {
                                  if (pattern.isEmpty || pattern.length < 1) {
                                    setState(() {
                                      _suggestions = [];
                                    });
                                    return;
                                  }

                                  final suggestions = await SearchRepository()
                                      .getSearchSuggestionListResponse(
                                    query_key: pattern,
                                    type: option_key,
                                  );

                                  setState(() {
                                    widget.isSearchShow = true;
                                    _suggestions = suggestions;
                                  });
                                },
                                textInputAction: TextInputAction.done,
                              ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: MyTheme.accent_color,
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(8.0),
                                bottomRight: Radius.circular(8.0),
                              ),
                            ),
                            child: IconButton(
                              icon: Icon(Icons.search, color: Colors.white),
                              onPressed: () {
                                widget.isSearchShow = true;
                                _searchKey = _searchController.text.toString();
                                setState(() {
                                  // Trigger search and update UI
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16.0),

                    // Location Selector
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return LocationScreen();
                        }));
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 16.0),
                        decoration: BoxDecoration(
                          border: Border.all(color: MyTheme.accent_color),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.location_on_outlined,
                                color: Colors.black),
                            SizedBox(width: 5.0),
                            Expanded(
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Text(
                                  fullAddress.$,
                                  style: TextStyle(
                                      fontSize: 16.0, color: Colors.black),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 16.0),
                    widget.isSearchShow == true
                        ? SizedBox()
                        : Container(
                            height: 0,
                            color: MyTheme.white,
                          ),
                  ],
                ),
              ),
              // _searchController.text.length < 10
              // _searchDetails == null ||
              //     _searchDetails!.shop == null ||
              //     _searchDetails!.shop!.isEmpty
              //     ? SizedBox.shrink()
              //     : Padding(
              //         padding: const EdgeInsets.symmetric(horizontal: 16) +
              //             EdgeInsets.only(bottom: 16),
              //         child: SizedBox(
              //           height: 140,
              //           child: Container(
              //             clipBehavior: Clip.antiAlias,
              //             decoration: BoxDecoration(
              //                 borderRadius: BorderRadius.circular(12)),
              //             child: _location == null
              //                 ? Center(
              //                     child:
              //                         CircularProgressIndicator()) // Wait until location is loaded
              //                 : GoogleMap(
              //                     initialCameraPosition: CameraPosition(
              //                       target: _location!,
              //                       zoom: 15,
              //                     ),
              //                     markers: {
              //                       Marker(
              //                         markerId: MarkerId('static-location'),
              //                         position: _location!,
              //                         icon:
              //                             BitmapDescriptor.defaultMarkerWithHue(
              //                           BitmapDescriptor.hueRed,
              //                         ),
              //                         infoWindow:
              //                             InfoWindow(title: "Static Address"),
              //                       )
              //                     },
              //                     onMapCreated: (controller) =>
              //                         mapController = controller,
              //                   ),
              //           ),
              //         ),
              //       ),
              widget.isSearchShow == true
                  ? searchListShow()
                  : // Display results based on selection
                  widget.searchText.isNotEmpty || _searchDetails != null
                      ? categoriesList()
                      : _selectedShop != null ||
                              _selectedProductData != null ||
                              _dataNotFound
                          ? buildBestSellersList()
                          : buildProductList(),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> handleShopSelection(Shop suggestion) async {
    log("Selected suggestion is a Shop");

    try {
      final GetShopSearchDetails shopDetails =
          await ProductRepository().getSearchDetails(
        type: "Shop",
        shopId: suggestion.id,
      );

      if (shopDetails.shop != null && shopDetails.shop!.isNotEmpty) {
        // If shop details are available, set the first shop to _selectedShop
        print(
            ".....Shop Data found successfully.....${shopDetails.shop!.length} shops");
        _selectedShop = shopDetails.shop!.first;
        _selectedProductData = null;

        // Fetch related shop details with pagination
        await fetchShopRelatedDetails(suggestion);

        // Set a flag to indicate data is found
        setState(() {
          _dataNotFound = false;
        });
      } else {
        print(".....Shop Data is empty.....${shopDetails.shop}");

        // Handle the case where no shop details are returned
        _selectedShop = null;
        setState(() {
          _dataNotFound = true;
        });
        log("Shop details are empty for shop ID: ${suggestion.id}");
      }
    } catch (e) {
      print(".....Error fetching shop data.....${e.toString()}");

      log("Error fetching shop details: ${e.toString()}");
      _selectedShop = null;
      setState(() {
        _dataNotFound = true;
      });
    }

    // Send inquiry after selection

    // Update the UI
    setState(() {
      _searchKey = _searchController.text;
      _onSearchSubmit();
    });

    // Hide the keyboard after selection
    FocusScope.of(context).unfocus();
  }
  //     final GetShopSearchDetails shopDetails = await ProductRepository().getSearchDetails(
  //       type: "Shop",
  //       shopId: suggestion.id,
  //     );
  //
  //     if (shopDetails.shop != null && shopDetails.shop!.isNotEmpty) {
  //       // If shop details are available, set the first shop to _selectedShop
  //       _selectedShop = shopDetails.shop!.first;
  //       _selectedProductData = null;
  //
  //       // Fetch related shop details with pagination
  //       await fetchShopRelatedDetails(suggestion);
  //     } else {
  //       // Handle the case where no shop details are returned
  //       _selectedShop = shopDetails.shop?.first; // Set to null or default value
  //       log("Shop details are empty.");
  //     }
  //   } catch (e) {
  //     _selectedShop = null;
  //     log("Error fetching shop details: ${e.toString()}");
  //   }
  //
  //   // Send inquiry after selection
  //   sendInquiryApi(
  //     sellerId: suggestion.sellerId,
  //     subCategoryIdList: suggestion.subCategoryIdList,
  //   );
  //
  //   // Update the UI
  //   setState(() {
  //     _searchKey = _searchController.text;
  //     _onSearchSubmit();
  //   });
  //
  //   // Hide the keyboard after selection
  //   FocusScope.of(context).unfocus();
  // }

  Future<void> fetchShopRelatedDetails(Shop suggestion) async {
    try {
      if (shopOffset == 0) {
        shopRelatedDetails.clear();
      }

      isShopOffsetApi = true;

      final GetShopSearchDetails shopRelatedDetailsResponse =
          await ProductRepository().getRelatedDetails(
        type: "Shop",
        shopId: suggestion.id,
        subCatId: suggestion.subCategoryIdList?.first ?? '',
        offset: shopOffset,
      ) as GetShopSearchDetails;

      final List<GetShop> shopRelatedDetailsList =
          shopRelatedDetailsResponse.shop ?? [];

      if (shopRelatedDetailsList.isNotEmpty) {
        shopRelatedDetails.addAll(shopRelatedDetailsList);
        shopOffset += 1;
      } else {
        isShopOffsetApi = false;
      }
    } catch (e) {
      log("Error fetching shop-related details: ${e.toString()}");
    } finally {
      isShopOffsetApi = false;
    }
  }

  Future<void> handleProductSelection(ProductSearch suggestion) async {
    log("Selected suggestion is a ProductSearch");

    try {
      final GetProductSearchDetails productDetails =
          await ProductRepository().getSearchDetails(
        type: "Product",
        productId: suggestion.productId,
      );

      if (productDetails.product != null &&
          productDetails.product!.isNotEmpty) {
        _searchController.text = suggestion.query ?? '';
        _selectedShop = null;
        _selectedProductData = productDetails.product!.first;

        // Fetch related product details with pagination
        await fetchProductRelatedDetails(suggestion);
      }

      sendInquiryApi(
        sellerId: suggestion.sellerId ?? 0,
        subCategoryIdList: suggestion.subCategoryId != null
            ? [suggestion.subCategoryId.toString()]
            : [],
        product_id: suggestion.productId,
        query: suggestion.query ?? '',
      );
    } catch (e) {
      log("Error fetching product details: ${e.toString()}");
    }

    // Update the UI
    setState(() {
      _searchKey = _searchController.text;
      _onSearchSubmit();
    });

    // Hide the keyboard after selection
    FocusScope.of(context).unfocus();
  }

  Future<void> fetchProductRelatedDetails(ProductSearch suggestion) async {
    try {
      if (productOffset == 0) {
        productRelatedDetails.clear();
      }

      isProductOffsetApi = true;

      final GetProductSearchDetails productRelatedDetailsResponse =
          await ProductRepository().getRelatedDetails(
        type: "Product",
        productId: suggestion.productId,
        subCatId: suggestion.subCategoryId?.toString() ?? '',
        offset: productOffset,
      ) as GetProductSearchDetails;

      final List<GetProduct> productRelatedDetailsList =
          productRelatedDetailsResponse.product ?? [];

      if (productRelatedDetailsList.isNotEmpty) {
        productRelatedDetails.addAll(productRelatedDetailsList);
        productOffset += 5;
      } else {
        isProductOffsetApi = false;
      }
    } catch (e) {
      log("Error fetching product-related details: ${e.toString()}");
    } finally {
      isProductOffsetApi = false;
    }
  }

  Future<void> handleCategorySelection(Category suggestion) async {
    log("Selected suggestion is a Category");

    try {
      final GetShopSearchDetails shopDetails =
          await ProductRepository().getSearchDetails(
        type: "Shop",
        subCategoryId: suggestion.id,
      );

      setState(() {
        if (shopDetails.shop != null && shopDetails.shop!.isNotEmpty) {
          _searchDetails = shopDetails;
        } else {
          _searchDetails = GetShopSearchDetails(shop: []);
        }
      });

      _searchController.text = suggestion.query ?? '';
      _selectedCategories.clear();
      _selectedCategories.add(suggestion.id);

      sendInquiryApi(
        subCategoryIdList: [suggestion.id.toString()],
        query: suggestion.query ?? '',
      );
    } catch (e) {
      log("Error fetching category details: ${e.toString()}");
    }
  }

  void sendInquiryApi(
      {int? product_id,
      String? query,
      int? sellerId,
      List<String>? subCategoryIdList}) {
    // showProgressDialog();

    String subCategoryId =
        subCategoryIdList != null && subCategoryIdList.isNotEmpty
            ? subCategoryIdList.join(',')
            : '';

    InquiryRepository().sendInquiryApi(
      buyerId: user_id.$.toString(),
      contact: int.parse(user_phone.$),
      email: user_email.$ != null ? user_email.$ : null,
      userCity: userCity,
      userDistrict: userDistrict,
      fullAddress: fullAddress.$,
      userState: userState,
      lat: lat.$,
      long: long.$,
      name: user_name.$,
      prodId: product_id ?? 0,
      productName: query == "" ? null : query,
      subCategoryId: subCategoryId,
      sellerId: "${sellerId}",
      onFailed: () {
        // hideProgressDialog();
      },
      onSuccess: () {
        // hideProgressDialog();
        // Future.delayed(Duration.zero, () {
        //   //Navigator.pop(context);
        // });
      },
    );
  }

  Widget buildPopularSuggestionItem(
      {required String text, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: ListTile(
        dense: true,
        visualDensity: VisualDensity(vertical: -4),
        title: Text(text),
      ),
    );
  }

  Widget buildCategorySuggestionItem(
      {required String text,
      required String categoryIcon,
      required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: ListTile(
        dense: true,
        visualDensity: VisualDensity(vertical: -3),
        leading: Image.network(
          categoryIcon,
          width: 18,
          height: 18,
          fit: BoxFit.cover,
        ),
        title: Text(text, style: TextStyle(fontSize: 18)),
      ),
    );
  }

  Widget buildProductItem({
    required String image,
    required String name,
    required String price,
    required String productIcon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap, // Correctly assign the onTap callback
      child: ListTile(
        //visualDensity: VisualDensity(vertical: -3),
        leading: SizedBox(
          width: 85, // Fixed width to ensure layout stability
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                productIcon,
                width: 18,
                height: 18,
                fit: BoxFit.cover,
              ),
              SizedBox(width: 15),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                child: Image.network(
                  image,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
        title: Text(name),
        subtitle: Text(price, style: TextStyle(color: Colors.red)),
      ),
    );
  }

  Widget buildShopItem({
    required String shopIcon,
    required String logo,
    required String name,
    required String address,
    required VoidCallback onTap, // Use VoidCallback for type safety
  }) {
    return InkWell(
      onTap: onTap, // Correctly assign the onTap callback
      child: ListTile(
        //visualDensity: VisualDensity(vertical: -3),
        leading: SizedBox(
          width: 85, // Fixed width to ensure layout stability
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                shopIcon,
                width: 18,
                height: 18,
                fit: BoxFit.cover,
              ),
              SizedBox(width: 15),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                child: Image.network(
                  logo,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
        ),
        title: Text(name),
        subtitle: Text(address),
      ),
    );
  }

  ListView buildFilterCategoryList() {
    return ListView(
      padding: EdgeInsets.only(top: 16.0, bottom: 16.0),
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      children: <Widget>[
        ..._filterCategoryList
            .map(
              (category) => CheckboxListTile(
                controlAffinity: ListTileControlAffinity.leading,
                dense: true,
                title: Text(category.name),
                value: _selectedCategories.contains(category.id),
                onChanged: (bool? value) {
                  if (value == true) {
                    setState(() {
                      _selectedCategories.clear();
                      _selectedCategories.add(category.id);
                    });
                  } else {
                    setState(() {
                      _selectedCategories.remove(category.id);
                    });
                  }
                },
              ),
            )
            .toList()
      ],
    );
  }

  ListView buildFilterBrandsList() {
    return ListView(
      padding: EdgeInsets.only(top: 16.0, bottom: 16.0),
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      children: <Widget>[
        ..._filterBrandList
            .map(
              (brand) => CheckboxListTile(
                controlAffinity: ListTileControlAffinity.leading,
                dense: true,
                title: Text(brand.name),
                value: _selectedBrands.contains(brand.id),
                onChanged: (bool? value) {
                  if (value == true) {
                    setState(() {
                      _selectedBrands.add(brand.id);
                    });
                  } else {
                    setState(() {
                      _selectedBrands.remove(brand.id);
                    });
                  }
                },
              ),
            )
            .toList()
      ],
    );
  }

  Container buildProductList() {
    return Container(
      child: Expanded(
        child: buildProductScrollableList(),
      ),
    );
  }

  buildProductScrollableList() {
    if (_isProductInitial && _productList.length == 0) {
      return SingleChildScrollView(
          child: ShimmerHelper()
              .buildProductGridShimmer(scontroller: _scrollController));
    } else if (_productList.length > 0) {
      return RefreshIndicator(
        color: Colors.white,
        backgroundColor: MyTheme.accent_color,
        onRefresh: _onProductListRefresh,
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          controller: _productScrollController,
          physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics()),
          child: Column(
            children: [
              // SizedBox(
              //     height:
              //         MediaQuery.of(context).viewPadding.top > 40 ? 200 : 135
              //     //MediaQuery.of(context).viewPadding.top is the statusbar height, with a notch phone it results almost 50, without a notch it shows 24.0.For safety we have checked if its greater than thirty
              //     ),
              // SizedBox(height: 185),
              MasonryGridView.count(
                // 2
                //addAutomaticKeepAlives: true,
                itemCount: _productList.length,
                controller: _scrollController,
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                padding:
                    EdgeInsets.only(top: 10, bottom: 10, left: 18, right: 18),
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  // 3
                  return ProductCard(
                    id: _productList[index].id!,
                    image: _productList[index].thumbnail_image,
                    name: _productList[index].name,
                    main_price: _productList[index].main_price,
                    stroked_price: _productList[index].stroked_price,
                    has_discount: _productList[index].has_discount!,
                    discount: _productList[index].discount,
                    seller: _productList[index].sellerName,
                    sellerAdd: _productList[index].sellerAdd,
                    isAskPrice: _productList[index].isAskPrice,
                    shopDistance: _productList[index].shopDistance,
                  );
                },
              )
            ],
          ),
        ),
      );
    } else if (_totalProductData == 0) {
      return Center(
          child: Text(
              AppLocalizations.of(context)!.common_no_product_is_available));
    } else {
      return Container(); // should never be happening
    }
  }

  Widget categoriesList() {
    print(
        "_searchDetails categoriesList plz come :---- ${_searchDetails?.shop}");
    if (_searchDetails == null ||
        _searchDetails!.shop == null ||
        _searchDetails!.shop!.isEmpty) {
      // return Expanded(
      //   child: SizedBox(
      //     height: MediaQuery.sizeOf(context).height,
      //     child: Center(
      //         child: Text('No search details available',
      //             style: TextStyle(color: Colors.black, fontSize: 20))),
      //   ),
      // );
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              height: 140,
              child: Container(
                clipBehavior: Clip.antiAlias,
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.circular(12)),
                child: _location == null
                    ? Center(
                        child:
                            CircularProgressIndicator()) // Wait until location is loaded
                    : GoogleMap(
                        initialCameraPosition: CameraPosition(
                          target: _location!,
                          zoom: 15,
                        ),
                        markers: {
                          Marker(
                            markerId: MarkerId('static-location'),
                            position: _location!,
                            icon: BitmapDescriptor.defaultMarkerWithHue(
                              BitmapDescriptor.hueRed,
                            ),
                            infoWindow: InfoWindow(title: "Static Address"),
                          )
                        },
                        onMapCreated: (controller) =>
                            mapController = controller,
                      ),
              ),
            ),
          ),
          SizedBox(height: 5.0),
          Padding(
            padding: const EdgeInsets.only(left: 15, right: 15),
            child: Container(
              decoration: BoxDecorations.buildBoxDecoration_1(),
              child: Column(
                children: [
                  Stack(
                    children: [
                      Column(
                        children: [
                          Container(
                            height: 25,
                            decoration: BoxDecoration(
                              color: Colors.green.shade900,
                              borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(6),
                                  topLeft: Radius.circular(6)),
                            ),
                            child: Stack(
                              children: [
                                AnimatedBuilder(
                                  animation: _animation,
                                  builder: (context, child) {
                                    return Positioned(
                                      left: MediaQuery.of(context).size.width *
                                          _animation.value,
                                      top: 3,
                                      child: Text(
                                        'Best ${_searchController.text.toString()} is available',
                                        style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Flexible(
                                  child: Container(
                                margin: EdgeInsets.only(left: 5.0),
                                padding: EdgeInsets.only(
                                    left: 10.0, top: 5.0, bottom: 5.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                            flex: 6,
                                            child: Text(
                                              _searchController.text.toString(),
                                              textAlign: TextAlign.left,
                                              overflow: TextOverflow.ellipsis,
                                              maxLines: 2,
                                              style: TextStyle(
                                                  color: MyTheme.dark_font_grey,
                                                  fontSize: 13,
                                                  height: 1.6,
                                                  fontWeight: FontWeight.bold),
                                            )),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 2.0,
                                    ),
                                    Text(
                                      _searchController.text.toString(),
                                      style: TextStyle(
                                          color: MyTheme.default_keyword_color,
                                          fontWeight: FontWeight.w500),
                                    ),
                                    SizedBox(
                                      height: 5.0,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            RatingBar(
                                                ignoreGestures: true,
                                                initialRating: 0.0,
                                                maxRating: 5,
                                                direction: Axis.horizontal,
                                                itemSize: 15.0,
                                                itemCount: 5,
                                                ratingWidget: RatingWidget(
                                                  full: Icon(
                                                    Icons.star,
                                                    color: Colors.amber,
                                                  ),
                                                  half: Icon(Icons.star_half),
                                                  empty: Icon(Icons.star,
                                                      color: Color.fromRGBO(
                                                          224, 224, 225, 1)),
                                                ),
                                                onRatingUpdate: (newValue) {}),
                                            Row(
                                              children: [
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Icon(
                                                      Icons
                                                          .location_on_outlined,
                                                      size: 16.0,
                                                      color: MyTheme.grey_153,
                                                    ),
                                                    SizedBox(
                                                      width: 2.0,
                                                    ),
                                                    Text(
                                                      "0 km",
                                                      style: TextStyle(
                                                          color:
                                                              MyTheme.grey_153),
                                                    ),
                                                  ],
                                                ),
                                                Text(
                                                  fullAddress.$,
                                                  textAlign: TextAlign.left,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  maxLines: 2,
                                                  style: TextStyle(
                                                      color: MyTheme.grey_153,
                                                      fontSize: 12,
                                                      height: 1.6,
                                                      fontWeight:
                                                          FontWeight.normal),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        // Container(
                                        //   width: 80.0,
                                        //   height: 80,
                                        //   child: ClipRRect(
                                        //     borderRadius: BorderRadius.vertical(
                                        //         top: Radius.circular(16),
                                        //         bottom: Radius.zero),
                                        //     child: Image.asset(
                                        //       'assets/app_logo.png',
                                        //       fit: BoxFit.contain,
                                        //     ),
                                        //   ),
                                        // ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        IconActionItem(
                                          imagePath: 'assets/call.png',
                                          label: 'Call',
                                          onTap: () async {
                                            final call =
                                                Uri.parse('tel: +919988822888');
                                            if (await canLaunchUrl(call)) {
                                              launchUrl(call);
                                            } else {
                                              throw 'Could not launch $call';
                                            }
                                          },
                                        ),
                                        IconActionItem(
                                          icon: Icons.directions,
                                          label: 'Direction',
                                          onTap: () {
                                            launchGoogleMaps(lat, long, '--');
                                          },
                                        ),
                                        IconActionItem(
                                          imagePath: 'assets/share1.png',
                                          label: 'Share',
                                          onTap: () {
                                            share(
                                              "https://bestmart.in",
                                              shopName: _searchController.text
                                                  .toString(),
                                              address: fullAddress.$,
                                              contact: '+919988822888',
                                            );
                                          },
                                        ),
                                        IconActionItem(
                                          imagePath: 'assets/send.png',
                                          label: 'Send Inquiry',
                                          onTap: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    SendInquiryShop(
                                                  shopName: _searchController
                                                      .text
                                                      .toString(),
                                                  sellerId: '',
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                        IconActionItem(
                                          imagePath: 'assets/chat1.png',
                                          label: 'Chat',
                                          onTap: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) => ChatView(
                                                  peerId: '',
                                                  name: _searchController.text
                                                      .toString(),
                                                  peerAvatar: '',
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 10.0,
                                    ),
                                  ],
                                ),
                              )),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // Padding(
                                  //   padding: const EdgeInsets.only(
                                  //       bottom: 5.0, top: 5.0),
                                  //   child: InkWell(
                                  //     onTap: () async {
                                  //       final call =
                                  //           Uri.parse('tel: +919988822888');
                                  //       if (await canLaunchUrl(call)) {
                                  //         launchUrl(call);
                                  //       } else {
                                  //         throw 'Could not launch $call';
                                  //       }
                                  //     },
                                  //     child: Container(
                                  //       height: 26.0,
                                  //       margin: EdgeInsets.symmetric(
                                  //           horizontal: 2.0),
                                  //       padding: EdgeInsets.symmetric(
                                  //           horizontal: 18.0),
                                  //       decoration: BoxDecoration(
                                  //         borderRadius:
                                  //             BorderRadius.circular(5.0),
                                  //         color: Colors.green.shade900,
                                  //       ),
                                  //       child: Center(
                                  //         child: Text(
                                  //           AppLocalizations.of(context)!
                                  //               .call_now,
                                  //           style: TextStyle(
                                  //               color: Colors.white,
                                  //               fontSize: 10,
                                  //               fontWeight: FontWeight.normal),
                                  //         ),
                                  //       ),
                                  //     ),
                                  //   ),
                                  // ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      Align(
                        alignment: Alignment.topLeft,
                        child: Container(
                          height: 50.0,
                          width: 50.0,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(6.0)),
                              image: DecorationImage(
                                  image: AssetImage("assets/img_offer.png"))),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    final shopList = _searchDetails!.shop!;

    return shopList.isEmpty
        ? Expanded(
            child: SizedBox(
              height: MediaQuery.sizeOf(context).height,
              child: Center(
                  child: Text(
                "Data not found",
                style: TextStyle(color: Colors.black, fontSize: 20),
              )),
            ),
          )
        : Expanded(
            child: SingleChildScrollView(
              child: ListView.separated(
                  shrinkWrap: true,
                  // Use shrinkWrap to wrap content height
                  physics: NeverScrollableScrollPhysics(),
                  // Disable ListView scrolling
                  itemCount: shopList.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    final shopDetails = shopList[index];
                    return Container(
                      margin: EdgeInsets.only(left: 15, right: 15),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 0.1),
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.08),
                            blurRadius: 20,
                            spreadRadius: 0.0,
                            offset: Offset(0.0, 10.0),
                          )
                        ],
                      ),
                      child: Column(
                        children: [
                          Stack(
                            children: [
                              InkWell(
                                onTap: () {
                                  Navigator.push(context,
                                      MaterialPageRoute(builder: (context) {
                                    return NewSellerDetails(
                                      selectedShop: shopDetails,
                                    );
                                  })).then((_) => _searchController.clear());
                                },
                                child: Column(
                                  children: [
                                    if (shopDetails.todayOffer != null &&
                                        shopDetails.todayOffer!.isNotEmpty)
                                      Container(
                                        height: 25,
                                        decoration: BoxDecoration(
                                          color: Colors.green.shade900,
                                          // color: MyTheme.accent_color.withOpacity(0.9),
                                          borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(6),
                                              topLeft: Radius.circular(6)),
                                        ),
                                        child: Stack(
                                          children: [
                                            AnimatedBuilder(
                                              animation: _animation,
                                              builder: (context, child) {
                                                return Positioned(
                                                  left: MediaQuery.of(context)
                                                          .size
                                                          .width *
                                                      _animation.value,
                                                  top: 3,
                                                  child: Text(
                                                    shopDetails.todayOffer ??
                                                        'Special offer',
                                                    style: TextStyle(
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: Colors.white),
                                                  ),
                                                );
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    SizedBox(height: 10),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Container(
                                          padding: EdgeInsets.only(left: 8),
                                          width: 100.0,
                                          height: 80,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10)),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            child: FadeInImage.assetNetwork(
                                              placeholder:
                                                  'assets/placeholder.png',
                                              image: shopDetails.shopLogo ??
                                                  'https://bestmart.in/public/uploads/all/0IGMOKZpYvDKZJ2rx6FcNJuoPK4ghNNOfIQ3Qc8s.jpg',
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 10),
                                        Flexible(
                                          child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Flexible(
                                                      flex: 6,
                                                      child: Text(
                                                        shopDetails.query ??
                                                            'tools',
                                                        textAlign:
                                                            TextAlign.left,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        maxLines: 2,
                                                        style: TextStyle(
                                                            color: MyTheme
                                                                .dark_font_grey,
                                                            fontSize: 13,
                                                            height: 1.6,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                      )),
                                                  SizedBox(width: 4),
                                                  if (shopDetails.sponsored ==
                                                      "yes")
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              right: 5),
                                                      child: Row(
                                                        children: [
                                                          Icon(
                                                            Icons.verified,
                                                            color: MyTheme
                                                                .accent_color,
                                                            size: 18,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  // Spacer(),
                                                ],
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    "${shopDetails.subCategoryName?.join(', ') ?? 'sri sai techno engineers'}",
                                                    style: TextStyle(
                                                        color: MyTheme
                                                            .default_keyword_color,
                                                        fontWeight:
                                                            FontWeight.w500),
                                                  ),
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Icon(
                                                        Icons
                                                            .location_on_outlined,
                                                        size: 16.0,
                                                        color: MyTheme.grey_153,
                                                      ),
                                                      SizedBox(
                                                        width: 2.0,
                                                      ),
                                                      Text(
                                                        shopDetails
                                                                .shopDistance ??
                                                            '8.784 km',
                                                        style: TextStyle(
                                                            color: MyTheme
                                                                .grey_153),
                                                      ),
                                                      SizedBox(
                                                        width: 10.0,
                                                      )
                                                    ],
                                                  )
                                                ],
                                              ),
                                              SizedBox(height: 5.0),
                                              RatingBar(
                                                ignoreGestures: true,
                                                initialRating: double.parse(
                                                    "${shopDetails.shopRating ?? 0}"),
                                                maxRating: 5,
                                                direction: Axis.horizontal,
                                                itemSize: 15.0,
                                                itemCount: 5,
                                                ratingWidget: RatingWidget(
                                                  full: Icon(Icons.star,
                                                      color: Colors.amber),
                                                  half: Icon(Icons.star_half),
                                                  empty: Icon(Icons.star,
                                                      color: Color.fromRGBO(
                                                          224, 224, 225, 1)),
                                                ),
                                                onRatingUpdate: (newValue) {},
                                              ),
                                              Text(
                                                shopDetails.shopAddress ??
                                                    'Hyderabad, Telangana 500042, India',
                                                textAlign: TextAlign.left,
                                                overflow: TextOverflow.ellipsis,
                                                maxLines: 2,
                                                style: TextStyle(
                                                    color: MyTheme.grey_153,
                                                    fontSize: 12,
                                                    height: 1.6,
                                                    fontWeight:
                                                        FontWeight.normal),
                                              ),
                                              SizedBox(height: 10.0),
                                              // Row(
                                              //   crossAxisAlignment:
                                              //       CrossAxisAlignment.end,
                                              //   children: [
                                              //     Expanded(
                                              //       child: InkWell(
                                              //         onTap: () {
                                              //           if (shopDetails !=
                                              //               null) {
                                              //             Navigator.push(
                                              //               context,
                                              //               MaterialPageRoute(
                                              //                 builder:
                                              //                     (context) =>
                                              //                         SendInquiry(
                                              //                   subcategoryId:
                                              //                       shopDetails
                                              //                           .subCategoryId,
                                              //                   productName:
                                              //                       shopDetails
                                              //                           .subCategoryName
                                              //                           ?.first,
                                              //                   sellerId: shopDetails
                                              //                       .sellerId
                                              //                       .toString(),
                                              //                 ),
                                              //               ),
                                              //             );
                                              //           }
                                              //         },
                                              //         child: Container(
                                              //           margin: EdgeInsets
                                              //               .symmetric(
                                              //                   horizontal:
                                              //                       2.0),
                                              //           padding: EdgeInsets
                                              //               .symmetric(
                                              //                   horizontal:
                                              //                       10.0),
                                              //           decoration:
                                              //               BoxDecoration(
                                              //             borderRadius:
                                              //                 BorderRadius
                                              //                     .circular(
                                              //                         5.0),
                                              //             color: MyTheme
                                              //                 .accent_color,
                                              //             boxShadow: [
                                              //               BoxShadow(
                                              //                 color: MyTheme
                                              //                     .accent_color_shadow,
                                              //                 blurRadius: 20,
                                              //                 spreadRadius:
                                              //                     0.0,
                                              //                 offset: Offset(
                                              //                     0.0,
                                              //                     10.0), // shadow direction: bottom right
                                              //               )
                                              //             ],
                                              //           ),
                                              //           height: 30.0,
                                              //           child: Center(
                                              //             child: Text(
                                              //               AppLocalizations.of(
                                              //                       context)!
                                              //                   .product_details_screen_button_add_to_cart,
                                              //               maxLines: 1,
                                              //               overflow:
                                              //                   TextOverflow
                                              //                       .ellipsis,
                                              //               style: TextStyle(
                                              //                   color: Colors
                                              //                       .white,
                                              //                   fontSize: 10,
                                              //                   fontWeight:
                                              //                       FontWeight
                                              //                           .normal),
                                              //             ),
                                              //           ),
                                              //         ),
                                              //       ),
                                              //     ),
                                              //     SizedBox(width: 3),
                                              //     Expanded(
                                              //       child: InkWell(
                                              //         onTap: () {
                                              //           onPressCategoriesContactSeller(
                                              //               context,
                                              //               shopDetails);
                                              //         },
                                              //         child: Container(
                                              //           height: 30.0,
                                              //           margin: EdgeInsets
                                              //               .symmetric(
                                              //                   horizontal:
                                              //                       2.0),
                                              //           padding: EdgeInsets
                                              //               .symmetric(
                                              //                   horizontal:
                                              //                       10.0),
                                              //           decoration:
                                              //               BoxDecoration(
                                              //             borderRadius:
                                              //                 BorderRadius
                                              //                     .circular(
                                              //                         5.0),
                                              //             color:
                                              //                 MyTheme.golden,
                                              //             boxShadow: [
                                              //               BoxShadow(
                                              //                 color: MyTheme
                                              //                     .golden_shadow,
                                              //                 blurRadius: 20,
                                              //                 spreadRadius:
                                              //                     0.0,
                                              //                 offset: Offset(
                                              //                     0.0,
                                              //                     10.0), // shadow direction: bottom right
                                              //               )
                                              //             ],
                                              //           ),
                                              //           child: Center(
                                              //             child: Text(
                                              //               AppLocalizations.of(
                                              //                       context)!
                                              //                   .product_details_screen_button_buy_now,
                                              //               maxLines: 1,
                                              //               overflow:
                                              //                   TextOverflow
                                              //                       .ellipsis,
                                              //               style: TextStyle(
                                              //                   color: Colors
                                              //                       .white,
                                              //                   fontSize: 10,
                                              //                   fontWeight:
                                              //                       FontWeight
                                              //                           .normal),
                                              //             ),
                                              //           ),
                                              //         ),
                                              //       ),
                                              //     ),
                                              //     SizedBox(width: 6),
                                              //   ],
                                              // ),
                                              SizedBox(height: 10.0),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                    Container(
                                      padding: const EdgeInsets.only(
                                          left: 8, right: 8, bottom: 8),
                                      decoration: BoxDecoration(
                                          // color: Color(0xFFF8F8F8),
                                          borderRadius: BorderRadius.only(
                                              bottomRight: Radius.circular(8),
                                              bottomLeft: Radius.circular(8))),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          IconActionItem(
                                            imagePath: 'assets/call.png',
                                            label: 'Call',
                                            onTap: () async {
                                              final call = Uri.parse(
                                                  'tel:${shopDetails.phone ?? ''}');
                                              if (await canLaunchUrl(call)) {
                                                launchUrl(call);
                                              } else {
                                                throw 'Could not launch $call';
                                              }
                                            },
                                          ),
                                          IconActionItem(
                                            icon: Icons.directions,
                                            label: 'Direction',
                                            onTap: () {
                                              launchGoogleMaps(
                                                  lat,
                                                  long,
                                                  shopDetails.shopAddress ??
                                                      '--');
                                            },
                                          ),
                                          IconActionItem(
                                            imagePath: 'assets/share1.png',
                                            label: 'Share',
                                            onTap: () {
                                              share(
                                                "https://bestmart.in",
                                                shopName: shopDetails.shopName,
                                                address:
                                                    shopDetails.shopAddress,
                                                contact: shopDetails.phone,
                                              );
                                            },
                                          ),
                                          IconActionItem(
                                            imagePath: 'assets/send.png',
                                            label: 'Send Inquiry',
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      SendInquiryShop(
                                                    shopName:
                                                        shopDetails.shopName ??
                                                            '',
                                                    sellerId: shopDetails
                                                        .sellerId
                                                        .toString(),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                          IconActionItem(
                                            imagePath: 'assets/chat1.png',
                                            label: 'Chat',
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      ChatView(
                                                    peerId: shopDetails.sellerId
                                                        .toString(),
                                                    name:
                                                        shopDetails.shopName ??
                                                            '',
                                                    peerAvatar:
                                                        shopDetails.shopLogo ??
                                                            '',
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (shopDetails.todayOffer != null &&
                                  shopDetails.todayOffer!.isNotEmpty)
                                Align(
                                  alignment: Alignment.topLeft,
                                  child: Container(
                                    height: 50.0,
                                    width: 50.0,
                                    // padding: EdgeInsets.only(top: 5.0, left: 5.0),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(6.0)),
                                      image: DecorationImage(
                                        image:
                                            AssetImage("assets/img_offer.png"),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => SizedBox(height: 10)),
            ),
          );
  }

  Widget searchListShow() {
    final searchQuery = _searchController.text.toLowerCase();

    // Scoring function to prioritize matches
    int _matchScore(dynamic item) {
      final query = item is String ? item : item.query ?? '';
      final queryLower = query.toLowerCase();

      if (queryLower == searchQuery) return 3; // Exact match
      if (queryLower.startsWith(searchQuery)) return 2; // Starts with
      if (queryLower.contains(searchQuery)) return 1; // Contains
      return 0;
    }

    final categories = _suggestions.whereType<Category>().toList()
      ..sort((a, b) => _matchScore(b).compareTo(_matchScore(a)));

    final subcategories = _suggestions.whereType<Category>().toList()
      ..sort((a, b) => _matchScore(b).compareTo(_matchScore(a)));

    final shops = _suggestions.whereType<Shop>().toList()
      ..sort((a, b) => _matchScore(b).compareTo(_matchScore(a)));

    final products = _suggestions.whereType<ProductSearch>().toList()
      ..sort((a, b) => _matchScore(b).compareTo(_matchScore(a)));

    final popularSuggestions = _suggestions
        .whereType<PopularSuggestion>()
        .toList()
      ..sort((a, b) => _matchScore(b).compareTo(_matchScore(a)));

    // Group suggestions by type with exact matches first
    final List<dynamic> groupedSuggestions = [];

    // Add Products with header (if any)
    // if (products.isNotEmpty) {
    //   groupedSuggestions.add('PRODUCTS');
    //   groupedSuggestions.addAll(products);
    // }

    // Add Categories with header (if any)
    if (categories.isNotEmpty) {
      groupedSuggestions.add('CATEGORIES');
      groupedSuggestions.addAll(categories);
    }

    // Add Shops with header (if any)
    if (shops.isNotEmpty) {
      groupedSuggestions.add('SELLERS');
      groupedSuggestions.addAll(shops);
    }

    // Add Popular suggestions with header (if any)
    if (popularSuggestions.isNotEmpty) {
      groupedSuggestions.add('POPULAR');
      groupedSuggestions.addAll(popularSuggestions);
    }

    return groupedSuggestions.isNotEmpty
        ? Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 15, right: 15, top: 5),
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: groupedSuggestions.length,
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        final item = groupedSuggestions[index];
                        // [Rest of your existing itemBuilder code remains exactly the same]
                        if (item is String) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 0.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: MyTheme.accent_color,
                                  ),
                                ),
                                Container(
                                  height: 1,
                                  color: MyTheme.medium_grey.withOpacity(0.5),
                                ),
                              ],
                            ),
                          );
                        } else if (item is Category) {
                          return buildCategorySuggestionItem(
                            text: item.query ?? '',
                            categoryIcon: item.categoryIcon ?? '',
                            onTap: () {
                              widget.isSearchShow = false;
                              _searchController.text = item.query ?? '';
                              handleCategorySelection(item);
                            },
                          );
                        } else if (item is Shop) {
                          return buildShopItem(
                            shopIcon: item.shopIcon ?? '',
                            logo: item.logo ?? '',
                            name: item.query ?? '',
                            address: item.address ?? '',
                            onTap: () {
                              widget.isSearchShow = false;
                              _searchController.text = item.query ?? '';
                              handleShopSelection(item);
                            },
                          );
                        } else if (item is ProductSearch) {
                          return buildProductItem(
                            image: item.image ?? '',
                            name: item.query ?? '',
                            price: item.price ?? '',
                            productIcon: item.productIcon ?? '',
                            onTap: () {
                              widget.isSearchShow = false;
                              _searchController.text = item.query ?? '';
                              handleProductSelection(item);
                            },
                          );
                        } else if (item is PopularSuggestion) {
                          return buildPopularSuggestionItem(
                            text: item.query ?? '',
                            onTap: () {
                              _searchController.text = item.query ?? '';
                              widget.isSearchShow = false;
                            },
                          );
                        } else {
                          return SizedBox();
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          )
        : Expanded(
            child: SizedBox(
              height: MediaQuery.sizeOf(context).height,
              child: Center(
                child: Text(
                  AppLocalizations.of(context)!
                      .filter_screen_no_suggestion_available,
                ),
              ),
            ),
          );
  }

  buildBestSellersList() {
    // Override the method to handle the back button press
    Future<bool> _onWillPop() async {
      Navigator.pushAndRemoveUntil(
        context,
        CupertinoPageRoute(builder: (context) => Home()),
        (Route<dynamic> route) => false,
      );
      return false; // Prevents the app from closing
    }

    return _dataNotFound
        ? Expanded(
            child: Center(
              child: Text("Data not found",
                  style: TextStyle(color: Colors.black, fontSize: 20)),
            ),
          )
        : WillPopScope(
            onWillPop: () async => false,
            child: Expanded(
              child: Container(
                  child: Column(
                children: [
                  _selectedShop != null || _selectedProductData != null
                      ? Column(
                          children: [
                            SizedBox(height: 5.0),
                            Container(
                              margin:
                                  EdgeInsets.only(top: 10, left: 15, right: 15),
                              decoration: BoxDecorations.buildBoxDecoration_1(),
                              child: Stack(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      if (_selectedShop?.id == null) {
                                        Navigator.push(context,
                                            MaterialPageRoute(
                                                builder: (context) {
                                          return ProductDetails(
                                              id: _selectedProductData?.id);
                                        })).then(
                                            (_) => _searchController.clear());
                                      } else {
                                        print("......Option..2.....");
                                        Navigator.push(context,
                                            MaterialPageRoute(
                                                builder: (context) {
                                          return NewSellerDetails(
                                            selectedShop: _selectedShop,
                                          );
                                        })).then(
                                            (_) => _searchController.clear());
                                      }
                                    },
                                    child: Stack(
                                      children: [
                                        Column(
                                          children: [
                                            if (_selectedShop?.todayOffer !=
                                                null)
                                              Container(
                                                height: 25,
                                                decoration: BoxDecoration(
                                                  color: Colors.green.shade900,
                                                  borderRadius:
                                                      BorderRadius.only(
                                                          topRight: Radius
                                                              .circular(6),
                                                          topLeft:
                                                              Radius.circular(
                                                                  6)),
                                                ),
                                                child: Stack(
                                                  children: [
                                                    AnimatedBuilder(
                                                      animation: _animation,
                                                      builder:
                                                          (context, child) {
                                                        return Positioned(
                                                          left: MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .width *
                                                              _animation.value,
                                                          top: 3,
                                                          child: Text(
                                                            _selectedShop
                                                                    ?.todayOffer ??
                                                                "Special offer",
                                                            style: TextStyle(
                                                                fontSize: 13,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                color: Colors
                                                                    .white),
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            Container(
                                              margin:
                                                  EdgeInsets.only(left: 5.0),
                                              padding: EdgeInsets.only(
                                                  left: 10.0,
                                                  top: 5.0,
                                                  bottom: 5.0),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Flexible(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Text(
                                                                  _selectedShop ==
                                                                          null
                                                                      ? _selectedProductData
                                                                              ?.query ??
                                                                          'tools'
                                                                      : _selectedShop
                                                                              ?.query ??
                                                                          'tools',
                                                                  textAlign:
                                                                      TextAlign
                                                                          .left,
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                  maxLines: 2,
                                                                  style: TextStyle(
                                                                      color: MyTheme
                                                                          .dark_font_grey,
                                                                      fontSize:
                                                                          13,
                                                                      height:
                                                                          1.6,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold),
                                                                ),
                                                                Row(
                                                                  mainAxisSize:
                                                                      MainAxisSize
                                                                          .min,
                                                                  children: [
                                                                    Icon(
                                                                      Icons
                                                                          .location_on_outlined,
                                                                      size:
                                                                          16.0,
                                                                      color: MyTheme
                                                                          .grey_153,
                                                                    ),
                                                                    SizedBox(
                                                                      width:
                                                                          2.0,
                                                                    ),
                                                                    Text(
                                                                      _selectedShop == null
                                                                          ? _selectedProductData?.distance ??
                                                                              '8.784 km'
                                                                          : _selectedShop?.shopDistance ??
                                                                              '8.784 km',
                                                                      style: TextStyle(
                                                                          color:
                                                                              MyTheme.grey_153),
                                                                    ),
                                                                    SizedBox(
                                                                      width:
                                                                          10.0,
                                                                    )
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                            SizedBox(
                                                              height: 2.0,
                                                            ),
                                                            _selectedShop ==
                                                                    null
                                                                ? SizedBox()
                                                                : Text(
                                                                    _selectedShop
                                                                            ?.subCategoryName
                                                                            ?.first ??
                                                                        '',
                                                                    style: TextStyle(
                                                                        color: MyTheme
                                                                            .default_keyword_color,
                                                                        fontWeight:
                                                                            FontWeight.w500),
                                                                  ),
                                                            SizedBox(
                                                              height: 5.0,
                                                            ),
                                                            Row(
                                                              children: [
                                                                RatingBar(
                                                                  ignoreGestures:
                                                                      true,
                                                                  initialRating:
                                                                      double.parse(_selectedShop ==
                                                                              null
                                                                          ? "${_selectedProductData?.rating ?? 0}"
                                                                          : "${_selectedShop?.shopRating ?? 0}"),
                                                                  maxRating: 5,
                                                                  direction: Axis
                                                                      .horizontal,
                                                                  itemSize:
                                                                      15.0,
                                                                  itemCount: 5,
                                                                  ratingWidget:
                                                                      RatingWidget(
                                                                    full: Icon(
                                                                      Icons
                                                                          .star,
                                                                      color: Colors
                                                                          .amber,
                                                                    ),
                                                                    half: Icon(Icons
                                                                        .star_half),
                                                                    empty: Icon(
                                                                        Icons
                                                                            .star,
                                                                        color: Color.fromRGBO(
                                                                            224,
                                                                            224,
                                                                            225,
                                                                            1)),
                                                                  ),
                                                                  onRatingUpdate:
                                                                      (newValue) {},
                                                                ),
                                                                Text(
                                                                    "  (${_selectedShop?.reviewsCount ?? 0} Reviews)"),
                                                              ],
                                                            ),
                                                            Text(
                                                              _selectedShop ==
                                                                      null
                                                                  ? _selectedProductData
                                                                          ?.sellerAddress ??
                                                                      'Hyderabad, Telangana 500042, India'
                                                                  : _selectedShop
                                                                          ?.shopAddress ??
                                                                      'Hyderabad, Telangana 500042, India',
                                                              textAlign:
                                                                  TextAlign
                                                                      .left,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                              maxLines: 2,
                                                              style: TextStyle(
                                                                  color: MyTheme
                                                                      .grey_153,
                                                                  fontSize: 12,
                                                                  height: 1.6,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Container(
                                                          width: 100.0,
                                                          height: 80,
                                                          child: ClipRRect(
                                                              borderRadius: BorderRadius.vertical(
                                                                  top: Radius
                                                                      .circular(
                                                                          16),
                                                                  bottom: Radius
                                                                      .zero),
                                                              child: FadeInImage
                                                                  .assetNetwork(
                                                                placeholder:
                                                                    'assets/placeholder.png',
                                                                image: _selectedShop ==
                                                                        null
                                                                    ? _selectedProductData
                                                                            ?.image ??
                                                                        'https://bestmart.in/public/uploads/all/0IGMOKZpYvDKZJ2rx6FcNJuoPK4ghNNOfIQ3Qc8s.jpg'
                                                                    : _selectedShop
                                                                            ?.shopLogo ??
                                                                        'https://bestmart.in/public/uploads/all/0IGMOKZpYvDKZJ2rx6FcNJuoPK4ghNNOfIQ3Qc8s.jpg',
                                                                fit: BoxFit
                                                                    .contain,
                                                              ))),
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    height: 10.0,
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            right: 12),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        IconActionItem(
                                                          imagePath:
                                                              'assets/call.png',
                                                          label: 'Call',
                                                          onTap: () async {
                                                            final call = Uri.parse(
                                                                'tel:${_selectedShop == null ? _selectedProductData?.sellerPhone ?? '' : _selectedShop?.phone ?? ''}');
                                                            if (await canLaunchUrl(
                                                                call)) {
                                                              launchUrl(call);
                                                            } else {
                                                              throw 'Could not launch $call';
                                                            }
                                                          },
                                                        ),
                                                        IconActionItem(
                                                          icon:
                                                              Icons.directions,
                                                          label: 'Direction',
                                                          onTap: () {
                                                            launchGoogleMaps(
                                                                lat,
                                                                long,
                                                                _selectedShop == null
                                                                    ? _selectedProductData
                                                                            ?.sellerAddress ??
                                                                        '--'
                                                                    : _selectedShop
                                                                            ?.shopAddress ??
                                                                        '--');
                                                          },
                                                        ),
                                                        IconActionItem(
                                                          imagePath:
                                                              'assets/share1.png',
                                                          label: 'Share',
                                                          onTap: () {
                                                            share(
                                                              "https://bestmart.in",
                                                              shopName: _selectedShop ==
                                                                      null
                                                                  ? _selectedProductData
                                                                          ?.query ??
                                                                      ''
                                                                  : _selectedShop
                                                                          ?.shopName ??
                                                                      '',
                                                              address: _selectedShop ==
                                                                      null
                                                                  ? _selectedProductData
                                                                          ?.sellerAddress ??
                                                                      ''
                                                                  : _selectedShop
                                                                          ?.shopAddress ??
                                                                      '',
                                                              contact: _selectedShop ==
                                                                      null
                                                                  ? _selectedProductData
                                                                          ?.sellerPhone ??
                                                                      ''
                                                                  : _selectedShop
                                                                          ?.phone ??
                                                                      '',
                                                            );
                                                          },
                                                        ),
                                                        IconActionItem(
                                                          imagePath:
                                                              'assets/send.png',
                                                          label: 'Send Inquiry',
                                                          onTap: () {
                                                            onPressSendInquiry(
                                                                context,
                                                                _selectedShop ==
                                                                        null
                                                                    ? _selectedProductData
                                                                            ?.query ??
                                                                        ''
                                                                    : _selectedShop
                                                                            ?.query ??
                                                                        '',
                                                                _selectedShop ==
                                                                        null
                                                                    ? _selectedProductData
                                                                            ?.id ??
                                                                        0
                                                                    : _selectedShop
                                                                            ?.id ??
                                                                        0);
                                                          },
                                                        ),
                                                        IconActionItem(
                                                          imagePath:
                                                              'assets/chat1.png',
                                                          label: 'Chat',
                                                          onTap: () {
                                                            print(
                                                                "1212212112121212");

                                                            Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                builder:
                                                                    (context) =>
                                                                        ChatView(
                                                                  peerId: _selectedShop
                                                                          ?.sellerId
                                                                          ?.toString() ??
                                                                      '',
                                                                  name: _selectedShop
                                                                          ?.shopName ??
                                                                      '',
                                                                  peerAvatar:
                                                                      _selectedShop
                                                                              ?.shopLogo ??
                                                                          '',
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        if (_selectedShop?.todayOffer != null)
                                          Align(
                                            alignment: Alignment.topLeft,
                                            child: Container(
                                              height: 50.0,
                                              width: 50.0,
                                              // padding: EdgeInsets.only(top: 5.0, left: 5.0),
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.only(
                                                          topLeft:
                                                              Radius.circular(
                                                                  10.0)),
                                                  image: DecorationImage(
                                                      image: AssetImage(
                                                          "assets/img_offer.png"))),
                                            ),
                                          ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        )
                      : Center(
                          child: Text("Data not found",
                              style: TextStyle(
                                  color: Colors.black, fontSize: 20))),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.08),
                          blurRadius: 20,
                          spreadRadius: 0.0,
                          offset: Offset(
                              0.0, 10.0), // shadow direction: bottom right
                        )
                      ],
                    ),
                    margin: EdgeInsets.only(top: 10, left: 15, right: 15),
                    width: double.infinity,
                    padding: EdgeInsets.only(
                        top: 10, bottom: 10, left: 15, right: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Related Details',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        Container(
                          height: 1.5,
                          color: Colors.black54,
                        )
                      ],
                    ),
                  ),
                  productRelatedDetails.isNotEmpty
                      ? productListWidget(productRelatedDetails)
                      : Expanded(
                          child: shopRelatedDetails.isEmpty
                              ? Center(
                                  child: Text("Data not found",
                                      style: TextStyle(
                                          color: Colors.black, fontSize: 20)))
                              : SingleChildScrollView(
                                  child: ListView.separated(
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemCount: shopRelatedDetails.length,
                                    itemBuilder: (context, index) {
                                      final shopDetails =
                                          shopRelatedDetails[index];
                                      return Container(
                                        margin: EdgeInsets.only(
                                            left: 15, right: 15),
                                        decoration: BoxDecorations
                                            .buildBoxDecoration_1(),
                                        child: Stack(
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                Navigator.push(context,
                                                    MaterialPageRoute(
                                                  builder: (context) {
                                                    return NewSellerDetails(
                                                        selectedShop:
                                                            shopDetails);
                                                  },
                                                )).then((_) =>
                                                    _searchController.clear());
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: Column(
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Container(
                                                              width: 100.0,
                                                              height: 80,
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .vertical(
                                                                  top: Radius
                                                                      .circular(
                                                                          16),
                                                                  bottom: Radius
                                                                      .zero,
                                                                ),
                                                                child: FadeInImage
                                                                    .assetNetwork(
                                                                  placeholder:
                                                                      'assets/placeholder.png',
                                                                  image: shopDetails
                                                                          .shopLogo ??
                                                                      'https://bestmart.in/public/uploads/all/0IGMOKZpYvDKZJ2rx6FcNJuoPK4ghNNOfIQ3Qc8s.jpg',
                                                                  fit: BoxFit
                                                                      .contain,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Flexible(
                                                          child: Column(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .start,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  Flexible(
                                                                    flex: 6,
                                                                    child: Text(
                                                                      shopDetails
                                                                              .query ??
                                                                          'tools',
                                                                      textAlign:
                                                                          TextAlign
                                                                              .left,
                                                                      overflow:
                                                                          TextOverflow
                                                                              .ellipsis,
                                                                      maxLines:
                                                                          2,
                                                                      style:
                                                                          TextStyle(
                                                                        color: MyTheme
                                                                            .dark_font_grey,
                                                                        fontSize:
                                                                            13,
                                                                        height:
                                                                            1.6,
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Spacer(),
                                                                  Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .min,
                                                                    children: [
                                                                      Icon(
                                                                          Icons
                                                                              .location_on_outlined,
                                                                          size:
                                                                              16.0,
                                                                          color:
                                                                              MyTheme.grey_153),
                                                                      SizedBox(
                                                                          width:
                                                                              2.0),
                                                                      Text(
                                                                        shopDetails.shopDistance ??
                                                                            '8.784 km',
                                                                        style: TextStyle(
                                                                            color:
                                                                                MyTheme.grey_153),
                                                                      ),
                                                                      SizedBox(
                                                                          width:
                                                                              10.0),
                                                                    ],
                                                                  ),
                                                                ],
                                                              ),
                                                              SizedBox(
                                                                  height: 2.0),
                                                              Text(
                                                                "${AppLocalizations.of(context)?.seller_colon} ${shopDetails.subCategoryName?.join(', ') ?? 'sri sai techno engineers'}",
                                                                style:
                                                                    TextStyle(
                                                                  color: MyTheme
                                                                      .default_keyword_color,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                  height: 5.0),
                                                              RatingBar(
                                                                ignoreGestures:
                                                                    true,
                                                                initialRating:
                                                                    double.parse(
                                                                        "${shopDetails.shopRating ?? 0}"),
                                                                maxRating: 5,
                                                                direction: Axis
                                                                    .horizontal,
                                                                itemSize: 15.0,
                                                                itemCount: 5,
                                                                ratingWidget:
                                                                    RatingWidget(
                                                                  full: Icon(
                                                                      Icons
                                                                          .star,
                                                                      color: Colors
                                                                          .amber),
                                                                  half: Icon(Icons
                                                                      .star_half),
                                                                  empty: Icon(
                                                                      Icons
                                                                          .star,
                                                                      color: Color.fromRGBO(
                                                                          224,
                                                                          224,
                                                                          225,
                                                                          1)),
                                                                ),
                                                                onRatingUpdate:
                                                                    (newValue) {},
                                                              ),
                                                              Text(
                                                                shopDetails
                                                                        .shopAddress ??
                                                                    'Hyderabad, Telangana 500042, India',
                                                                textAlign:
                                                                    TextAlign
                                                                        .left,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                maxLines: 2,
                                                                style:
                                                                    TextStyle(
                                                                  color: MyTheme
                                                                      .grey_153,
                                                                  fontSize: 12,
                                                                  height: 1.6,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(height: 20),
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        IconActionItem(
                                                          imagePath:
                                                              'assets/call.png',
                                                          label: 'Call',
                                                          onTap: () async {
                                                            final call = Uri.parse(
                                                                'tel:${shopDetails.phone ?? ''}');
                                                            if (await canLaunchUrl(
                                                                call)) {
                                                              launchUrl(call);
                                                            } else {
                                                              throw 'Could not launch $call';
                                                            }
                                                          },
                                                        ),
                                                        IconActionItem(
                                                          icon:
                                                              Icons.directions,
                                                          label: 'Direction',
                                                          onTap: () {
                                                            launchGoogleMaps(
                                                                lat,
                                                                long,
                                                                '--');
                                                          },
                                                        ),
                                                        IconActionItem(
                                                          imagePath:
                                                              'assets/share1.png',
                                                          label: 'Share',
                                                          onTap: () {
                                                            share(
                                                              "https://bestmart.in",
                                                            );
                                                          },
                                                        ),
                                                        IconActionItem(
                                                          imagePath:
                                                              'assets/send.png',
                                                          label: 'Send Inquiry',
                                                          onTap: () {
                                                            Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                builder:
                                                                    (context) =>
                                                                        SendInquiryShop(
                                                                  shopName:
                                                                      shopDetails
                                                                          .shopName,
                                                                  sellerId: shopDetails
                                                                      .sellerId
                                                                      .toString(),
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                        ),
                                                        IconActionItem(
                                                          imagePath:
                                                              'assets/chat1.png',
                                                          label: 'Chat',
                                                          onTap: () {
                                                            Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                builder:
                                                                    (context) =>
                                                                        ChatView(
                                                                  peerId: shopDetails
                                                                          .id
                                                                          ?.toString() ??
                                                                      '',
                                                                  name: shopDetails
                                                                          .shopName ??
                                                                      '',
                                                                  peerAvatar:
                                                                      shopDetails
                                                                              .shopLogo ??
                                                                          '',
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                    separatorBuilder: (context, index) =>
                                        SizedBox(height: 10),
                                  ),
                                ),
                        ),
                ],
              )),
            ),
          );
  }

  // Widget to display the list of products
  Widget productListWidget(List<GetProduct> productRelatedDetails) {
    return productRelatedDetails.isNotEmpty
        ? Expanded(
            child: SingleChildScrollView(
                child: ListView.separated(
              itemCount: productRelatedDetails.length,
              padding:
                  EdgeInsets.only(top: 20, bottom: 10, left: 18, right: 18),
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              separatorBuilder: (context, index) {
                return Container(
                  height: 10.0,
                );
              },
              itemBuilder: (context, index) {
                return FitterSearchCard(
                  product: productRelatedDetails[index],
                );
              },
            )),
          )
        : Center(child: Text("No products found"));
  }

  onPressSendInquiry(context, String productName, int productId) {
    if (!is_logged_in.$) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
      return;
    }
    fetchProductDetails(true);
  }

  onPressContactSeller(context, DetailedProduct product) {
    print("Peer Id ${product.seller_id.toString()}");
    print("Shop Name ${product.shop_name}");
    print("Product Name ${product.name}");
    Navigator.push(
      context,
      CupertinoPageRoute(
        builder: (context) {
          return ChatView(
            peerId: product.seller_id.toString(),
            name: product.shop_name ?? '',
            peerAvatar: product.shop_logo ?? '',
            productName: product.name ?? '',
          );
        },
      ),
    );
  }

  fetchProductDetails(bool isSendInquiry) async {
    if (is_logged_in.$) {
      showProgressDialog();
      ProductDetailsResponse productDetailsResponse = await ProductRepository()
          .getProductDetails(
              id: _selectedShop == null
                  ? _selectedProductData?.id ?? 0
                  : _selectedShop?.id ?? 0);
      hideProgressDialog();
      if (productDetailsResponse != null &&
          productDetailsResponse.detailed_products != null &&
          productDetailsResponse.detailed_products.length > 0) {
        if (isSendInquiry) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) {
              return SendInquiry(
                  // sellerId: _selectedShop?.sellerId.toString(),
                  subcategoryId: productDetailsResponse
                          .detailed_products.first.subCategoryId ??
                      '',
                  productName:
                      productDetailsResponse.detailed_products.first.name ?? '',
                  productId:
                      productDetailsResponse.detailed_products.first.id ?? 0);
            }),
          );
        } else {
          onPressContactSeller(
              context, productDetailsResponse.detailed_products.first);
        }
      } else {
        showRedToast("failed to get product details", context);
      }
    } else {
      Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
    }
  }

  onPressCategoriesContactSeller(context, GetShop product) {
    Navigator.push(context, CupertinoPageRoute(builder: (context) {
      return ChatView(
        peerId: product.id.toString(),
        name: product.shopName ?? '',
        peerAvatar: product.shopLogo ?? '',
        productName: product.query ?? '',
      );
    }));
  }
}
