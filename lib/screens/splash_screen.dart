import 'dart:async';
import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/custom/device_info.dart';
import 'package:active_ecommerce_flutter/helpers/addons_helper.dart';
import 'package:active_ecommerce_flutter/helpers/auth_helper.dart';
import 'package:active_ecommerce_flutter/helpers/business_setting_helper.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/providers/chat_provider.dart';
import 'package:active_ecommerce_flutter/providers/locale_provider.dart';
import 'package:active_ecommerce_flutter/screens/registration.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_install_referrer/flutter_install_referrer.dart';
import 'package:geocoding/geocoding.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toast/toast.dart';
import 'package:app_links/app_links.dart';
import '../custom/toast_component.dart';
import '../helpers/app_preferences.dart';
import '../helpers/common_utils.dart';
import '../../l10n/app_localizations.dart';
import '../services/referral_service.dart';
import '../repositories/auth_repository.dart';
import '../ui_elements/auth_ui.dart';
import 'dart:developer';
import 'package:active_ecommerce_flutter/custom/input_decorations.dart';
import 'package:active_ecommerce_flutter/custom/intl_phone_input.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'login.dart';
import 'main.dart';
import 'otp.dart';
import 'package:geolocator/geolocator.dart';
import '../widgets/app_update_dialog.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with WidgetsBindingObserver {
  Future<void> _initPackageInfo() async {
    await PackageInfo.fromPlatform();
  }

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  String? referralCode;
  late StreamSubscription _sub;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    getPaymentFlag();
    _initPackageInfo();
    setDeviceToken();
    getDeviceInfo();
    requestNotificationPermission();
    // Disabled automatic install referrer code check - only use referral codes when user clicks a link
    // getInstallReferrerCode();
    _initUniLinks();
    _getLocationAndPincode();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _sub.cancel();
    super.dispose();
  }

  Future<void> _getLocationAndPincode() async {
    try {
      // Step 1: Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        print("Location services are disabled.");
        Geolocator.openLocationSettings();
        return;
      }

      // Step 2: Get current position (latitude and longitude)
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      print(
          "Fetched Location: Latitude: ${position.latitude}, Longitude: ${position.longitude}");

      // Step 3: Reverse geocoding (Get pincode from coordinates)
      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);

      if (placemarks.isNotEmpty) {
        Placemark placemark = placemarks.first;

        // Step 4: Extract pincode
        String? pincode = placemark.postalCode;
        if (pincode != null && pincode.isNotEmpty) {
          print("Pincode found: $pincode");

          // Step 5: Save location details (latitude, longitude, pincode) to SharedPreferences
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setDouble('latitude', position.latitude);
          await prefs.setDouble('longitude', position.longitude);
          await prefs.setString('pincode', pincode);

          // Update pincode in TextField
          setState(() {
            //_pincodeController.text = pincode; // Update TextField with pincode
            //_locationFetched = true; // Set location as fetched
          });

          // Step 6: Redirect to the next screen
          //_redirectToNextScreen();
        } else {
          print("Pincode not found.");
          setState(() {
            //_pincodeController.text = "Pincode not available";
          });
        }
      } else {
        print("No placemarks found.");
        setState(() {
          //_pincodeController.text = "No address found";
        });
      }
    } catch (e) {
      // Handle any errors
      print("Error fetching location or geocoding: $e");
      setState(() {
        //_pincodeController.text = "Error fetching pincode";
      });
    }
  }

  Future<String?> getInstallReferrerCode() async {
    try {
      final referrerDetails = await InstallReferrer.app;
      print('Install referrer details: $referrerDetails');
      String? referralCode = referrerDetails.referrer.name;
      print('Install referrer name: $referralCode');
      // Extract referral code from the referrer data
      if (referralCode.isNotEmpty) {
        // Check if the referrer data contains a URL with referral code
        String? extractedCode = _extractReferralCodeFromReferrer(referralCode);

        if (extractedCode != null && extractedCode.isNotEmpty) {
          await _saveReferralCode(extractedCode);
          CommonUtils.showGreenToast(
              "Referrer code received => $extractedCode", context);
          return extractedCode;
        } else {
          // If no specific referral code found, use the referrer name as is
          await _saveReferralCode(referralCode);
          CommonUtils.showGreenToast(
              "Referrer code received => $referralCode", context);
          return referralCode;
        }
      }
      return null;
    } catch (e) {
      print('Error getting install referrer: $e');
      return null;
    }
  }

  String? _extractReferralCodeFromReferrer(String referrerData) {
    try {
      print('Extracting referral code from referrer data: $referrerData');

      // Support both old and new formats:
      // NEW: https://bestmart.in/referral?code=CODE
      // OLD: https://bmrt.in/referral/CODE

      if (referrerData.contains('://')) {
        final uri = Uri.parse(referrerData);

        // Check for new format: https://bestmart.in/referral?code=CODE
        if (uri.host == 'bestmart.in' &&
            uri.pathSegments.isNotEmpty &&
            uri.pathSegments.first == 'referral' &&
            uri.queryParameters.containsKey('code')) {
          final code = uri.queryParameters['code'];
          print('Found referral code in new format: $code');
          return code;
        }
        // Check for old format: https://bmrt.in/referral/CODE
        else if (uri.host == 'bmrt.in' &&
            uri.pathSegments.isNotEmpty &&
            uri.pathSegments.first == 'referral' &&
            uri.pathSegments.length >= 2) {
          final code = uri.pathSegments[1];
          print('Found referral code in old format: $code');
          return code;
        }
      }

      print('No valid referral code found in referrer data: $referrerData');
      return null;
    } catch (e) {
      print('Error extracting referral code from referrer: $e');
      return null;
    }
  }

  Future<void> _initUniLinks() async {
    // Get the initial link (if the app was opened via a link)
    try {
      final initialLink = await AppLinks().getInitialLink();
      print('Initial link received: $initialLink');
      if (initialLink != null) {
        _handleReferralLink(initialLink.toString());
      }
    } catch (e) {
      print('Failed to get initial link: $e');
    }

    // Listen for future links
    _sub = AppLinks().uriLinkStream.listen((Uri? link) {
      print('Link stream received: $link');
      if (link != null) {
        _handleReferralLink(link.toString());
      }
    }, onError: (err) {
      print('Link stream error: $err');
    });
  }

  void _handleReferralLink(String? link) async {
    if (link == null) {
      print('Received null link.');
      return;
    }

    print('Processing link: $link');

    try {
      final uri = Uri.parse(link);
      String? referralCode = null;

      // Check for new shareReferral API endpoint format: https://bestmart.in/api/s/CODE
      if (uri.host == 'bestmart.in' &&
          uri.pathSegments.length >= 3 &&
          uri.pathSegments[0] == 'api' &&
          uri.pathSegments[1] == 's') {
        referralCode = uri.pathSegments[2];
        print('Found referral code in new shareReferral API format: $referralCode');
        
        // Track the referral link click with IPv6 address
        if (referralCode != null && referralCode.isNotEmpty) {
          await ReferralService.trackReferralLinkClick(referralCode);
        }
      }
      // Legacy support for old format: https://bestmart.in/api/v2/shareReferral?referral_code=CODE
      else if (uri.host == 'bestmart.in' &&
          uri.pathSegments.length >= 3 &&
          uri.pathSegments[0] == 'api' &&
          uri.pathSegments[1] == 'v2' &&
          uri.pathSegments[2] == 'shareReferral' &&
          uri.queryParameters.containsKey('referral_code')) {
        referralCode = uri.queryParameters['referral_code'];
        print('Found referral code in old shareReferral API format: $referralCode');
        
        // Track the referral link click with IPv6 address
        if (referralCode != null && referralCode.isNotEmpty) {
          await ReferralService.trackReferralLinkClick(referralCode);
        }
      }
      // Support both old and new formats:
      // NEW: https://bestmart.in/referral?code=CODE
      // OLD: https://bmrt.in/referral/CODE
      // Check for new format: https://bestmart.in/referral?code=CODE
      else if (uri.host == 'bestmart.in' &&
          uri.pathSegments.isNotEmpty &&
          uri.pathSegments.first == 'referral' &&
          uri.queryParameters.containsKey('code')) {
        referralCode = uri.queryParameters['code'];
        print('Found referral code in new format: $referralCode');
        
        // Track the referral link click with IPv6 address
        if (referralCode != null && referralCode.isNotEmpty) {
          await ReferralService.trackReferralLinkClick(referralCode);
        }
      }
      // Check for old format: https://bmrt.in/referral/CODE
      else if (uri.host == 'bmrt.in' &&
          uri.pathSegments.isNotEmpty &&
          uri.pathSegments.first == 'referral' &&
          uri.pathSegments.length >= 2) {
        referralCode = uri.pathSegments[1];
        print('Found referral code in old format: $referralCode');
        
        // Track the referral link click with IPv6 address
        if (referralCode != null && referralCode.isNotEmpty) {
          await ReferralService.trackReferralLinkClick(referralCode);
        }
      }

      // Validate and store referral code in memory only (dynamic, not saved to SharedPreferences)
      if (referralCode != null && referralCode.isNotEmpty) {
        setState(() {
          this.referralCode = referralCode;
        });
        // Don't save to SharedPreferences - keep it dynamic
        // Only use when navigating to registration screen
        print('Referral code captured dynamically: $referralCode (not saved to storage)');
      } else {
        print('No valid referral code found in link: $link');
      }
    } catch (e) {
      print('Error parsing link: $e');
    }
  }

  Future<void> _saveReferralCode(String refCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('referral_code', refCode);
    print("Referral code saved: $refCode");
  }

  void getDeviceInfo() async {
    try {
      // Check if running on iOS simulator
      final bool isIOSSimulator = !kIsWeb &&
          defaultTargetPlatform == TargetPlatform.iOS &&
          !WidgetsBinding.instance.window.devicePixelRatio.isFinite;

      if (isIOSSimulator) {
        printf("Running on iOS simulator - Firebase token not available");
        device_token.$ = 'ios_simulator_dummy_token';
        device_token.save();
        return;
      }

      String? token = await _firebaseMessaging.getToken();
      if (token != null) {
        printf("Firebase token: $token");
        device_token.$ = token;
        device_token.save();
      }
    } catch (e) {
      printf("Error getting Firebase token: $e");
    }

    _firebaseMessaging.onTokenRefresh.listen((event) {
      printf("Firebase token refreshed: $event");
      device_token.$ = event;
      device_token.save();
    });
  }

  Future<void> setDeviceToken() async {
    try {
      // Check if running on iOS simulator
      final bool isIOSSimulator = !kIsWeb &&
          defaultTargetPlatform == TargetPlatform.iOS &&
          !WidgetsBinding.instance.window.devicePixelRatio.isFinite;

      if (isIOSSimulator) {
        CommonUtils.printf(
            "Running on iOS simulator - Firebase token not available");
        AppPreference().setDeviceToken('ios_simulator_dummy_token');
        return;
      }

      String? token = await _firebaseMessaging.getToken();

      if (token != null && token.isNotEmpty) {
        CommonUtils.printf("Firebase token: $token");
        AppPreference().setDeviceToken(token);
      } else {
        CommonUtils.printf("Firebase token is null or empty");
        AppPreference().setDeviceToken('no_token_available');
      }
    } catch (error) {
      CommonUtils.printf("Error getting Firebase token: $error");
      AppPreference().setDeviceToken('error_getting_token');
    }

    _firebaseMessaging.onTokenRefresh.listen((event) {
      CommonUtils.printf("Token Refreshed: $event");
      AppPreference().setDeviceToken(event);
    });
  }

  void requestNotificationPermission() async {
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      await _firebaseMessaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
    }
  }

  void getPaymentFlag() {
    ChatProvider chatProvider = ChatProvider();
    chatProvider.getPaymentSettings();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: getSharedValueHelperData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          // Ensure the widget is still mounted before proceeding
          if (!mounted) return splashScreen();

          Future.delayed(Duration(seconds: 3)).then((value) async {
            // Check again if the widget is still mounted before accessing context
            if (!mounted) return;

            // Check for app updates before navigating
            bool shouldNavigate = await AppUpdateService.checkForUpdate(context);
            
            // Only navigate if no update is required or update dialog was dismissed
            if (!mounted) return;
            if (!shouldNavigate) return;

            Provider.of<LocaleProvider>(context, listen: false)
                .setLocale(app_mobile_language.$);
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) {
                return is_logged_in.$ == true
                    ? Main(go_back: false)
                    : VerifyUser(referralCode: referralCode);
              }
                  // Main(go_back: false),
                  ),
              (route) => false,
            );
          });
        }
        return splashScreen();
      },
    );
  }

  Widget splashScreen() {
    return Container(
      width: DeviceInfo(context).height,
      height: DeviceInfo(context).height,
      color: MyTheme.splash_screen_color,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.asset(
              'assets/app_splash_logo.png',
              width: MediaQuery.of(context).size.height * 0.2,
            ),
          ),
          SizedBox(height: 8),
          DefaultTextStyle(
            style: const TextStyle(fontSize: 14, color: Colors.black),
            child: AnimatedTextKit(isRepeatingAnimation: false, animatedTexts: [
              TyperAnimatedText('Authorized Partner – MEPMA, AP Govt.',
                  speed: Duration(milliseconds: 50)),
            ]),
          ),
        ],
      ),
    );
  }

  Future<String> getSharedValueHelperData() async {
    access_token.load().whenComplete(() {
      AuthHelper().fetch_and_set();
    });
    AddonsHelper().setAddonsData();
    BusinessSettingHelper().setBusinessSettingData();
    await app_language.load();
    await app_mobile_language.load();
    await app_language_rtl.load();

    // print("new splash screen ${app_mobile_language.$}");
    // print("new splash screen app_language_rtl ${app_language_rtl.$}");

    return app_mobile_language.$;
  }
}

class VerifyUser extends StatefulWidget {
  final String? referralCode;
  const VerifyUser({super.key, this.referralCode});

  @override
  State<VerifyUser> createState() => _VerifyUserState();
}

class _VerifyUserState extends State<VerifyUser> {
  final TextEditingController _phoneNumberController = TextEditingController();
  PhoneNumber phoneCode = PhoneNumber(isoCode: 'IN', dialCode: "+91");
  String _phone = "";
  String _login_by = "phone";
  bool _showShgButton = true;

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.white,
        statusBarIconBrightness: Brightness.light));
    final _screen_width = MediaQuery.of(context).size.width;
    return AuthScreen.buildScreen(
        context,
        "${AppLocalizations.of(context)!.welcome} " + AppConfig.app_name,
        buildBody(context, _screen_width),
        showShgButton: _showShgButton);
  }

  VerifyUser() async {
    var deviceToken = await AppPreference().getDeviceToken();
    if (_login_by == 'phone' && _phone.isEmpty) {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.login_screen_phone_warning,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    } else if (deviceToken == null || deviceToken.isEmpty) {
      ToastComponent.showDialog("Device token not found",
          gravity: Toast.center, duration: Toast.lengthLong);
      return;
    }
    showProgressDialog();

    try {
      var verifyUserResponse = await AuthRepository()
          .verifyUserResponse(phone: _phoneNumberController.text);
      hideProgressDialog();

      print('User Data Response ========> :- ${verifyUserResponse.result}');

      if (verifyUserResponse.message == "User Already registered") {
        is_logged_in.$ = true;
        is_logged_in.save();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
              builder: (context) => Login(number: _phoneNumberController.text)),
        );
        print("User verified successfully: ${verifyUserResponse.message}");
      } else {
        if (verifyUserResponse.message ==
                "Otp send to your mobile number successfully" ||
            verifyUserResponse.message == "mobile number is not verified ") {
          access_token.$ = verifyUserResponse.user?.accessToken ?? '';
          access_token.save();
          // Handle successful signup response
          ToastComponent.showDialog(
              verifyUserResponse.message ?? "Unknown message",
              gravity: Toast.center,
              duration: Toast.lengthLong);
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context) {
            return Otp(
              verify_by: "phone",
              user_id: verifyUserResponse.user?.id ?? 0,
              phone: _phoneNumberController.text,
              isSHGMember: false,
            );
          }));
        } else {
          is_logged_in.$ = true;
          is_logged_in.save();
          access_token.$ = verifyUserResponse.user?.accessToken ?? '';
          access_token.save();
          ToastComponent.showDialog(verifyUserResponse.message ?? '',
              gravity: Toast.center, duration: Toast.lengthLong);
          // Navigate to signup screen
          // Pass referral code only if user clicked a referral link (dynamic)
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) => Registration(
                      number: _phoneNumberController.text,
                      isSHGMember: false,
                      id: verifyUserResponse.user?.id ?? 0,
                      referralCode: widget.referralCode, // Only passed when link is clicked
                    )), // Replace with your actual signup screen widget
          );
        }
        print("Verification failed: ${verifyUserResponse.message}");
      }
    } catch (e) {
      hideProgressDialog();
      print("An error occurred: $e");
      ToastComponent.showDialog("An error occurred: $e",
          gravity: Toast.center, duration: Toast.lengthLong);
    }
  }

  Widget buildBody(BuildContext context, double _screen_width) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.white,
        statusBarIconBrightness: Brightness.light));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: _screen_width * (3 / 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      height: 36,
                      child: CustomInternationalPhoneNumberInput(
                        onInputChanged: (PhoneNumber number) {
                          log(number.phoneNumber ?? '');
                          setState(() {
                            _phone = number.phoneNumber ?? '';
                          });
                        },
                        onInputValidated: (bool value) {
                          log("$value");
                        },
                        selectorConfig: SelectorConfig(
                          selectorType: PhoneInputSelectorType.DIALOG,
                        ),
                        ignoreBlank: false,
                        autoValidateMode: AutovalidateMode.disabled,
                        selectorTextStyle: TextStyle(color: MyTheme.font_grey),
                        textStyle: TextStyle(color: MyTheme.font_grey),
                        initialValue: phoneCode,
                        textFieldController: _phoneNumberController,
                        formatInput: true,
                        keyboardType: TextInputType.numberWithOptions(
                            signed: true, decimal: true),
                        inputDecoration:
                            InputDecorations.buildInputDecoration_phone(
                                hintText: "XXX XXX XXX"),
                        onSaved: (PhoneNumber number) {
                          log('On Saved: $number');
                        },
                      ),
                    ),
                    SizedBox(height: 10.0),
                    Padding(
                      padding: const EdgeInsets.only(top: 30.0),
                      child: Container(
                        height: 45,
                        decoration: BoxDecoration(
                            border: Border.all(
                                color: MyTheme.textfield_grey, width: 1),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(12.0))),
                        child: TextButton(
                          style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              backgroundColor: MyTheme.accent_color,
                              disabledBackgroundColor: MyTheme.grey_153,
                              minimumSize:
                                  Size(MediaQuery.of(context).size.width, 50.0),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6.0),
                                  side: BorderSide(
                                      color: MyTheme.accent_color,
                                      width: 0.0))),
                          child: Text(
                            AppLocalizations.of(context)!.verify_user,
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w600),
                          ),
                          onPressed: () {
                            VerifyUser();
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _phoneNumberController.dispose();
    super.dispose();
  }
}
