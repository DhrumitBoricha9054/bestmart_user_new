import 'dart:convert';
import 'dart:developer';

import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/custom/device_info.dart';
import 'package:active_ecommerce_flutter/custom/input_decorations.dart';
import 'package:active_ecommerce_flutter/custom/intl_phone_input.dart';
import 'package:active_ecommerce_flutter/custom/toast_component.dart';
import 'package:active_ecommerce_flutter/data_model/search_location_master.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/repositories/auth_repository.dart';
import 'package:active_ecommerce_flutter/screens/common_webview_screen.dart';
import 'package:active_ecommerce_flutter/screens/search_pincodes_view.dart';
import 'package:active_ecommerce_flutter/ui_elements/auth_ui.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../l10n/app_localizations.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toast/toast.dart';
import 'package:validators/validators.dart';
import '../helpers/shared_value_helper.dart';
import '../providers/chat_provider.dart';
import '../repositories/profile_repository.dart';
import '../services/referral_service.dart';
import 'main.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;

class Registration extends StatefulWidget {
  Registration(
      {Key? key,
      required this.number,
      this.isSHGMember = false,
      required this.id,
      this.referralCode})
      : super(key: key);
  final String number;
  final int id;
  final bool isSHGMember;
  final String? referralCode; // Only passed when user clicks a referral link

  @override
  _RegistrationState createState() => _RegistrationState();
}

class _RegistrationState extends State<Registration> {
  String initialCountry = 'IN';
  PhoneNumber phoneCode = PhoneNumber(isoCode: 'IN', dialCode: "+91");

  String _phone = "";
  bool _isAgree = false;
  LocationDetails pincodeDetails = LocationDetails();

  //controllers
  TextEditingController _nameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _phoneNumberController = TextEditingController();
  TextEditingController _pincodeController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  TextEditingController _passwordConfirmController = TextEditingController();
  TextEditingController _shgController = TextEditingController();
  String? _referralCode;

  @override
  void initState() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.bottom]);
    super.initState();
    _loadReferralCode();
    _phoneNumberController.text = widget.number;
    print("referral code: ${referral_code.$.toString()}");
    _checkLocationPermission();
    print(widget.isSHGMember);
    print(widget.isSHGMember);
    print(widget.isSHGMember);
    print(widget.isSHGMember);
    print(widget.isSHGMember);
    print(widget.isSHGMember);
  }

  Future<void> _checkLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      LocationPermission requestedPermission =
          await Geolocator.requestPermission();
      if (requestedPermission == LocationPermission.denied) {
        Geolocator.openLocationSettings();
        return;
      }
    }
    _getLocationAndPincode();
  }

  Future<void> _getLocationAndPincode() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        print("Location services are disabled.");
        Geolocator.openLocationSettings();
        return;
      }
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      print(
          "Fetched Location: Latitude: ${position.latitude}, Longitude: ${position.longitude}");

      List<Placemark> placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);

      if (placemarks.isNotEmpty) {
        Placemark placemark = placemarks.first;
        String? pincode = placemark.postalCode;
        if (pincode != null && pincode.isNotEmpty) {
          print("Pincode found: $pincode");
          setState(() {
            _pincodeController.text = pincode;
          });
        } else {
          print("Pincode not found.");
          setState(() {
            _pincodeController.text = "Pincode not available";
          });
        }
      } else {
        print("No placemarks found.");
        setState(() {
          _pincodeController.text = "No address found";
        });
      }
    } catch (e) {
      print("Error fetching location or geocoding: $e");
      setState(() {
        _pincodeController.text = "Error fetching pincode";
      });
    }
  }

  Future<void> _loadReferralCode() async {
    // Clear ALL referral codes from SharedPreferences and ReferralHelper
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('referral_code');
    await prefs.remove('referral_code_from_url');
    await prefs.remove('referral_code_used');
    await prefs.remove('referral_code_source');
    
    // Also clear via ReferralHelper
    try {
      await ReferralService.clearAllReferralData();
    } catch (e) {
      print("Error clearing referral data: $e");
    }
    
    // ONLY use referral code if it was explicitly passed as a parameter (from link click)
    // Don't load from SharedPreferences - make it completely dynamic
    String? code = widget.referralCode;
    
    // Clean the referral code if provided
    if (code != null && code.isNotEmpty) {
      String cleanedCode = code.trim();
      
      // Try to decode if it's a JSON string
      try {
        if (cleanedCode.startsWith('"') && cleanedCode.endsWith('"')) {
          cleanedCode = jsonDecode(cleanedCode) as String;
        }
      } catch (e) {
        // If decoding fails, just remove quotes manually
        if ((cleanedCode.startsWith('"') && cleanedCode.endsWith('"')) ||
            (cleanedCode.startsWith("'") && cleanedCode.endsWith("'"))) {
          cleanedCode = cleanedCode.substring(1, cleanedCode.length - 1);
        }
      }
      
      // Final trim
      cleanedCode = cleanedCode.trim();
      
      if (cleanedCode.isEmpty) {
        code = null;
      } else {
        code = cleanedCode;
      }
    } else {
      // Explicitly set to null if not provided
      code = null;
    }
    
    setState(() {
      _referralCode = code;
    });
    print("Referral code loaded: $_referralCode (from parameter: ${widget.referralCode ?? 'null'})");
    
    // Double check: If widget.referralCode is null, ensure _referralCode is also null
    if (widget.referralCode == null) {
      setState(() {
        _referralCode = null;
      });
      print("Forced referral code to null - no parameter provided");
    }
  }

  // Future<void> _loadReferralCode() async {
  //   try {
  //     // Force check for referral codes first
  //     await ReferralService.forceCheckAllReferralSources();
  //
  //     // Get referral code from the referral service
  //     final referralCode =
  //         await ReferralService.getReferralCodeForRegistration();
  //     setState(() {
  //       _referralCode = referralCode;
  //     });
  //     print("Loaded referral code: $_referralCode");
  //   } catch (e) {
  //     print("Error loading referral code: $e");
  //     setState(() {
  //       _referralCode = null;
  //     });
  //   }
  // }

  @override
  void dispose() {
    //before going to other screen show statusbar
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom]);
    super.dispose();
  }

  // Get device IP address (prefer IPv6, fallback to IPv4)
  Future<String> _getIpAddress() async {
    String? ipv6Address;
    String? ipv4Address;
    
    try {
      // Try to get IPv6 address from api6.ipify.org (IPv6 specific endpoint)
      try {
        final response = await http.get(Uri.parse('https://api6.ipify.org?format=json'))
            .timeout(Duration(seconds: 5));
        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          String ip = data['ip'] ?? '';
          // Verify it's an IPv6 address (contains colons)
          if (ip.contains(':')) {
            ipv6Address = ip;
            print('IPv6 address found: $ipv6Address');
          }
        }
      } catch (e) {
        print('Error getting IPv6 from api6.ipify.org: $e');
      }
      
      // Fallback: Try api64.ipify.org which prefers IPv6
      if (ipv6Address == null) {
        try {
          final fallbackResponse = await http.get(Uri.parse('https://api64.ipify.org?format=json'))
              .timeout(Duration(seconds: 5));
          if (fallbackResponse.statusCode == 200) {
            final data = jsonDecode(fallbackResponse.body);
            String ip = data['ip'] ?? '';
            // Check if it's IPv6 (contains colons) or IPv4
            if (ip.contains(':')) {
              ipv6Address = ip;
              print('IPv6 address found from api64: $ipv6Address');
            } else if (ip.isNotEmpty) {
              ipv4Address = ip;
              print('IPv4 address found from api64: $ipv4Address');
            }
          }
        } catch (e) {
          print('Error getting IP from api64.ipify.org: $e');
        }
      }
      
      // Try icanhazip.com as last resort
      if (ipv6Address == null && ipv4Address == null) {
        try {
          final icanhazipResponse = await http.get(Uri.parse('https://icanhazip.com'))
              .timeout(Duration(seconds: 5));
          if (icanhazipResponse.statusCode == 200) {
            String ip = icanhazipResponse.body.trim();
            if (ip.contains(':')) {
              ipv6Address = ip;
              print('IPv6 address found from icanhazip: $ipv6Address');
            } else if (ip.isNotEmpty) {
              ipv4Address = ip;
              print('IPv4 address found from icanhazip: $ipv4Address');
            }
          }
        } catch (e) {
          print('Error getting IP from icanhazip.com: $e');
        }
      }
      
      // Try regular ipify.org for IPv4 as final fallback
      if (ipv6Address == null && ipv4Address == null) {
        try {
          final ipv4Response = await http.get(Uri.parse('https://api.ipify.org?format=json'))
              .timeout(Duration(seconds: 5));
          if (ipv4Response.statusCode == 200) {
            final data = jsonDecode(ipv4Response.body);
            String ip = data['ip'] ?? '';
            if (ip.isNotEmpty) {
              ipv4Address = ip;
              print('IPv4 address found from api.ipify.org: $ipv4Address');
            }
          }
        } catch (e) {
          print('Error getting IPv4 from api.ipify.org: $e');
        }
      }
      
      // Return IPv6 if available, otherwise IPv4, otherwise empty string
      if (ipv6Address != null) {
        print('Returning IPv6 address: $ipv6Address');
        return ipv6Address;
      } else if (ipv4Address != null) {
        print('Returning IPv4 address (IPv6 not available): $ipv4Address');
        return ipv4Address;
      } else {
        print('No IP address could be retrieved');
        return '';
      }
    } catch (e) {
      print('Error getting IP address: $e');
      return '';
    }
  }

  onPressUpdate() async {
    var name = _nameController.text.toString();
    var email = _emailController.text.toString();
    var phone = _phoneNumberController.text.toString();
    var password = _passwordController.text.toString();
    var pincode = _pincodeController.text.toString();
    var password_confirm = _passwordConfirmController.text.toString();
    var referralCode = _referralCode;
    var shgNumber = _shgController.text.toString();
    var shgMember = widget.isSHGMember ? "yes" : "no";

    print(".............$name");
    print(".............$email");
    print(".............${phone.length}");
    print(".............$password");
    print(".............$password_confirm");
    print(".............$referralCode");
    print(".............$pincode");
    print(".............$shgNumber");
    print(".............$shgMember");

    if (name == "") {
      // Handle empty name
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.registration_screen_name_warning,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    } else if (email == "" || !isEmail(email)) {
      // Handle invalid or empty email
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.registration_screen_email_warning,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    } else if (phone == "" || phone.trim().length < 10) {
      // Handle invalid or empty phone number
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.registration_screen_phone_warning,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    }
    // else if (selectedPincode == null) {
    //   // Handle missing pincode details
    //   ToastComponent.showDialog("Please enter pincode details",
    //       gravity: Toast.center, duration: Toast.lengthLong);
    //   return;
    // }
    else if (pincode == "") {
      // Handle missing pincode details
      Geolocator.openLocationSettings();
      ToastComponent.showDialog("Please enter pincode details",
          gravity: Toast.center, duration: Toast.lengthLong);
      return;
    } else if (password == "") {
      // Handle empty password
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.registration_screen_password_warning,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    } else if (password_confirm == "") {
      // Handle empty password confirmation
      ToastComponent.showDialog(
          AppLocalizations.of(context)!
              .registration_screen_password_confirm_warning,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    } else if (password.length < 6) {
      // Handle password length less than 6 characters
      ToastComponent.showDialog(
          AppLocalizations.of(context)!
              .registration_screen_password_length_warning,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    } else if (password != password_confirm) {
      // Handle password and confirm password mismatch
      ToastComponent.showDialog(
          AppLocalizations.of(context)!
              .registration_screen_password_match_warning,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    } else if (pincode == "") {
      ToastComponent.showDialog("Please select pincode",
          gravity: Toast.center, duration: Toast.lengthLong);
      return;
    }
    // else if (pincodeDetails.pincode == null) {
    //   // Handle missing pincode selection
    //   ToastComponent.showDialog("Please select pincode",
    //       gravity: Toast.center, duration: Toast.lengthLong);
    //   return;
    // }
    // Get IP address
    String ipAddress = await _getIpAddress();
    print("IP Address: $ipAddress");
    
    // Build post body - always include referral_code field
    // If no referral code provided, send empty string (server might require the field)
    Map<String, dynamic> postBodyMap = {
      "name": "${name}",
      "phone": "+91${phone.toString().replaceAll(' ', '')}",
      "email": email,
      "password": "$password",
      //"pincode": pincodeDetails.pincode,
      "pincode": pincode,
      "city": pincodeDetails.city,
      "shg_id_no": shgNumber,
      "shg_member": widget.isSHGMember ? "no" : "yes",
      "district": pincodeDetails.district,
      "state": pincodeDetails.state,
      "latitude": pincodeDetails.latitude,
      "longitude": pincodeDetails.longitude,
      "referral_code": "", // Default to empty string - server might require the field
      "ip_address": ipAddress, // Add IP address
    };
    
    // ONLY set referral_code if widget.referralCode was explicitly passed as parameter
    // If not provided, keep it as empty string
    if (widget.referralCode != null && widget.referralCode!.trim().isNotEmpty) {
      // A referral code was passed as parameter - clean and use it
      String cleanedCode = widget.referralCode!.trim();
      
      // Try to decode if it's a JSON string
      try {
        if (cleanedCode.startsWith('"') && cleanedCode.endsWith('"')) {
          cleanedCode = jsonDecode(cleanedCode) as String;
        }
      } catch (e) {
        // If decoding fails, just remove quotes manually
        if ((cleanedCode.startsWith('"') && cleanedCode.endsWith('"')) ||
            (cleanedCode.startsWith("'") && cleanedCode.endsWith("'"))) {
          cleanedCode = cleanedCode.substring(1, cleanedCode.length - 1);
        }
      }
      
      // Final trim and validation
      cleanedCode = cleanedCode.trim();
      
      // Only set if code is still valid after cleaning
      if (cleanedCode.isNotEmpty) {
        postBodyMap["referral_code"] = cleanedCode;
        print("Adding referral code to request: $cleanedCode");
      } else {
        print("Referral code was empty after cleaning, using empty string");
        postBodyMap["referral_code"] = "";
      }
    } else {
      // No referral code parameter provided - use empty string
      print("No referral code parameter provided, using empty string");
      postBodyMap["referral_code"] = "";
    }
    
    var post_body = jsonEncode(postBodyMap);

    print("+91${phone.toString().replaceAll(' ', '')}");

    // log('Parameter............. : ${post_body}');

    var profileUpdateResponse = await ProfileRepository()
        .getProfileUpdateResponse(post_body: post_body);

    if (profileUpdateResponse.result == false) {
      ToastComponent.showDialog(profileUpdateResponse.message,
          gravity: Toast.center, duration: Toast.lengthLong);
    } else {
      ToastComponent.showDialog(profileUpdateResponse.message,
          gravity: Toast.center, duration: Toast.lengthLong);

      // Mark referral code as used after successful registration
      if (_referralCode != null && _referralCode!.isNotEmpty) {
        await ReferralService.markReferralCodeAsUsed();
      }

      user_name.$ = name;
      user_phone.$ = _phoneNumberController.text;
      user_email.$ = email;
      ChatProvider chatProvider = ChatProvider();
      chatProvider.updateUserInfo();
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return Main();
      }));
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final _screen_height = MediaQuery.of(context).size.height;
    final _screen_width = MediaQuery.of(context).size.width;
    return widget.isSHGMember == true
        ? AuthScreenSHG.buildScreen(
            context,
            "${AppLocalizations.of(context)!.registration_screen_join} " +
                AppConfig.app_name,
            buildBody(context, _screen_width))
        : AuthScreen.buildScreen(
            context,
            "${AppLocalizations.of(context)!.registration_screen_join} " +
                AppConfig.app_name,
            buildBody(context, _screen_width));
  }

  Column buildBody(BuildContext context, double _screen_width) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: _screen_width * (3 / 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Text(
                  AppLocalizations.of(context)!.registration_screen_name,
                  style: TextStyle(
                      color: MyTheme.accent_color, fontWeight: FontWeight.w600),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Container(
                  height: 36,
                  child: TextField(
                    controller: _nameController,
                    autofocus: false,
                    decoration: InputDecorations.buildInputDecoration_1(
                        hintText: "Enter Name"),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Text(
                  AppLocalizations.of(context)!.registration_screen_phone,
                  style: TextStyle(
                      color: MyTheme.accent_color, fontWeight: FontWeight.w600),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      height: 36,
                      child: CustomInternationalPhoneNumberInput(
                        onInputChanged: (PhoneNumber number) {
                          print(number.phoneNumber);
                          setState(() {
                            _phone = number.phoneNumber!;
                          });
                        },
                        onInputValidated: (bool value) {
                          print(value);
                        },
                        selectorConfig: SelectorConfig(
                          selectorType: PhoneInputSelectorType.DIALOG,
                        ),
                        ignoreBlank: false,
                        autoValidateMode: AutovalidateMode.disabled,
                        selectorTextStyle: TextStyle(color: MyTheme.font_grey),
                        initialValue: phoneCode,
                        textFieldController: _phoneNumberController,
                        formatInput: true,
                        readOnly: true,
                        keyboardType: TextInputType.numberWithOptions(
                            signed: true, decimal: true),
                        inputDecoration:
                            InputDecorations.buildInputDecoration_phone(
                                hintText: "Enter Phone Number"),
                        onSaved: (PhoneNumber number) {
                          //print('On Saved: $number');
                        },
                      ),
                    ),
                    // SizedBox(
                    //   height: 10.0,
                    // ),
                    // GestureDetector(
                    //   onTap: () {
                    //     setState(() {
                    //       _register_by = "email";
                    //     });
                    //   },
                    //   child: Text(
                    //     AppLocalizations.of(context)
                    //         .registration_screen_or_register_with_email,
                    //     style: TextStyle(
                    //         color: MyTheme.accent_color,
                    //         fontStyle: FontStyle.italic,
                    //         decoration: TextDecoration.underline),
                    //   ),
                    // )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Text(
                  AppLocalizations.of(context)!.registration_screen_email,
                  style: TextStyle(
                      color: MyTheme.accent_color, fontWeight: FontWeight.w600),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    height: 36,
                    child: TextField(
                      controller: _emailController,
                      autofocus: false,
                      decoration: InputDecorations.buildInputDecoration_1(
                          hintText: "Enter Email"),
                    ),
                  ),
                  SizedBox(height: 10.0),
                  // otp_addon_installed.$
                  //     ? GestureDetector(
                  //         onTap: () {
                  //           setState(() {
                  //             _register_by = "phone";
                  //           });
                  //         },
                  //         child: Text(
                  //           AppLocalizations.of(context)
                  //               .registration_screen_or_register_with_phone,
                  //           style: TextStyle(
                  //               color: MyTheme.accent_color,
                  //               fontStyle: FontStyle.italic,
                  //               decoration: TextDecoration.underline),
                  //         ),
                  //       )
                  //     : Container()
                ],
              ),
              widget.isSHGMember == true
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4.0),
                          child: Text(
                            "SHG ID number (Optional)",
                            style: TextStyle(
                                color: MyTheme.accent_color,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                        Container(
                          height: 36,
                          child: TextField(
                            controller: _shgController,
                            autofocus: false,
                            decoration: InputDecorations.buildInputDecoration_1(
                                hintText: "Enter SHG ID number"),
                          ),
                        ),
                      ],
                    )
                  : SizedBox.shrink(),
              SizedBox(height: 10.0),
              Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Text(
                  "Pincode",
                  style: TextStyle(
                      color: MyTheme.accent_color, fontWeight: FontWeight.w600),
                ),
              ),
              _pincodeController.text.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            height: 36,
                            child: TextField(
                              controller: _pincodeController,
                              autofocus: false,
                              onTap: () async {
                                try {
                                  LocationDetails locationDetails =
                                      await Navigator.push(
                                    context,
                                    CupertinoPageRoute(builder: (context) {
                                      return SearchPincodeView();
                                    }),
                                  ) as LocationDetails;

                                  if (locationDetails != null) {
                                    pincodeDetails = locationDetails;
                                    _pincodeController.text =
                                        pincodeDetails.pincode ?? '';
                                  }
                                } on Exception catch (e) {
                                  // Handle exception
                                }
                              },
                              obscureText: false,
                              enableSuggestions: false,
                              autocorrect: false,
                              readOnly: true,
                              decoration:
                                  InputDecorations.buildInputDecoration_1(
                                      hintText: "ex.3880015"),
                            ),
                          ),
                        ],
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            height: 36,
                            child: TextField(
                              controller: _pincodeController,
                              autofocus: false,
                              decoration:
                                  InputDecorations.buildInputDecoration_1(
                                      hintText: "Enter Pincode"),
                            ),
                          ),
                        ],
                      ),
                    ),

              Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Text(
                  AppLocalizations.of(context)!.registration_screen_password,
                  style: TextStyle(
                      color: MyTheme.accent_color, fontWeight: FontWeight.w600),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      height: 36,
                      child: TextField(
                        controller: _passwordController,
                        autofocus: false,
                        obscureText: true,
                        enableSuggestions: false,
                        autocorrect: false,
                        decoration: InputDecorations.buildInputDecoration_1(
                          hintText: "• • • • • • • •",
                        ),
                      ),
                    ),
                    Text(
                      AppLocalizations.of(context)!
                          .registration_screen_password_length_recommendation,
                      style: TextStyle(
                          color: MyTheme.textfield_grey,
                          fontStyle: FontStyle.italic),
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Text(
                  AppLocalizations.of(context)!
                      .registration_screen_retype_password,
                  style: TextStyle(
                      color: MyTheme.accent_color, fontWeight: FontWeight.w600),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Container(
                  height: 36,
                  child: TextField(
                    controller: _passwordConfirmController,
                    autofocus: false,
                    obscureText: true,
                    enableSuggestions: false,
                    autocorrect: false,
                    decoration: InputDecorations.buildInputDecoration_1(
                        hintText: "• • • • • • • •"),
                  ),
                ),
              ),
              // * referral code * //

              // Padding(
              //   padding: const EdgeInsets.only(bottom: 4.0),
              //   child: Text(
              //     AppLocalizations.of(context)!
              //         .profile_edit_screen_referral_code,
              //     style: TextStyle(
              //         color: MyTheme.accent_color, fontWeight: FontWeight.w600),
              //   ),
              // ),
              // Padding(
              //   padding: const EdgeInsets.only(bottom: 8.0),
              //   child: Column(
              //     crossAxisAlignment: CrossAxisAlignment.end,
              //     children: [
              //       Container(
              //         height: 36,
              //         child: TextField(
              //           controller: _referralCodeController,
              //           autofocus: false,
              //           decoration: InputDecorations.buildInputDecoration_1(
              //               hintText: "abcxyz"),
              //         ),
              //       ),
              //       SizedBox(
              //         height: 10.0,
              //       ),
              //       // otp_addon_installed.$
              //       //     ? GestureDetector(
              //       //         onTap: () {
              //       //           setState(() {
              //       //             _register_by = "phone";
              //       //           });
              //       //         },
              //       //         child: Text(
              //       //           AppLocalizations.of(context)
              //       //               .registration_screen_or_register_with_phone,
              //       //           style: TextStyle(
              //       //               color: MyTheme.accent_color,
              //       //               fontStyle: FontStyle.italic,
              //       //               decoration: TextDecoration.underline),
              //       //         ),
              //       //       )
              //       //     : Container()
              //     ],
              //   ),
              // ),

              Padding(
                padding: const EdgeInsets.only(top: 20.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 15,
                      width: 15,
                      child: Checkbox(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6)),
                          value: _isAgree,
                          onChanged: (newValue) {
                            _isAgree = newValue!;
                            setState(() {});
                          }),
                    ),
                    Flexible(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: Container(
                          width: DeviceInfo(context).width! - 130,
                          child: RichText(
                              maxLines: 2,
                              text: TextSpan(
                                  style: TextStyle(
                                      color: MyTheme.font_grey, fontSize: 12),
                                  children: [
                                    TextSpan(
                                      text: "I agree to the",
                                    ),
                                    TextSpan(
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      CommonWebviewScreen(
                                                        page_name:
                                                            "Terms Conditions",
                                                        url:
                                                            "${AppConfig.RAW_BASE_URL}/mobile-page/terms",
                                                      )));
                                        },
                                      style: TextStyle(
                                          color: MyTheme.accent_color),
                                      text: " Terms Conditions",
                                    ),
                                    TextSpan(
                                      text: " &",
                                    ),
                                    TextSpan(
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      CommonWebviewScreen(
                                                        page_name:
                                                            "Privacy Policy",
                                                        url:
                                                            "${AppConfig.RAW_BASE_URL}/mobile-page/privacy-policy",
                                                      )));
                                        },
                                      text: " Privacy Policy",
                                      style: TextStyle(
                                          color: MyTheme.accent_color),
                                    )
                                  ])),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 30.0),
                child: Container(
                  height: 45,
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
                                color: MyTheme.accent_color, width: 0.0))),
                    child: Text(
                      // AppLocalizations.of(context)!
                      //     .registration_screen_register_sign_up,
                      AppLocalizations.of(context)!
                          .profile_edit_screen_btn_update_profile,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600),
                    ),
                    onPressed: _isAgree
                        ? () {
                            onPressUpdate();
                            //  onPressSignUp();
                          }
                        : null,
                    // onPressed: () {
                    //
                    //   print(widget.isSHGMember ? "No" : "Yes");
                    // },
                  ),
                ),
              ),
              // Padding(
              //   padding: const EdgeInsets.only(top: 20.0),
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     children: [
              //       Center(
              //           child: Text(
              //         AppLocalizations.of(context)!
              //             .registration_screen_already_have_account,
              //         style: TextStyle(color: MyTheme.font_grey, fontSize: 12),
              //       )),
              //       SizedBox(
              //         width: 10,
              //       ),
              //       InkWell(
              //         child: Text(
              //           AppLocalizations.of(context)!
              //               .registration_screen_log_in,
              //           style: TextStyle(
              //               color: MyTheme.accent_color,
              //               fontSize: 14,
              //               fontWeight: FontWeight.w600),
              //         ),
              //         onTap: () {
              //           Navigator.push(context,
              //               MaterialPageRoute(builder: (context) {
              //             return Login();
              //           }));
              //         },
              //       ),
              //     ],
              //   ),
              // )
            ],
          ),
        )
      ],
    );
  }
}
