import 'dart:developer';
import 'dart:math' as math;
import 'package:active_ecommerce_flutter/custom/box_decorations.dart';
import 'package:active_ecommerce_flutter/custom/device_info.dart';
import 'package:active_ecommerce_flutter/custom/lang_text.dart';
import 'package:active_ecommerce_flutter/custom/useful_elements.dart';
import 'package:active_ecommerce_flutter/helpers/shimmer_helper.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/repositories/review_repositories.dart';
import 'package:active_ecommerce_flutter/repositories/shop_repository.dart';
import 'package:active_ecommerce_flutter/screens/product_reviews.dart';
import 'package:active_ecommerce_flutter/screens/seller_products.dart';
import 'package:active_ecommerce_flutter/screens/send_inquiry_shop.dart';
import 'package:active_ecommerce_flutter/ui_elements/product_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../data_model/best_seller_master.dart';
import '../../data_model/get_search_details.dart';
import '../../helpers/common_utils.dart';
import '../../repositories/product_repository.dart';
import '../chat_view.dart';
import '../send_inquiry.dart';

class NewSellerDetails extends StatefulWidget {
  BestSellerDetails? bestSellerDetails;
  GetShop? selectedShop;

  NewSellerDetails({Key? key, this.bestSellerDetails, this.selectedShop})
      : super(key: key);

  @override
  _NewSellerDetailsState createState() => _NewSellerDetailsState();
}

class _NewSellerDetailsState extends State<NewSellerDetails> {
  ScrollController _mainScrollController = ScrollController();
  bool _isLoading = true;
  int _current_slider = 0;
  List<dynamic> _carouselImageList = [];
  bool _carouselInit = false;
  int _totalData = 0;
  var _shopDetails = null;
  List<ShopTime> shopTimes = [];
  bool _expanded = false;
  Map<String, dynamic> _todayHours = {
    'isOpen': true,
    'text': 'Loading...',
    'isClosed': false
  };
  bool _isExpanded = false;
  List<dynamic> _allProductList = [];
  bool _isInitialAllProduct = true;
  int _page = 1;
  GoogleMapController? mapController;
  LatLng? _location;
  double lat = 0.0;
  double long = 0.0;
  bool _isInitial = true;

  int tabOptionIndex = 2;
  List<dynamic> _reviewList = [];

  double _averageRating = 0.0;

  @override
  void initState() {
    super.initState();
    print(widget.selectedShop!.id);
    print(widget.selectedShop!.id);
    print(widget.selectedShop!.id);
    print(widget.selectedShop!.id);
    print(widget.selectedShop!.id);
    print(widget.selectedShop!.id);
    print(widget.selectedShop!.id);
    // Show loader for 3 seconds before fetching data
    Future.delayed(Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
        fetchAll();
        _mainScrollController.addListener(() {
          if (_mainScrollController.position.pixels ==
              _mainScrollController.position.maxScrollExtent) {
            if (tabOptionIndex == 2) {
              setState(() {
                _page++;
              });
              fetchAllProductData();
            }
          }
        });
        _getLatLng();
        fetchData();
      }
    });
  }

  fetchData() async {
    var reviewResponse = await ReviewRepository().getReviewResponse(
      widget.selectedShop!.id,
      page: _page,
      shop_id: widget.selectedShop!.id,
    );

    _reviewList = reviewResponse.reviews;

    if (_reviewList.isNotEmpty) {
      double totalRating = 0;
      for (var review in _reviewList) {
        totalRating += review.rating ?? 0;
      }
      _averageRating = totalRating / _reviewList.length;
    }

    _isInitial = false;
    _totalData = reviewResponse.meta.total;
    setState(() {
      print("Called............................${_reviewList.length}");
    });
  }

  // fetchData() async {
  //   var reviewResponse = await ReviewRepository().getReviewResponse(
  //     widget.selectedShop!.id,
  //     page: _page,
  //   );
  //   _reviewList.addAll(reviewResponse.reviews);
  //
  //   _isInitial = false;
  //   _totalData = reviewResponse.meta.total;
  //   setState(() {});
  // }

  @override
  void dispose() {
    _mainScrollController.dispose();
    _reviewList == 0;
    super.dispose();
  }

  Future<void> _getLatLng() async {
    print('...........called..........');
    final result =
        await getLatLngFromAddress(widget.selectedShop?.shopAddress ?? '--');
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
        lat = locations[0].latitude;
        long = locations[0].latitude;

        return LatLng(locations[0].latitude, locations[0].longitude);
      }
    } catch (e) {
      print("Error: $e");
    }
    return null;
  }

  fetchAllProductData() async {
    var productResponse = await ProductRepository().getShopProducts(
      id: int.parse(widget.bestSellerDetails?.shopId != null
          ? widget.bestSellerDetails?.shopId ?? ''
          : "${widget.selectedShop?.id}"),
      page: _page,
    );
    _allProductList.addAll(productResponse.products);
    _isInitialAllProduct = false;
    setState(() {});
  }

  fetchAll() {
    fetchShopDetails();
    fetchAllProductData();
  }

  fetchShopDetails() async {
    var shopDetailsResponse = await ShopRepository().getShopInfo(
        id: int.parse(widget.bestSellerDetails?.shopId != null
            ? widget.bestSellerDetails?.shopId ?? ''
            : "${widget.selectedShop?.id}"));

    if (shopDetailsResponse.shop != null) {
      _shopDetails = shopDetailsResponse.shop;
    }

    if (_shopDetails != null) {
      _shopDetails.sliders.forEach((slider) {
        _carouselImageList.add(slider);
      });
      shopTimes = shopDetailsResponse.shop.shopTimes ?? [];
      _todayHours = _getTodayHours();
    }
    _carouselInit = true;

    setState(() {});
  }

  Map<String, dynamic> _getTodayHours() {
    final now = DateTime.now();
    final today = DateFormat('EEEE').format(now);

    final todayData = shopTimes.firstWhere(
      (time) => time.day == today,
      orElse: () => ShopTime(isClosed: true),
    );

    if (todayData.isClosed == true) {
      return {'isOpen': false, 'text': 'Closed'};
    }

    final firstOpen = todayData.firstOpenTime ?? '';
    final firstClose = todayData.firstCloseTime ?? '';
    final secondOpen = todayData.secondOpenTime ?? '';
    final secondClose = todayData.secondCloseTime ?? '';

    final currentTime = DateFormat('HH:mm').format(now);
    bool isOpen = _isTimeBetween(currentTime, firstOpen, firstClose);

    if (secondOpen.isNotEmpty && secondClose.isNotEmpty) {
      isOpen = isOpen || _isTimeBetween(currentTime, secondOpen, secondClose);
    }

    String hoursText = '${_formatTime(firstOpen)} - ${_formatTime(firstClose)}';
    if (secondOpen.isNotEmpty && secondClose.isNotEmpty) {
      hoursText += ', ${_formatTime(secondOpen)} - ${_formatTime(secondClose)}';
    }

    return {
      'isOpen': isOpen,
      'text': hoursText,
      'isClosed': false,
    };
  }

  bool _isTimeBetween(String current, String open, String close) {
    try {
      final currentTime = DateFormat('HH:mm').parse(current);
      final openTime = DateFormat('HH:mm').parse(open);
      final closeTime = DateFormat('HH:mm').parse(close);

      if (closeTime.isBefore(openTime)) {
        return currentTime.isAfter(openTime) || currentTime.isBefore(closeTime);
      } else {
        return currentTime.isAfter(openTime) && currentTime.isBefore(closeTime);
      }
    } catch (e) {
      return false;
    }
  }

  String _formatTime(String time) {
    if (time.isEmpty) return '';
    try {
      final parsed = DateFormat('HH:mm').parse(time);
      return DateFormat('h:mm a').format(parsed);
    } catch (e) {
      return time;
    }
  }

  Future<void> launchGoogleMaps(
      double lat, double long, String locationName) async {
    final url =
        'https://www.google.com/maps/dir/?api=1&destination=$lat,$long&destination_place_id=$locationName';

    try {
      bool isLaunched = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
      log("::: ::: ::: $isLaunched ::: ::: :::");
    } on Exception catch (e) {
      log('[CommonUtils] Launch url exception : ${e.toString()}');
    }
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

  reset() {
    _shopDetails = null;
    _carouselImageList.clear();
    _carouselInit = false;
    _allProductList.clear();
    _isInitialAllProduct = true;
    _page = 1;

    setState(() {});
  }

  Future<void> _onPageRefresh() async {
    reset();
    fetchAll();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(context),
      body: _isLoading
          ? Center(child: CircularProgressIndicator()) // Show loader
          : RefreshIndicator(
              color: MyTheme.accent_color,
              backgroundColor: Colors.white,
              onRefresh: _onPageRefresh,
              child: CustomScrollView(
                controller: _mainScrollController,
                physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics()),
                slivers: [
                  SliverList(
                    delegate: SliverChildListDelegate([
                      buildCustomImageGrid(context),
                      SizedBox(height: 10),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconActionItem(
                              imagePath: 'assets/call.png',
                              label: 'Call',
                              onTap: () async {
                                final call = Uri.parse(
                                    'tel:${widget.bestSellerDetails?.id != null ? widget.bestSellerDetails?.phone : widget.selectedShop?.phone}');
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
                                launchGoogleMaps(lat, long,
                                    widget.selectedShop?.shopAddress ?? '--');
                              },
                            ),
                            IconActionItem(
                              imagePath: 'assets/share1.png',
                              label: 'Share',
                              onTap: () {
                                share(
                                  "https://bestmart.in",
                                  shopName: widget.selectedShop?.shopName ??
                                      widget.bestSellerDetails?.shopName,
                                  address: widget.selectedShop?.shopAddress ??
                                      widget.bestSellerDetails?.shopAddress,
                                  contact: widget.selectedShop?.phone ??
                                      widget.bestSellerDetails?.phone,
                                );
                              },
                            ),
                            IconActionItem(
                              imagePath: 'assets/send.png',
                              label: 'Send Inquiry',
                              onTap: () async {
                                final sellerId = widget.bestSellerDetails?.id;
                                final shopName = _shopDetails.name;
                                if (shopName != null) {
                                  print("387 ghghghghghghghghghghh");

                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => SendInquiryShop(
                                        shopName: shopName,
                                        sellerId: sellerId.toString(),
                                      ),
                                    ),
                                  );
                                } else {
                                  // Optional: Show error/snackbar if data is missing
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                        content: Text(
                                            "Shop details are incomplete")),
                                  );
                                }
                              },
                            ),
                            IconActionItem(
                              imagePath: 'assets/chat1.png',
                              label: 'Chat',
                              onTap: () async {
                                Navigator.push(
                                  context,
                                  CupertinoPageRoute(
                                    builder: (context) {
                                      return ChatView(
                                        peerId: widget.selectedShop?.sellerId
                                                .toString() ??
                                            "",
                                        name:
                                            widget.selectedShop?.shopName ?? '',
                                        peerAvatar:
                                            widget.selectedShop?.shopLogo ?? '',
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      Divider(thickness: 0.5),
                      buildTodaysOfferWidget(),
                      Divider(thickness: 0.5),
                      SizedBox(height: 10),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _expanded = !_expanded;
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(left: 15, right: 15),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                height: 36,
                                width: 36,
                                decoration: BoxDecoration(
                                  color: Colors.blue.withAlpha(36),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  Icons.access_time_outlined,
                                  color: Colors.blue,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                _todayHours['isOpen'] ? 'Open' : 'Closed',
                                style: TextStyle(
                                  color: _todayHours['isOpen']
                                      ? Colors.green
                                      : Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                _todayHours['isClosed'] == true
                                    ? 'Closed'
                                    : _todayHours['text'] ?? '',
                                style: TextStyle(
                                  color: Colors.grey[700],
                                ),
                              ),
                              Icon(
                                _expanded
                                    ? Icons.expand_less
                                    : Icons.expand_more,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (_expanded) ...[
                        const SizedBox(height: 8),
                        _buildWeeklyHours(),
                      ],
                      Divider(thickness: 0.5),
                      Padding(
                        padding: const EdgeInsets.only(left: 15, right: 15),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 36,
                              width: 36,
                              decoration: BoxDecoration(
                                color: Colors.blue.withAlpha(36),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                Icons.location_on_outlined,
                                color: Colors.blue,
                                size: 20,
                              ),
                            ),
                            SizedBox(width: 8.0),
                            Flexible(
                                child: Text(
                                    widget.bestSellerDetails?.shopAddress ??
                                        widget.selectedShop?.shopAddress ??
                                        '--')),
                            SizedBox(width: 8.0),
                            //Spacer(),
                            _location == null
                                ? Center(child: CircularProgressIndicator())
                                : GestureDetector(
                                    onTap: () {
                                      launchGoogleMaps(
                                          lat,
                                          long,
                                          widget.selectedShop?.shopAddress ??
                                              '--');
                                    },
                                    child: Container(
                                      width: 70,
                                      height: 70,
                                      // clipBehavior: Clip.antiAlias,
                                      // decoration: BoxDecoration(
                                      //     borderRadius: BorderRadius.circular(12)
                                      // ),
                                      child: GoogleMap(
                                        zoomGesturesEnabled: false,
                                        zoomControlsEnabled: false,
                                        initialCameraPosition: CameraPosition(
                                          target: _location!,
                                          zoom: 15,
                                        ),
                                        markers: {
                                          Marker(
                                            markerId:
                                                MarkerId('static-location'),
                                            position: _location!,
                                            icon: BitmapDescriptor
                                                .defaultMarkerWithHue(
                                              BitmapDescriptor.hueRed,
                                            ),
                                            infoWindow: InfoWindow(
                                                title: "Static Address"),
                                          )
                                        },
                                        onMapCreated: (controller) =>
                                            mapController = controller,
                                      ),
                                    ),
                                  ),
                          ],
                        ),
                      ),
                      Divider(thickness: 0.5),
                      Padding(
                        padding: const EdgeInsets.only(left: 15, right: 15),
                        child: InkWell(
                          onTap: () {
                            print("Product ID ::: ${widget.selectedShop!.id}");
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) {
                              return ProductReviews(
                                  //widget.selectedShop!.todayOffer
                                  id: widget.selectedShop!.id ?? 0,
                                  isShopReview: true);
                            })).then((value) {
                              onPopped(value);
                            });
                          },
                          child: Row(
                            children: [
                              Container(
                                height: 36,
                                width: 36,
                                decoration: BoxDecoration(
                                  color: Colors.blue.withAlpha(36),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  Icons.star,
                                  color: Colors.blue,
                                  size: 20,
                                ),
                              ),
                              SizedBox(width: 10),
                              _shopDetails == null
                                  ? SizedBox.shrink()
                                  : buildRatingWithCountRow(),
                              Text("  (${_totalData} Reviews)".toString()),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.22,
                              ),
                              Expanded(
                                child: IconButton(
                                    onPressed: () {
                                      Navigator.push(context,
                                          MaterialPageRoute(builder: (context) {
                                        return ProductReviews(
                                            //widget.selectedShop!.todayOffer
                                            id: widget.selectedShop!.id ?? 0,
                                            isShopReview: true);
                                      })).then((value) {
                                        onPopped(value);
                                      });
                                    },
                                    icon: Icon(
                                      Icons.arrow_forward_ios_rounded,
                                      size: 18,
                                    )),
                              )
                            ],
                          ),
                        ),
                      ),
                      Divider(thickness: 0.5),
                      Padding(
                          padding: const EdgeInsets.fromLTRB(
                            18.0,
                            16.0,
                            18.0,
                            0.0,
                          ),
                          child: _shopDetails == null
                              ? buildShopDetailsShimmer()
                              : SizedBox.shrink()
                          // : buildShopDetails(),
                          ),
                      SizedBox(
                        height: 10.0,
                      ),
                      buildTabBarBody(context)
                    ]),
                  ),
                ],
              ),
            ),
    );
  }

  onPopped(value) async {
    reset();
    fetchAll();
    fetchData();
  }

  Widget _buildWeeklyHours() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: shopTimes.map<Widget>((dayData) {
        final isToday =
            dayData.day == DateFormat('EEEE').format(DateTime.now());

        return Padding(
          padding: const EdgeInsets.only(top: 4, bottom: 4, left: 85),
          child: Row(
            children: [
              SizedBox(
                width: 100,
                child: Text(
                  dayData.day ?? 'Unknown',
                  style: TextStyle(
                    fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                    color: isToday ? MyTheme.accent_color : Colors.black,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  dayData.isClosed == true
                      ? 'Closed'
                      : _formatDayHours(dayData),
                  style: TextStyle(
                    fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                    color: isToday ? MyTheme.accent_color : Colors.black,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  String _formatDayHours(ShopTime dayData) {
    if (dayData.isClosed == true) return 'Closed';

    final firstOpen = dayData.firstOpenTime ?? '';
    final firstClose = dayData.firstCloseTime ?? '';
    final secondOpen = dayData.secondOpenTime ?? '';
    final secondClose = dayData.secondCloseTime ?? '';

    if (firstOpen.isEmpty) return 'Closed';

    String hours = '${_formatTime(firstOpen)} - ${_formatTime(firstClose)}';

    if (secondOpen.isNotEmpty && secondClose.isNotEmpty) {
      hours += ', ${_formatTime(secondOpen)} - ${_formatTime(secondClose)}';
    }

    return hours;
  }

  Widget buildTabBarBody(BuildContext context) {
    if (tabOptionIndex == 2) {
      return _shopDetails != null
          ? buildAllProducts(context)
          : ShimmerHelper().buildProductGridShimmer();
    } else {
      return Container();
    }
  }

  // Widget buildTabBarBody(BuildContext context) {
  //   if (tabOptionIndex == 2) {
  //     return _shopDetails != null
  //         ? buildAllProducts(context)
  //         : ShimmerHelper().buildProductGridShimmer();
  //   }
  // }

  Widget buildButtonRow() {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              if (widget.bestSellerDetails?.subCategoryIdList != null &&
                  widget.bestSellerDetails!.subCategoryIdList.isNotEmpty) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SendInquiry(
                      productName: widget
                          .bestSellerDetails?.subcategoryNameList.first
                          .toString(),
                      subcategoryId: widget
                          .bestSellerDetails?.subCategoryIdList.first
                          .toString(),
                      sellerId: widget.bestSellerDetails?.id.toString(),
                    ),
                  ),
                );
              }
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 5.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2.0),
                color: (widget.bestSellerDetails?.subCategoryIdList != null &&
                        widget.bestSellerDetails!.subCategoryIdList.isNotEmpty)
                    ? MyTheme.accent_color
                    : MyTheme.grey_153,
                boxShadow: [
                  BoxShadow(
                    color:
                        (widget.bestSellerDetails?.subCategoryIdList != null &&
                                widget.bestSellerDetails!.subCategoryIdList
                                    .isNotEmpty)
                            ? MyTheme.accent_color_shadow
                            : MyTheme.grey_153,
                    blurRadius: 20,
                    spreadRadius: 0.0,
                    offset: Offset(0.0, 10.0), // shadow direction: bottom right
                  )
                ],
              ),
              height: 25.0,
              child: Center(
                child: Text(
                  AppLocalizations.of(context)!
                      .product_details_screen_button_add_to_cart,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.normal),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 10.0,
          ),
          InkWell(
            onTap: () {
              widget.bestSellerDetails?.id != null
                  ? onPressContactSeller(
                      context, widget.bestSellerDetails ?? BestSellerDetails())
                  : onPressShopContactSeller(
                      context, widget.selectedShop ?? GetShop());
            },
            child: Container(
              height: 25.0,
              padding: EdgeInsets.symmetric(horizontal: 10.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(2.0),
                color: MyTheme.golden,
                boxShadow: [
                  BoxShadow(
                    color: MyTheme.golden_shadow,
                    blurRadius: 20,
                    spreadRadius: 0.0,
                    offset: Offset(0.0, 10.0), // shadow direction: bottom right
                  )
                ],
              ),
              child: Center(
                child: Text(
                  AppLocalizations.of(context)!
                      .product_details_screen_button_buy_now,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.normal),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Container buildAllProducts(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              18.0,
              20.0,
              18.0,
              0.0,
            ),
            child: Text(
              AppLocalizations.of(context)!.home_screen_all_products,
              style: TextStyle(
                  color: MyTheme.font_grey,
                  fontSize: 16,
                  fontWeight: FontWeight.w600),
            ),
          ),
          buildAllProductList(),
        ],
      ),
    );
  }

  Widget buildTabOption(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          buildTabOptionItem(
            context,
            2,
            LangText(context).local!.home_screen_all_products,
          ),
        ],
      ),
    );
  }

  Widget buildTabOptionShimmer(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AnimatedContainer(
            duration: Duration(milliseconds: 800),
            height: 30,
            width: DeviceInfo(context).width! / 4,
            decoration: BoxDecorations.buildBoxDecoration_1(),
            child: ShimmerHelper().buildBasicShimmer(
              height: 30,
              width: DeviceInfo(context).width! / 4,
            ),
          ),
          AnimatedContainer(
            duration: Duration(milliseconds: 800),
            height: 30,
            width: DeviceInfo(context).width! / 4,
            decoration: BoxDecorations.buildBoxDecoration_1(),
            child: ShimmerHelper().buildBasicShimmer(
              height: 30,
              width: DeviceInfo(context).width! / 4,
            ),
          ),
          AnimatedContainer(
            duration: Duration(milliseconds: 800),
            height: 30,
            width: DeviceInfo(context).width! / 4,
            decoration: BoxDecorations.buildBoxDecoration_1(),
            child: ShimmerHelper().buildBasicShimmer(
              height: 30,
              width: DeviceInfo(context).width! / 4,
            ),
          ),
        ],
      ),
    );
  }

  AnimatedContainer buildTabOptionItem(
      BuildContext context, index, String text) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 800),
      height: 30,
      width: DeviceInfo(context).width ?? 0 / 4,
      decoration: BoxDecorations.buildBoxDecoration_1(),
      child: Text(
        "All Products",
        style: TextStyle(
            color: Colors.black54, fontSize: 16, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget buildCustomImageGrid(BuildContext context) {
    const double spacing = 16;
    if (_carouselImageList.isEmpty) {
      return Container();
    }
    if (_carouselImageList.length == 1) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: spacing),
        child: SizedBox(
          height: 150,
          child: _buildImage(_carouselImageList[0], 0),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.all(spacing),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: AspectRatio(
              aspectRatio: 3 / 4,
              child: _buildImage(_carouselImageList[0], 0),
            ),
          ),
          SizedBox(width: spacing),
          if (_carouselImageList.length > 1)
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  if (_carouselImageList.length > 1)
                    Row(
                      children: [
                        Expanded(
                          child: _buildImage(_carouselImageList[1], 1),
                        ),
                        if (_carouselImageList.length > 2) ...[
                          SizedBox(width: spacing),
                          Expanded(
                            child: _buildImage(_carouselImageList[2], 2),
                          ),
                        ],
                      ],
                    ),
                  if (_carouselImageList.length > 3) ...[
                    SizedBox(height: spacing),
                    Row(
                      children: [
                        Expanded(
                          child: _buildImage(_carouselImageList[3], 3),
                        ),
                        if (_carouselImageList.length > 4) ...[
                          SizedBox(width: spacing),
                          Expanded(
                            child: _buildImage(_carouselImageList[4], 4),
                          ),
                        ],
                      ],
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildImage(String? url, int index) {
    return AspectRatio(
      aspectRatio:
          index == 0 ? 3 / 4 : 1, // Left image is 3:4, others are square
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => FullScreenGallery(
                  images: _carouselImageList.cast<String>(),
                  initialIndex: index,
                ),
              ),
            );
          },
          child: url == null
              ? Container(color: Colors.grey[300])
              : FadeInImage.assetNetwork(
                  placeholder: 'assets/placeholder_rectangle.png',
                  image: url,
                  fit: BoxFit.contain,
                ),
        ),
      ),
    );
  }

  BottomAppBar buildBottomAppBar(BuildContext context) {
    return BottomAppBar(
      child: Container(
        color: Colors.transparent,
        height: 50,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _shopDetails != null
                ? buildShowProductsButton(context)
                : Container()
          ],
        ),
      ),
    );
  }

  buildShowProductsButton(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          backgroundColor: MyTheme.accent_color,
          minimumSize: Size(MediaQuery.of(context).size.width, 50.0),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(0.0),
              side: BorderSide(color: MyTheme.accent_color, width: 0.0))),
      child: Text(
        AppLocalizations.of(context)!
            .seller_details_screen_btn_view_all_products,
        style: TextStyle(
            color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
      ),
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return SellerProducts(
            id: _shopDetails.id,
            shop_name: _shopDetails.name,
          );
        }));
      },
    );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      toolbarHeight: 75,
      leading: Builder(
        builder: (context) => IconButton(
          padding: EdgeInsets.zero,
          icon: UsefulElements.backButton(context),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      title: Container(
        child: Container(
            width: 350,
            child:
                //false
                _shopDetails != null
                    ? buildAppbarShopTitle()
                    : Row(
                        children: [
                          ShimmerHelper().buildBasicShimmer(
                              height: 40.0,
                              width: DeviceInfo(context).width! - 70),
                        ],
                      )),
      ),
      elevation: 0.0,
      titleSpacing: 0,
    );
  }

  Widget buildShopDetails() {
    return Container(
      //color: Colors.red,
      child: Stack(
        children: [
          Container(
            constraints: BoxConstraints(minHeight: 100.0, maxHeight: 130.0),
            child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget>[
                  Column(
                    children: [
                      Container(
                        width: MediaQuery.of(context).size.width * 0.3,
                        height: 70,
                        constraints:
                            BoxConstraints(minHeight: 100.0, maxHeight: 130.0),
                        decoration: BoxDecorations.buildBoxDecoration_1(),
                        child: Align(
                          alignment: Alignment.center,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: FadeInImage.assetNetwork(
                              placeholder: 'assets/placeholder.png',
                              image: _shopDetails.logo,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () async {
                          final call = Uri.parse(
                              'tel:${widget.bestSellerDetails?.id != null ? widget.bestSellerDetails?.phone : widget.selectedShop?.phone}');
                          if (await canLaunchUrl(call)) {
                            launchUrl(call);
                          } else {
                            throw 'Could not launch $call';
                          }
                        },
                        child: Container(
                          height: 26.0,
                          margin: EdgeInsets.symmetric(horizontal: 2.0),
                          padding: EdgeInsets.symmetric(horizontal: 20.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5.0),
                            color: Colors.green.shade900,
                          ),
                          child: Center(
                            child: Text(
                              AppLocalizations.of(context)!.call_now,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.normal),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                  Flexible(
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.6,
                      padding: EdgeInsets.only(left: 10),
                      margin: EdgeInsets.only(left: 10.0),
                      decoration: BoxDecoration(
                          border: Border(
                              left: BorderSide(
                                  color: Colors.grey.shade300, width: 1.0))),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                  flex: 8,
                                  child: Text(
                                    _shopDetails.name,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: TextStyle(
                                        color: MyTheme.font_grey,
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold),
                                  )),
                              Spacer(),
                              Icon(
                                Icons.location_on_outlined,
                                size: 16.0,
                                color: MyTheme.grey_153,
                              ),
                              Text(
                                widget.bestSellerDetails?.id != null
                                    ? widget.bestSellerDetails?.shopDistance ??
                                        ''
                                    : widget.selectedShop?.shopDistance ?? '',
                                style: TextStyle(color: MyTheme.grey_153),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 6.0,
                          ),
                          if (widget.bestSellerDetails?.id != null
                              ? widget.bestSellerDetails?.subcategoryNameList !=
                                      null &&
                                  (widget.bestSellerDetails?.subcategoryNameList
                                              .length ??
                                          0) >
                                      0
                              : widget.selectedShop?.shopName != null)
                            Container(
                              height: 25.0,
                              width: MediaQuery.of(context).size.width * 0.6,
                              child: ListView(
                                shrinkWrap: true,
                                padding: EdgeInsets.zero,
                                scrollDirection: Axis.horizontal,
                                children: List.generate(
                                  widget.bestSellerDetails?.id != null
                                      ? widget.bestSellerDetails
                                              ?.subcategoryNameList.length ??
                                          0
                                      : 1,
                                  (index) => Container(
                                    margin: EdgeInsets.only(right: 5.0),
                                    // padding: EdgeInsets.symmetric(horizontal: 5.0),
                                    child: Text(
                                      // widget.bestSellerDetails?.id != null
                                      //     ? widget
                                      //             .bestSellerDetails
                                      //             ?.subcategoryNameList[index]
                                      //             .toString() ??
                                      //         ''
                                      //     : widget.selectedShop
                                      //             ?.shopName ??
                                      //         '',
                                      widget.selectedShop?.subCategoryName
                                              ?.join(', ') ??
                                          '',
                                      style: TextStyle(
                                          color: MyTheme.default_keyword_color),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          buildRatingWithCountRow(),
                          SizedBox(
                            height: 6,
                          ),
                          Text(
                            _shopDetails.address,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            style: TextStyle(
                                color: MyTheme.font_grey,
                                fontSize: 10,
                                fontWeight: FontWeight.normal),
                          ),
                          SizedBox(
                            height: 6,
                          ),
                          buildButtonRow(),
                        ],
                      ),
                    ),
                  ),
                ]),
          ),
          if (widget.bestSellerDetails?.id != null
              ? widget.bestSellerDetails?.todayOffer != null &&
                  widget.bestSellerDetails!.todayOffer!.isNotEmpty
              : widget.selectedShop?.todayOffer != null &&
                  widget.selectedShop!.todayOffer!.isNotEmpty)
            Align(
              alignment: Alignment.topLeft,
              child: Container(
                height: 50.0,
                width: 50.0,
                padding: EdgeInsets.only(top: 5.0, left: 5.0),
                decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.only(topLeft: Radius.circular(10.0)),
                    gradient: LinearGradient(
                        colors: [Colors.red, Colors.transparent],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        stops: [0.5, 0.5])),
                child: Transform.rotate(
                  angle: -math.pi / 4,
                  child: Text(
                    "Special\nPrice",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 8.0),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget buildShopDetailsShimmer() {
    return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: <Widget>[
          Expanded(
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecorations.buildBoxDecoration_1(),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: ShimmerHelper().buildBasicShimmer(height: 60, width: 60),
              ),
            ),
          ),
          Expanded(
            child: Container(
              //color: Colors.amber,
              padding: EdgeInsets.only(left: 10),
              width: DeviceInfo(context).width! / 2,
              height: 60,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ShimmerHelper().buildBasicShimmer(
                      height: 16, width: DeviceInfo(context).width! / 4),
                  ShimmerHelper().buildBasicShimmer(
                      height: 16, width: DeviceInfo(context).width! / 4),
                  ShimmerHelper().buildBasicShimmer(
                      height: 16, width: DeviceInfo(context).width! / 4),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              height: 30,
              decoration: BoxDecorations.buildBoxDecoration_1(),
              child: ShimmerHelper().buildBasicShimmer(
                  height: 30, width: DeviceInfo(context).width! / 4),
            ),
          )
        ]);
  }

  buildAppbarShopTitle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: <Widget>[
        Expanded(
          // Add Expanded widget to constrain the width
          child: Container(
            child: Text(
              _shopDetails.name,
              overflow:
                  TextOverflow.ellipsis, // Show ellipsis when text overflows
              maxLines: 1, // Limit to single line
              style: TextStyle(
                color: MyTheme.dark_font_grey,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildTodaysOfferWidget() {
    final offerText = widget.bestSellerDetails?.id != null
        ? widget.bestSellerDetails?.todayOffer ?? ''
        : widget.selectedShop?.todayOffer ?? '';

    if (offerText.isEmpty) return SizedBox.shrink();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10.0),
          Row(
            children: [
              Container(
                height: 36,
                width: 36,
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.withAlpha(36),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Image.asset(
                  "assets/limited-offer.png",
                  height: 22,
                  color: Colors.blue,
                ),
              ),
              SizedBox(width: 10),
              Text(
                "Today's Offer",
                style: TextStyle(
                    color: MyTheme.font_grey,
                    fontSize: 12,
                    fontWeight: FontWeight.w500),
              ),
            ],
          ),
          SizedBox(height: 10.0),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                offerText,
                maxLines: _isExpanded ? null : 2,
                overflow:
                    _isExpanded ? TextOverflow.clip : TextOverflow.ellipsis,
                style: TextStyle(
                  color: MyTheme.font_grey,
                  fontSize: 14,
                  fontWeight: FontWeight.normal,
                ),
              ),
              if (offerText.length >
                  100) // Simple length check instead of TextPainter
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isExpanded = !_isExpanded;
                    });
                  },
                  child: Text(
                    _isExpanded ? 'Show less' : 'Show more',
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Row buildRatingWithCountRow() {
    return Row(
      children: [
        RatingBar(
          itemSize: 14.0,
          ignoreGestures: true,
          initialRating: _averageRating, // use the calculated average
          direction: Axis.horizontal,
          allowHalfRating: true,
          itemCount: 5,
          ratingWidget: RatingWidget(
            full: Icon(Icons.star, color: Colors.amber),
            half: Icon(Icons.star_half, color: Colors.amber),
            empty: Icon(Icons.star, color: Color.fromRGBO(224, 224, 225, 1)),
          ),
          itemPadding: EdgeInsets.only(right: 4.0),
          onRatingUpdate: (rating) {
            fetchData();
          },
        ),
        SizedBox(width: 6),
        Text(
          _averageRating.toStringAsFixed(1), // show numeric average like "4.3"
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  // Row buildRatingWithCountRow() {
  //   return Row(
  //     children: [
  //       RatingBar(
  //         itemSize: 14.0,
  //         ignoreGestures: true,
  //         initialRating: double.parse(_shopDetails.rating.toString()),
  //         direction: Axis.horizontal,
  //         allowHalfRating: true,
  //         itemCount: 5,
  //         ratingWidget: RatingWidget(
  //           full: Icon(Icons.star, color: Colors.amber),
  //           half: Icon(Icons.star_half, color: Colors.amber),
  //           empty: Icon(Icons.star, color: Color.fromRGBO(224, 224, 225, 1)),
  //         ),
  //         itemPadding: EdgeInsets.only(right: 4.0),
  //         onRatingUpdate: (rating) {
  //           print(rating);
  //         },
  //       ),
  //     ],
  //   );
  // }

  // Widget buildAllProductList() {
  //   return MasonryGridView.count(
  //       crossAxisCount: 2,
  //       mainAxisSpacing: 14,
  //       crossAxisSpacing: 14,
  //       itemCount: _allProductList.length,
  //       shrinkWrap: true,
  //       padding: EdgeInsets.only(top: 10.0, bottom: 10, left: 18, right: 18),
  //       physics: NeverScrollableScrollPhysics(),
  //       itemBuilder: (context, index) {
  //         return ProductCard(
  //           id: _allProductList[index].id,
  //           image: _allProductList[index].thumbnail_image,
  //           name: _allProductList[index].name,
  //           main_price: _allProductList[index].main_price,
  //           stroked_price: _allProductList[index].stroked_price,
  //           has_discount: _allProductList[index].has_discount,
  //           discount: _allProductList[index].discount,
  //           seller: _allProductList[index].sellerName,
  //           isAskPrice: _allProductList[index].isAskPrice,
  //           sellerAdd: _allProductList[index].sellerAdd,
  //         );
  //       });
  // }

  Widget buildAllProductList() {
    return SizedBox(
      height: 400, // Match this to accommodate full ProductCard height
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _allProductList.length,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 14),
            child: SizedBox(
              width: 150,
              child: ProductCard(
                id: _allProductList[index].id,
                image: _allProductList[index].thumbnail_image,
                name: _allProductList[index].name,
                main_price: _allProductList[index].main_price,
                stroked_price: _allProductList[index].stroked_price,
                has_discount: _allProductList[index].has_discount,
                discount: _allProductList[index].discount,
                seller: _allProductList[index].sellerName,
                isAskPrice: _allProductList[index].isAskPrice,
                sellerAdd: _allProductList[index].sellerAdd,
              ),
            ),
          );
        },
      ),
    );
  }

  onPressContactSeller(context, BestSellerDetails bestSellerDetails) {
    Navigator.push(context, CupertinoPageRoute(builder: (context) {
      return ChatView(
        peerId: bestSellerDetails.id.toString(),
        name: bestSellerDetails.shopName ?? '',
        peerAvatar: bestSellerDetails.shopLogo ?? '',
        productName: (bestSellerDetails.subcategoryNameList != null &&
                bestSellerDetails.subcategoryNameList.isNotEmpty)
            ? bestSellerDetails.subcategoryNameList.first
            : "",
      );
    }));
  }

  onPressShopContactSeller(context, GetShop bestSellerDetails) {
    Navigator.push(context, CupertinoPageRoute(builder: (context) {
      return ChatView(
        peerId: bestSellerDetails.id.toString(),
        name: bestSellerDetails.shopName ?? '',
        peerAvatar: bestSellerDetails.shopLogo ?? '',
        productName: bestSellerDetails.subCategoryName?.isNotEmpty == true
            ? bestSellerDetails.subCategoryName!.join(', ')
            : 'No categories available',
      );
    }));
  }

// onPressShopContactSeller(context, GetShop bestSellerDetails) {
//   Navigator.push(context, CupertinoPageRoute(builder: (context) {
//     return ChatView(
//       peerId: bestSellerDetails.id.toString(),
//       name: bestSellerDetails.shopName ?? '',
//       peerAvatar: bestSellerDetails.shopLogo ?? '',
//       productName: bestSellerDetails.subCategoryName,
//     );
//   }));
// }
}

class IconActionItem extends StatelessWidget {
  final IconData? icon;
  final String? imagePath; // Asset or network path
  final bool isNetworkImage;
  final String label;
  final VoidCallback onTap;

  const IconActionItem({
    super.key,
    this.icon,
    this.imagePath,
    this.isNetworkImage = false,
    required this.label,
    required this.onTap,
  }) : assert(icon != null || imagePath != null,
            'Either icon or imagePath must be provided');

  @override
  Widget build(BuildContext context) {
    Widget iconWidget;
    if (imagePath != null) {
      iconWidget = isNetworkImage
          ? Image.network(imagePath!, height: 14, fit: BoxFit.contain)
          : Image.asset(imagePath!, height: 20, fit: BoxFit.contain);
    } else {
      iconWidget = Icon(
        icon,
        color: Colors.black,
        size: 24,
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: MyTheme.grey_153),
            ),
            child: Center(child: iconWidget),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: MyTheme.grey_153,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// class IconActionItem extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final VoidCallback onTap;
//
//   const IconActionItem({
//     super.key,
//     required this.icon,
//     required this.label,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Column(
//         children: [
//           Container(
//             height: 36,
//             width: 36,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               border: Border.all(color: MyTheme.grey_153),
//             ),
//             child: Center(
//               child: Icon(
//                 icon,
//                 color: MyTheme.grey_153,
//                 size: 16,
//               ),
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             label,
//             style: TextStyle(
//               color: MyTheme.grey_153,
//               fontSize: 11,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class FullScreenGallery extends StatefulWidget {
  final List<String> images;
  final int initialIndex;

  const FullScreenGallery(
      {required this.images, this.initialIndex = 0, Key? key})
      : super(key: key);

  @override
  _FullScreenGalleryState createState() => _FullScreenGalleryState();
}

class _FullScreenGalleryState extends State<FullScreenGallery> {
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.white, elevation: 0),
      body: PageView.builder(
        controller: _pageController,
        itemCount: widget.images.length,
        itemBuilder: (context, index) {
          return InteractiveViewer(
            child: Center(
              child: FadeInImage.assetNetwork(
                placeholder: 'assets/placeholder_rectangle.png',
                image: widget.images[index],
                fit: BoxFit.contain,
              ),
            ),
          );
        },
      ),
    );
  }
}
