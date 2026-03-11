import 'dart:async';
import 'package:active_ecommerce_flutter/custom/common_functions.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/presenter/cart_counter.dart';
import 'package:active_ecommerce_flutter/providers/chat_provider.dart';
import 'package:active_ecommerce_flutter/repositories/main_repository.dart';
import 'package:active_ecommerce_flutter/screens/become_seller.dart';
import 'package:active_ecommerce_flutter/screens/chat_user_list.dart';
import 'package:active_ecommerce_flutter/screens/firebase_constant.dart';
import 'package:active_ecommerce_flutter/screens/home.dart';
import 'package:active_ecommerce_flutter/screens/profile.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:device_apps/device_apps.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../l10n/app_localizations.dart';
import 'package:gif_view/gif_view.dart';
import 'package:provider/provider.dart';
import 'package:route_transitions/route_transitions.dart';
import 'package:toast/toast.dart';
import 'package:url_launcher/url_launcher.dart';
import '../custom/toast_component.dart';
import '../fresh_page.dart';
import 'login.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class Main extends StatefulWidget {
  Main({Key? key, go_back = true}) : super(key: key);

  bool? go_back;
  static _MainState? _instance;

  @override
  _MainState createState() => _MainState();
  
  static void changeToOfferZoneTab() {
    _instance?.changeTab(4);
  }
}

class _MainState extends State<Main> {
  int _currentIndex = 0;
  Application? bestmartSellerApp;
  CartCounter counter = CartCounter();
  int newMessageCount = 0;
  var _children = [];
  Timer? _bottomSheetTimer;
  String? _latitude;
  String? _longitude;
  String? _address;
  
  // Method to change tab from external widgets
  void changeTab(int index) {
    if (mounted) {
      setState(() {
        _currentIndex = index;
      });
      onTapped(index);
    }
  }
  @override
  void initState() {
    super.initState();
    Main._instance = this;
    Future.microtask(() async {
      await _getCurrentLocationAndAddress();
    });
    _children = [
      Home(
        counter: counter,
      ),
      BecomeSeller(),
      ChatUserList(),
      Profile(),
      FreshPage(),
    ];
    popupBpLeadCondition();
    getInstalledApp();
    fetchAll();
  }
  
  @override
  void dispose() {
    if (Main._instance == this) {
      Main._instance = null;
    }
    super.dispose();
  }

  sendPopupResponse(
    BuildContext context,
    String response,
  ) async {
    // Check if location data is available, use default values if not
    String latitude = _latitude ?? "0";
    String longitude = _longitude ?? "0";
    String address = _address ?? "";

    var popupBpLeasBtnResponse = await MainRepository().popupBpLeasBtn(
      userResponse: response,
      latitude: latitude,
      longitude: longitude,
      address: address,
    );

    ToastComponent.showDialog(
      popupBpLeasBtnResponse.message,
      gravity: Toast.center,
      duration: Toast.lengthLong,
    );
    Navigator.of(context).pop();
  }

  void popupBpLeadCondition() async {
    try {
      var response = await MainRepository().getPopupBpLeadStatus();
      bool status = false;
      if (response["status"] is bool) {
        status = response["status"];
      } else if (response["status"] is int) {
        status = response["status"] == 1;
      }
      print("Popup BpLead Status: $status");
      if (!status) {
        _bottomSheetTimer?.cancel();
        _bottomSheetTimer = Timer(const Duration(seconds: 15), () {
          _showBottomSheet();
        });
      } else {
        print("Status true → BottomSheet skip");
      }
    } catch (e) {
      print("Error fetching popup-bplead-status: $e");
    }
  }

  void fetchAll() {
    getCartCount();
  }

  Future<void> getInstalledApp() async {
    List<Application> apps = await DeviceApps.getInstalledApplications();
    int index = apps
        .indexWhere((element) => element.packageName == "in.bestmart.seller");
    if (index != -1) {
      setState(() {
        bestmartSellerApp = apps[index];
      });
    }
  }

  void getCartCount() async {
    Provider.of<CartCounter>(context, listen: false).getCount();
  }

  Future<void> onTapped(int i) async {
    fetchAll();
    if (!is_logged_in.$ && (i == 2 || i == 1)) {
      Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
      return;
    }

    if (i == 3) {
      app_language_rtl.$
          ? slideLeftWidget(newPage: Profile(), context: context)
          : slideRightWidget(newPage: Profile(), context: context);
      return;
    }

    if (i == 4) {
      // Change tab to Offer Zone instead of navigating to new screen
      setState(() {
        _currentIndex = i;
      });
      return;
    }

    if (i == 1) {
      print("plz come bestmartSellerApp if");
      if (is_seller.$) {
        print('if come --- $bestmartSellerApp');
        if (bestmartSellerApp != null) {
          print('bestmartSellerApp open app --- ');
          await bestmartSellerApp?.openApp();
        } else {
          print("else come --- ");
          launchUrl(Uri.parse(
              "https://play.google.com/store/apps/details?id=in.bestmart.seller"));
        }
      } else {
        setState(() {
          _currentIndex = i;
        });
      }
    } else {
      setState(() {
        _currentIndex = i;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_currentIndex != 0) {
          fetchAll();
          setState(() {
            _currentIndex = 0;
          });
          return false;
        } else {
          CommonFunctions(context).appExitDialog();
        }
        return widget.go_back ?? false;
      },
      child: Directionality(
        textDirection:
            app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          extendBody: true,
          body: _children[_currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            onTap: onTapped,
            currentIndex: _currentIndex,
            backgroundColor: Colors.white.withOpacity(0.95),
            unselectedItemColor: Color.fromRGBO(168, 175, 179, 1),
            selectedItemColor: MyTheme.accent_color,
            selectedLabelStyle: TextStyle(
                fontWeight: FontWeight.w700,
                color: MyTheme.accent_color,
                fontSize: 12),
            unselectedLabelStyle: TextStyle(
                fontWeight: FontWeight.w400,
                color: Color.fromRGBO(168, 175, 179, 1),
                fontSize: 12),
            items: [
              BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Image.asset(
                    "assets/home.png",
                    color: _currentIndex == 0
                        ? Theme.of(context).colorScheme.secondary
                        : Color.fromRGBO(153, 153, 153, 1),
                    height: 16,
                  ),
                ),
                label: AppLocalizations.of(context)!
                    .main_screen_bottom_navigation_home,
              ),
              BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.only(top: 15),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            bottom: 4.0), // Adjust padding if necessary
                        child: Image.asset(
                          "assets/ic_seller_dashboard.png",
                          color: _currentIndex == 1
                              ? Theme.of(context).colorScheme.secondary
                              : Color.fromRGBO(153, 153, 153, 1),
                          height: 16,
                        ),
                      ),
                      Text(
                        is_seller.$ ? "Seller\nDashboard" : "Become\nSeller",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          height: 1.1,
                          fontWeight: _currentIndex == 1
                              ? FontWeight.w700
                              : FontWeight.w400,
                          color: _currentIndex == 1
                              ? MyTheme.accent_color
                              : Color.fromRGBO(168, 175, 179, 1),
                          fontSize: 12, // Adjust the size as necessary
                        ),
                      ),
                    ],
                  ),
                ),
                label: '', // We handle the label manually with Text widget
              ),
              // BottomNavigationBarItem(
              //   icon: Padding(
              //     padding: const EdgeInsets.only(bottom: 8.0),
              //     child: Image.asset(
              //       "assets/ic_seller_dashboard.png",
              //       color: _currentIndex == 1
              //           ? Theme.of(context).colorScheme.secondary
              //           : Color.fromRGBO(153, 153, 153, 1),
              //       height: 16,
              //     ),
              //   ),
              //   label: is_seller.$ ? "Seller Dashboard" : "Become Seller",
              // ),
              BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: StreamBuilder(
                    stream: ChatProvider().getMessageCount(),
                    builder:
                        (context, AsyncSnapshot<QuerySnapshot> asyncSnapshot) {
                      newMessageCount = 0;
                      if (asyncSnapshot.hasData) {
                        List<QueryDocumentSnapshot<Object?>>? docList =
                            asyncSnapshot.data?.docs;
                        docList?.forEach((element) {
                          Map mapElement = element.data() as Map;
                          if (mapElement.containsKey(
                              FirestoreConstants.newMessagesCountFromUser)) {
                            if (int.parse(mapElement[FirestoreConstants
                                        .newMessagesCountFromUser]
                                    .toString()) >
                                0) {
                              newMessageCount++;
                              print("New message count :: $newMessageCount");
                            }
                          }
                        });
                      }
                      return Stack(
                        children: [
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: Image.asset(
                              "assets/messages.png",
                              color: _currentIndex == 2
                                  ? Theme.of(context).colorScheme.secondary
                                  : Color.fromRGBO(153, 153, 153, 1),
                              height: 20,
                              fit: BoxFit.fitHeight,
                            ),
                          ),
                          if (newMessageCount > 0)
                            Positioned(
                              bottom: 2,
                              right: 28,
                              child: Container(
                                padding: EdgeInsets.all(5.0),
                                decoration: BoxDecoration(
                                  color: MyTheme.accent_color,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  "$newMessageCount",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10.0,
                                  ),
                                ),
                              ),
                            )
                        ],
                      );
                    },
                  ),
                ),
                label: AppLocalizations.of(context)!
                    .messenger_list_screen_messages,
              ),
              BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Image.asset(
                    "assets/profile.png",
                    color: _currentIndex == 3
                        ? Theme.of(context).colorScheme.secondary
                        : Color.fromRGBO(153, 153, 153, 1),
                    height: 16,
                  ),
                ),
                label: AppLocalizations.of(context)!
                    .main_screen_bottom_navigation_profile,
              ),
              BottomNavigationBarItem(
                  icon: Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: GifView.asset(
                      'assets/offers_new.gif',
                      height: 20,
                    ),
                  ),
                  label: 'Offer Zone'),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> configureOnMessageReceive() async {
    await FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) async {
      if (message != null) {
        print("Initial message received: ${message.data}");
      }
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      print("Message received: ${message.data}");
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
      print("Message opened from background: ${message.data}");
    });
  }

  Future<void> _getCurrentLocationAndAddress() async {
    print("Start getting location...");
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return;

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return;
      }
      if (permission == LocationPermission.deniedForever) return;

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);

      String address = "";
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        address =
            "${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.postalCode}, ${place.country}";
      }

      setState(() {
        _latitude = position.latitude.toString();
        _longitude = position.longitude.toString();
        _address = address;
      });

      print("Lat: $_latitude, Lng: $_longitude");
      print("Address: $_address");
    } catch (e) {
      print("Error: $e");
    }
  }

  void _showBottomSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      builder: (BuildContext context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            InkWell(
              onTap: () {
                sendPopupResponse(context, "nointerest");
              },
              child: const Text(
                "Not Interested",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.white,
                  decorationThickness: 2,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Icon(Icons.close_rounded,
                            color: Colors.transparent),
                        const Text(
                          'Franchise Opportunity',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            sendPopupResponse(context, "close");
                          },
                          child: CircleAvatar(
                            backgroundColor: MyTheme.accent_color,
                            radius: 14,
                            child: const Icon(
                              Icons.close_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                        ),
                        child: Image.asset(
                          "assets/popupBpLead_one.jpg",
                          fit: BoxFit.contain,
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: InkWell(
                          onTap: () {
                            sendPopupResponse(context, "interest");
                          },
                          child: Container(
                            color: Colors.green,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: const Center(
                              child: Text(
                                'Interested',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
