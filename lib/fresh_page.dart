import 'dart:convert';
import 'dart:developer';
import 'package:active_ecommerce_flutter/repositories/search_inquiry_response.dart';
import 'package:flutter/services.dart';
import 'package:gif_view/gif_view.dart';
import 'package:http/http.dart' as http;

import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/repositories/shop_repository.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_config.dart';
import 'data_model/best_seller_list_by_category_response.dart';
import 'data_model/best_seller_master.dart';
import 'helpers/common_utils.dart';
import 'helpers/shared_value_helper.dart';
import 'screens/filter.dart';
import 'screens/send_inquiry_shop.dart';
import 'screens/chat_view.dart';
import 'screens/login.dart';
import 'widgets/youtube_shorts_card.dart';
import 'widgets/reels_card.dart';
import 'data_model/video_response.dart';
import 'repositories/video_repository.dart';

class FreshPage extends StatefulWidget {
  FreshPage({
    super.key,
  });

  @override
  State<FreshPage> createState() => _FreshPageState();
}

class _FreshPageState extends State<FreshPage> {
  List<BestSellerDetails> _shopList = [];
  List<SearchInquirySuggestionResponse> _subCategoryList = [];
  List<BestSellerListByCategory> _subCategorySellerList = [];
  int bestSellerOffset = 0;
  late TextEditingController _searchController = TextEditingController();
  bool isSearchResult = false;
  bool isPageFinish = false;
  ScrollController _scrollController = ScrollController();
  PageController _pageController = PageController();
  int _currentVideoIndex = 0;
  
  // New API-based video feed
  List<Video> _videos = [];
  int _currentPage = 1;
  bool _isLoadingVideos = false;
  bool _hasMoreVideos = true;
  final VideoRepository _videoRepository = VideoRepository();
  bool _useApiVideos = true; // Set to true to use new API, false for old YouTube Shorts
  List<Color> greenColors = [
    Color(0xff4299AE),
    Color(0xff45a1a4),
    Color(0xff48ab96),
    Color(0xff4db784),
    Color(0xff5bc671),
    Color(0xff78d65c),
  ];

  List<Color> orangeColors = [
    Color(0xffEC3133),
    Color(0xffEC4138),
    Color(0xffED533D),
    Color(0xffEE6642),
    Color(0xffEF7948),
    Color(0xffF0884C),
  ];

  List<Color> purpleColors = [
    Color(0xff244EB3),
    Color(0xff3D54BE),
    Color(0xff635BC9),
    Color(0xff8C62D4),
    Color(0xffA967DC),
    Color(0xffBF6BE3),
  ];


  @override
  void initState() {
    // TODO: implement initState
    print("Lat..........................${lat.$}");
    print("Long.........................${long.$}");
    _scrollController.addListener(_scrollListener);
    _pageController.addListener(_pageListener);

    if (_useApiVideos) {
      // Use new API-based video feed
      _loadVideos();
    } else {
      // Use old YouTube Shorts implementation
      fetchShopData();
    }
    super.initState();
  }

  void _pageListener() {
    // Load more videos when scrolling near the end
    if (_pageController.hasClients) {
      final currentPage = _pageController.page?.round() ?? 0;
      if (currentPage >= _videos.length - 2 && _hasMoreVideos && !_isLoadingVideos) {
        _loadMoreVideos();
      }
    }
  }

  Future<void> _loadVideos() async {
    if (_isLoadingVideos) return;

    setState(() {
      _isLoadingVideos = true;
    });

    try {
      final response = await _videoRepository.getVideos(page: _currentPage);
      setState(() {
        if (_currentPage == 1) {
          _videos = response.data;
        } else {
          _videos.addAll(response.data);
        }
        _hasMoreVideos = response.meta != null &&
            response.meta!.currentPage! < response.meta!.lastPage!;
        _isLoadingVideos = false;
      });
    } catch (e) {
      print("Error loading videos: $e");
      setState(() {
        _isLoadingVideos = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load videos')),
      );
    }
  }

  Future<void> _loadMoreVideos() async {
    if (!_hasMoreVideos || _isLoadingVideos) return;

    setState(() {
      _currentPage++;
    });

    await _loadVideos();
  }


  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      if (!isPageFinish) {
        fetchShopData();
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _pageController.removeListener(_pageListener);
    _pageController.dispose();
    resetPage();
    super.dispose();
  }

  fetchShopData() async {
    if (bestSellerOffset == 0) {
      _shopList.clear();
    }
    // progressDialog.show();
    var shopResponse = await ShopRepository().getOfferBestSellerList(params: {
      "latitude": lat.$,
      "longitude": long.$,
      "offset": bestSellerOffset
    });
    print("shopResponse................");
    // _shopList.addAll(shopResponse.data);
    // progressDialog.hide();

    if (shopResponse.data.isEmpty) {
      isPageFinish = true;
    }

    _shopList.addAll(shopResponse.data);
    bestSellerOffset++;
    setState(() {});
  }

  void resetPage() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      bestSellerOffset = 0;
      isPageFinish = false;
      _shopList.clear();
      setState(() {});
    });
  }

  Future<void> share(String? link,
      {String? offerText,
      String? category,
      String? shopName,
      String? address,
      String? contact}) async {
    if (link == null || link.isEmpty) {
      CommonUtils.showRedToast("Link is unavailable or invalid", context);
    } else {
      final String message = '''
    ...Bestmart Offers Zone...
    
    Offer: ${offerText ?? "No offer available"}
    Category: ${category ?? "No category"}
    Shop Name: ${shopName ?? "No shop name"}
    Address: ${address ?? "No address"}
    Contact: ${contact ?? "No contact"}

    Find more details here: $link''';
      await Share.share(message);
    }
  }

  Future<List<BestSellerListByCategory>> getSubCategorySeller(
      {required String lat,
      required String long,
      required int subCategoryId}) async {
    Uri url =
        Uri.parse("https://bestmart.in/api/v2/seller/bestSellerListByCategory");
    Map<String, dynamic> parms = {
      "latitude": lat,
      "longitude": long,
      "offset": "",
      "sub_category_id": subCategoryId,
    };
    final response = await http.post(
      url,
      body: jsonEncode(parms),
      headers: {
        "App-Language": app_language.$,
        "Content-Type": "application/json"
      },
    );

    print('Response Status Code: ${response.statusCode}');
    print('Response Body: ${response.body}');

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      print('Parsed Data: $data');

      List<dynamic> jsonList = data['data'];

      _subCategorySellerList = jsonList
          .map((jsonItem) => BestSellerListByCategory.fromJson(jsonItem))
          .toList();

      print('SubCategorySellerList: $_subCategorySellerList');

      setState(() {});
    } else {
      print('Failed to load data');
    }
    return _subCategorySellerList;
  }

  Future<List<SearchInquirySuggestionResponse>> searchSubcategory(
      {required String keyword}) async {
    Uri url = Uri.parse("${AppConfig.BASE_URL}/searchSubCategory");
    final response = await http.post(
      url,
      body: jsonEncode({"keyword": keyword}),
      headers: {
        "App-Language": app_language.$,
        "Content-Type": "application/json"
      },
    );

    log('URL (getSearchSuggestionListResponse) : ${url}');
    log('Response : ${response.body}');
    if (response.body != null && response.body.startsWith("<!DOCTYPE html>")) {
      return [];
    }

    _subCategoryList = searchInquirySuggestionResponseFromJson(response.body);

    setState(() {});
    return _subCategoryList;
  }

  Widget _buildVideoPageView() {
    if (_useApiVideos) {
      // New API-based Reels feed
      if (_videos.isEmpty && _isLoadingVideos) {
        return Center(
          child: CircularProgressIndicator(),
        );
      }

      if (_videos.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.video_library_outlined, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                'No videos available',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          ),
        );
      }

      return PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: _videos.length + (_hasMoreVideos ? 1 : 0),
        onPageChanged: (index) {
          setState(() {
            _currentVideoIndex = index;
          });
          // Load more if near the end
          if (index >= _videos.length - 2 && _hasMoreVideos && !_isLoadingVideos) {
            _loadMoreVideos();
          }
        },
        itemBuilder: (BuildContext context, int index) {
          if (index >= _videos.length) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }

          return ReelsCard(
            key: ValueKey('reel_${_videos[index].id}'),
            video: _videos[index],
            onVideoChanged: () {
              // Refresh video data if needed
              setState(() {});
            },
          );
        },
      );
    } else {
      // Old YouTube Shorts implementation
      final shopsWithVideos = _shopList
          .where((shop) =>
              shop.youtubeShortsLink != null &&
              shop.youtubeShortsLink!.isNotEmpty)
          .toList();

      if (shopsWithVideos.isEmpty) {
        return Center(
          child: Text('No videos available'),
        );
      }

      return PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: shopsWithVideos.length,
        onPageChanged: (index) {
          setState(() {
            _currentVideoIndex = index;
          });
        },
        itemBuilder: (BuildContext context, int index) {
          final shopIndex = _shopList.indexOf(shopsWithVideos[index]);

          return YouTubeShortsCard(
            key: ValueKey('video_$index'),
            videoUrl: _shopList[shopIndex].youtubeShortsLink,
            description: _shopList[shopIndex].youtubeShortsDescription,
            shopName: _shopList[shopIndex].shopName,
            offerText: _shopList[shopIndex].todayOffer,
            category: _shopList[shopIndex].subcategoryNameList.isEmpty
                ? "Special offer"
                : _shopList[shopIndex].subcategoryNameList.join(' | '),
            address: _shopList[shopIndex].shopAddress,
            contact: _shopList[shopIndex].phone,
            rating: _shopList[shopIndex].shopRating?.toString() ?? '0',
          );
        },
      );
    }
  }

  void _showHeaderBottomSheet(BuildContext context) {
    // Get the first shop with video for the bottom sheet options
    final shopWithVideo = _shopList.firstWhere(
      (shop) =>
          shop.youtubeShortsLink != null && shop.youtubeShortsLink!.isNotEmpty,
      orElse: () =>
          _shopList.isNotEmpty ? _shopList.first : BestSellerDetails(),
    );

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                margin: EdgeInsets.only(top: 12, bottom: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              _buildBottomSheetItem(
                icon: Icons.description,
                title: 'Description',
                onTap: () {
                  Navigator.pop(context);
                  if (shopWithVideo.youtubeShortsDescription != null &&
                      shopWithVideo.youtubeShortsDescription!.isNotEmpty) {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('Description'),
                        content: Text(shopWithVideo.youtubeShortsDescription!),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text('Close'),
                          ),
                        ],
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('No description available')),
                    );
                  }
                },
              ),
              _buildBottomSheetItem(
                icon: Icons.location_on,
                title: 'Address',
                onTap: () {
                  Navigator.pop(context);
                  if (shopWithVideo.shopAddress != null &&
                      shopWithVideo.shopAddress!.isNotEmpty) {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('Address'),
                        content: Text(shopWithVideo.shopAddress!),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text('Close'),
                          ),
                        ],
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('No address available')),
                    );
                  }
                },
              ),
              _buildBottomSheetItem(
                icon: Icons.phone,
                title: 'Call',
                onTap: () async {
                  Navigator.pop(context);
                  if (shopWithVideo.phone != null &&
                      shopWithVideo.phone!.isNotEmpty) {
                    final call = Uri.parse('tel:${shopWithVideo.phone}');
                    if (await canLaunchUrl(call)) {
                      await launchUrl(call);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Could not make call')),
                      );
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('No contact number available')),
                    );
                  }
                },
              ),
              _buildBottomSheetItem(
                icon: Icons.directions,
                title: 'Direction',
                onTap: () async {
                  Navigator.pop(context);
                  if (shopWithVideo.shopAddress != null &&
                      shopWithVideo.shopAddress!.isNotEmpty) {
                    final url = Uri.parse(
                        'https://www.google.com/maps/dir/?api=1&destination=${Uri.encodeComponent(shopWithVideo.shopAddress!)}');
                    if (await canLaunchUrl(url)) {
                      await launchUrl(url,
                          mode: LaunchMode.externalApplication);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Could not open maps')),
                      );
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('No address available')),
                    );
                  }
                },
              ),
              _buildBottomSheetItem(
                icon: Icons.send,
                title: 'Send Inquiry',
                onTap: () {
                  Navigator.pop(context);
                  if (!is_logged_in.$) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                    return;
                  }
                  if (shopWithVideo.shopName != null &&
                      shopWithVideo.shopName!.isNotEmpty) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SendInquiryShop(
                          shopName: shopWithVideo.shopName!,
                          sellerId: shopWithVideo.id?.toString() ?? '',
                        ),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Shop information not available')),
                    );
                  }
                },
              ),
              _buildBottomSheetItem(
                icon: Icons.chat,
                title: 'Chat',
                onTap: () {
                  Navigator.pop(context);
                  if (!is_logged_in.$) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                    return;
                  }
                  if (shopWithVideo.id != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatView(
                          peerId: shopWithVideo.id.toString(),
                          name: shopWithVideo.shopName ?? '',
                          peerAvatar: shopWithVideo.shopLogo ?? '',
                          productName: '',
                        ),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text('Seller information not available')),
                    );
                  }
                },
              ),
              SizedBox(height: MediaQuery.of(context).padding.bottom + 10),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBottomSheetItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: MyTheme.accent_color),
      title: Text(title),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            // Header with Title, Search, and 3 Dots Menu
            Container(
              height: 50,
              decoration: BoxDecoration(
                color: Colors.transparent,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(width: 48), // Spacer for centering
                  Text(
                    'Offers',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(
                          Icons.search,
                          size: 24,
                          color: Colors.black,
                        ),
                        padding: EdgeInsets.all(8),
                        constraints: BoxConstraints(),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Filter(
                                selected_filter: "shop",
                                searchText: '',
                              ),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.more_vert,
                          size: 24,
                          color: Colors.black,
                        ),
                        padding: EdgeInsets.all(8),
                        constraints: BoxConstraints(),
                        onPressed: () {
                          _showHeaderBottomSheet(context);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (!_useApiVideos && _shopList.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 310),
                child: Center(
                  child: GifView.asset(
                    'assets/Offers.gif',
                    height: 200,
                  ),
                ),
              ),
            if (_useApiVideos ? _videos.isNotEmpty || _isLoadingVideos : _shopList.length != 0) ...[
              isSearchResult == false
                  ? Expanded(
                      child: _buildVideoPageView(),
                    )
                  : _subCategoryList.isEmpty && _subCategorySellerList.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.only(top: 310),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Image.asset(
                                    "assets/no_offer.png",
                                    height: 100,
                                  ),
                                  Text(
                                    "No any Offers for this category",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )
                      : _subCategorySellerList.isEmpty
                          ? Expanded(
                              child: ListView.builder(
                                itemCount: _subCategoryList.length,
                                shrinkWrap: true,
                                padding: EdgeInsets.only(
                                    top: 20, left: 20, right: 20),
                                itemBuilder: (BuildContext context, int index) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 10),
                                    child: GestureDetector(
                                      onTap: () {
                                        getSubCategorySeller(
                                                lat: lat.$,
                                                long: long.$,
                                                subCategoryId:
                                                    _subCategoryList[index]
                                                            .id ??
                                                        0)
                                            .whenComplete(() {
                                          _subCategoryList.clear();
                                          setState(() {});
                                        });

                                        print(
                                            "Tapped category name ::: ${_subCategoryList[index].query}");
                                        print(
                                            "Tapped category id ::: ${_subCategoryList[index].id}");
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.4),
                                              offset: const Offset(2.0, 2.0),
                                              blurRadius: 5.0,
                                              spreadRadius: 1.0,
                                            ),
                                          ],
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              height: 50,
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                color: Colors.white,
                                              ),
                                              child: Center(
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 8, right: 8),
                                                  child: Text(
                                                    _subCategoryList[index]
                                                            .query ??
                                                        '',
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                        fontSize: 16,
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            )
                          : SizedBox(),
            ],
            if (_subCategorySellerList.isNotEmpty) ...[
              Expanded(
                child: ListView.builder(
                    itemCount: _subCategorySellerList
                        .where((seller) =>
                            seller.youtubeShortsLink != null &&
                            seller.youtubeShortsLink!.isNotEmpty)
                        .length,
                    shrinkWrap: true,
                    padding: EdgeInsets.only(top: 20, left: 20, right: 20),
                    itemBuilder: (BuildContext context, int index) {
                      // Filter sellers with YouTube Shorts only
                      final sellersWithVideos = _subCategorySellerList
                          .where((seller) =>
                              seller.youtubeShortsLink != null &&
                              seller.youtubeShortsLink!.isNotEmpty)
                          .toList();

                      if (index >= sellersWithVideos.length) {
                        return SizedBox.shrink();
                      }

                      var seller = sellersWithVideos[index];

                      print('Seller..........: $seller');

                      List<List<Color>> colorSchemes = [
                        greenColors,
                        orangeColors,
                        purpleColors
                      ];
                      List<Color> colors =
                          colorSchemes[index % colorSchemes.length];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 25),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                offset: const Offset(5.0, 5.0),
                                blurRadius: 10.0,
                                spreadRadius: 2.0,
                              ),
                              BoxShadow(
                                color: Colors.white,
                                offset: const Offset(0.0, 0.0),
                                blurRadius: 0.0,
                                spreadRadius: 0.0,
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: 50,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(12),
                                      topLeft: Radius.circular(12)),
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment(0.8, 1),
                                    colors: colors,
                                    tileMode: TileMode.mirror,
                                  ),
                                ),
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        left: 8, right: 8),
                                    child: Text(
                                      seller?.subCategoryName?.first ?? '',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                              ),
                              // YouTube Shorts Video Card (Full Screen)
                              YouTubeShortsCard(
                                videoUrl: seller?.youtubeShortsLink,
                                description: seller?.youtubeShortsDescription,
                                shopName: seller?.shopName,
                                offerText: seller?.todayOffer,
                                category: seller?.subCategoryName?.first ?? '',
                                address: seller?.shopAddress,
                                contact: seller?.phone,
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
              )
            ]
          ],
        ),
      ),
    );
  }
}
