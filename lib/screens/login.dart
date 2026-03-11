import 'dart:convert';
import 'dart:developer';
import 'dart:io' show Platform;
import 'dart:math' as math;
import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/custom/input_decorations.dart';
import 'package:active_ecommerce_flutter/custom/intl_phone_input.dart';
import 'package:active_ecommerce_flutter/custom/toast_component.dart';
import 'package:active_ecommerce_flutter/helpers/auth_helper.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/other_config.dart';
import 'package:active_ecommerce_flutter/providers/chat_provider.dart';
import 'package:active_ecommerce_flutter/repositories/auth_repository.dart';
import 'package:active_ecommerce_flutter/repositories/profile_repository.dart';
import 'package:active_ecommerce_flutter/screens/main.dart';
import 'package:active_ecommerce_flutter/screens/otp.dart';
import 'package:active_ecommerce_flutter/screens/password_forget.dart';
import 'package:active_ecommerce_flutter/screens/registration.dart';
import 'package:active_ecommerce_flutter/screens/splash_screen.dart';
import 'package:active_ecommerce_flutter/social_config.dart';
import 'package:active_ecommerce_flutter/ui_elements/auth_ui.dart';
import 'package:crypto/crypto.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import '../../l10n/app_localizations.dart';import 'package:google_sign_in/google_sign_in.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:toast/toast.dart';
import 'package:twitter_login/twitter_login.dart';
import '../helpers/app_preferences.dart';

class Login extends StatefulWidget {
  Login({Key? key, this.number, this.isSHGMember = false}) : super(key: key);
  final String? number;
  final bool isSHGMember;

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  String _login_by = "phone"; //phone or email
  String initialCountry = 'IN';
  PhoneNumber phoneCode = PhoneNumber(isoCode: 'IN', dialCode: "+91");
  String _phone = "";

  //controllers
  TextEditingController _phoneNumberController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  @override
  void initState() {
    //on Splash Screen hide statusbar
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.white,
        statusBarIconBrightness: Brightness.light));
    super.initState();
    setState(() {
      _phoneNumberController.text = widget.number ?? '';
      _phone = widget.number ?? '';
      _passwordController.text = "";
    });
    setDeviceToken();
  }

  void setDeviceToken() async {
    await _firebaseMessaging.getToken().then((String? token) {
      CommonUtils.printf("Firebase token: " + (token ?? ''));
      AppPreference().setDeviceToken(token ?? '');
    }).onError((error, stackTrace) {
      CommonUtils.showRedToast(error.toString(), context);
    });
    _firebaseMessaging.onTokenRefresh.listen((event) {
      CommonUtils.printf("Token Refreshed " + event);
      AppPreference().setDeviceToken(event);
    });
  }

  @override
  void dispose() {
    //before going to other screen show statusbar
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom]);
    super.dispose();
  }

  onPressedLogin() async {
    var email = _emailController.text.toString();
    var password = _passwordController.text.toString();
    var deviceToken = await AppPreference().getDeviceToken();

    if (_login_by == 'email' && email == "") {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.login_screen_email_warning,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    } else if (_login_by == 'phone' && _phone.isEmpty) {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.login_screen_phone_warning,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    } else if (password == "") {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.login_screen_password_warning,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    } else if (deviceToken == null || deviceToken.isEmpty) {
      ToastComponent.showDialog("Device token not found",
          gravity: Toast.center, duration: Toast.lengthLong);
      return;
    }
    showProgressDialog();

    print("+91${_phone.toString().replaceAll(' ', '')}");

    var loginResponse = await AuthRepository().getLoginResponse(
      loginBy: _login_by,
      email: _login_by == 'email'
          ? email
          : "+91${_phone.toString().replaceAll(' ', '')}",
      password: password,
    );

    hideProgressDialog();
    if (loginResponse != null && loginResponse.result != null) {
      if (loginResponse.result == false) {
        ToastComponent.showDialog(loginResponse.message ?? '',
            gravity: Toast.center, duration: Toast.lengthLong);
      } else {
        AuthHelper().setUserData(loginResponse);
        try {
          ChatProvider chatProvider = ChatProvider();
          await chatProvider.addUser();
        } on Exception catch (e) {
          log('Exception :: $e');
        }
        // push notification starts
        if (OtherConfig.USE_PUSH_NOTIFICATION) {
          final FirebaseMessaging _fcm = FirebaseMessaging.instance;
          await _fcm.requestPermission(
            alert: true,
            announcement: false,
            badge: true,
            carPlay: false,
            criticalAlert: false,
            provisional: false,
            sound: true,
          );

          String? fcmToken = await _fcm.getToken();

          if (fcmToken != null) {
            if (is_logged_in.$ == true) {
              await ProfileRepository().getDeviceTokenUpdateResponse(fcmToken);
            }
          }
        }
        //push norification ends

        if (loginResponse.user?.isPhoneVerified != null &&
            !loginResponse.user!.isPhoneVerified!) {
          ToastComponent.showDialog(loginResponse.message ?? '',
              gravity: Toast.center, duration: Toast.lengthLong);
          print(loginResponse.message ?? '');
          Navigator.push(context, CupertinoPageRoute(builder: (context) {
            return Otp(
              verify_by: "phone",
              user_id: loginResponse.user?.id ?? 0,
              phone: _phoneNumberController.text,
            );
          }));
        } else if (loginResponse.user?.isEmailVerified != null) {
          print(loginResponse.message ?? '');
          ToastComponent.showDialog(loginResponse.message ?? '',
              gravity: Toast.center, duration: Toast.lengthLong);
          print(loginResponse.message ?? '');
          Navigator.push(context, MaterialPageRoute(builder: (context) {
            return Main();
          }));
        } else {
          print(loginResponse.message ?? '');
          Navigator.push(context, CupertinoPageRoute(builder: (context) {
            return Otp(
              verify_by: "phone",
              user_id: loginResponse.user?.id ?? 0,
              phone: _phoneNumberController.text,
            );
          }));
        }
      }
    } else if (loginResponse.success != null && !loginResponse.success!) {
      print(loginResponse.message ?? '');
      ToastComponent.showDialog(loginResponse.message ?? '',
          gravity: Toast.center, duration: Toast.lengthLong);
    } else {
      print(loginResponse.message ?? '');
      ToastComponent.showDialog("Invalid login details",
          gravity: Toast.center, duration: Toast.lengthLong);
    }
  }

  onPressedFacebookLogin() async {
    final facebookLogin =
        await FacebookAuth.instance.login(loginBehavior: LoginBehavior.webOnly);

    if (facebookLogin.status == LoginStatus.success) {
      // get the user data
      // by default we get the userId, email,name and picture
      final userData = await FacebookAuth.instance.getUserData();
      var loginResponse = await AuthRepository().getSocialLoginResponse(
          "facebook",
          userData['name'].toString(),
          userData['email'].toString(),
          userData['id'].toString(),
          access_token: /*facebookLogin.accessToken.type.*/ "");
      log("..........................${loginResponse.toString()}");
      if (loginResponse.result == false) {
        ToastComponent.showDialog(loginResponse.message ?? '',
            gravity: Toast.center, duration: Toast.lengthLong);
      } else {
        ToastComponent.showDialog(loginResponse.message ?? '',
            gravity: Toast.center, duration: Toast.lengthLong);

        AuthHelper().setUserData(loginResponse);
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return Main();
        }));
        FacebookAuth.instance.logOut();
      }
      // final userData = await FacebookAuth.instance.getUserData(fields: "email,birthday,friends,gender,link");
    } else {
      log("....Facebook auth Failed.........");
      log("${facebookLogin.status}");
      log(facebookLogin.message ?? '');
    }
  }

  onPressedGoogleLogin() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

      log(googleUser.toString());

      GoogleSignInAuthentication? googleSignInAuthentication =
          await googleUser?.authentication;
      String? accessToken = googleSignInAuthentication?.accessToken;

      log("accessToken $accessToken");
      log("displayName ${googleUser?.displayName}");
      log("email ${googleUser?.email}");
      log("googleUser.id ${googleUser?.id}");

      var loginResponse = await AuthRepository().getSocialLoginResponse(
          "google",
          googleUser?.displayName ?? '',
          googleUser!.email,
          googleUser.id,
          access_token: accessToken);

      if (loginResponse.result == false) {
        ToastComponent.showDialog(loginResponse.message ?? '',
            gravity: Toast.center, duration: Toast.lengthLong);
      } else {
        ToastComponent.showDialog(loginResponse.message ?? '',
            gravity: Toast.center, duration: Toast.lengthLong);
        AuthHelper().setUserData(loginResponse);
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return Main();
        }));
      }
      GoogleSignIn().disconnect();
    } on Exception catch (e) {
      logError("error is ....... $e");
    }
  }

  onPressedTwitterLogin() async {
    try {
      final twitterLogin = new TwitterLogin(
          apiKey: SocialConfig().twitter_consumer_key,
          apiSecretKey: SocialConfig().twitter_consumer_secret,
          redirectURI: 'activeecommerceflutterapp://');
      // Trigger the sign-in flow

      final authResult = await twitterLogin.login();

      log("authResult");

      // log(json.encode(authResult));

      var loginResponse = await AuthRepository().getSocialLoginResponse(
          "twitter",
          authResult.user!.name,
          authResult.user!.email,
          authResult.user!.id.toString(),
          access_token: authResult.authToken,
          secret_token: authResult.authTokenSecret);

      if (loginResponse.result == false) {
        ToastComponent.showDialog(loginResponse.message ?? '',
            gravity: Toast.center, duration: Toast.lengthLong);
      } else {
        ToastComponent.showDialog(loginResponse.message ?? '',
            gravity: Toast.center, duration: Toast.lengthLong);
        AuthHelper().setUserData(loginResponse);
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return Main();
        }));
      }
    } on Exception catch (e) {
      logError("error is ....... $e");
    }
  }

  String generateNonce([int length = 32]) {
    final charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = math.Random.secure();
    return List.generate(length, (_) => charset[random.nextInt(charset.length)])
        .join();
  }

  /// Returns the sha256 hash of [input] in hex notation.
  String sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  signInWithApple() async {
    // To prevent replay attacks with the credential returned from Apple, we
    // include a nonce in the credential request. When signing in with
    // Firebase, the nonce in the id token returned by Apple, is expected to
    // match the sha256 hash of `rawNonce`.
    final rawNonce = generateNonce();
    final nonce = sha256ofString(rawNonce);

    // Request credential for the currently signed in Apple account.
    try {
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: nonce,
      );

      var loginResponse = await AuthRepository().getSocialLoginResponse(
          "apple",
          appleCredential.givenName ?? '',
          appleCredential.email ?? '',
          appleCredential.userIdentifier ?? '',
          access_token: appleCredential.identityToken);

      if (loginResponse.result == false) {
        ToastComponent.showDialog(loginResponse.message ?? '',
            gravity: Toast.center, duration: Toast.lengthLong);
      } else {
        ToastComponent.showDialog(loginResponse.message ?? '',
            gravity: Toast.center, duration: Toast.lengthLong);
        AuthHelper().setUserData(loginResponse);
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return Main();
        }));
      }
    } on Exception catch (e) {
      logError(e);
    }

    // Create an `OAuthCredential` from the credential returned by Apple.
    // final oauthCredential = OAuthProvider("apple.com").credential(
    //   idToken: appleCredential.identityToken,
    //   rawNonce: rawNonce,
    // );
    //log(oauthCredential.accessToken);

    // Sign in the user with Firebase. If the nonce we generated earlier does
    // not match the nonce in `appleCredential.identityToken`, sign in will fail.
    //return await FirebaseAuth.instance.signInWithCredential(oauthCredential);
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.white,
        statusBarIconBrightness: Brightness.light));
    final _screen_height = MediaQuery.of(context).size.height;
    final _screen_width = MediaQuery.of(context).size.width;
    return AuthScreen.buildScreen(
        context,
        "${AppLocalizations.of(context)!.login_screen_login_to} " +
            AppConfig.app_name,
        buildBody(context, _screen_width),
        isSHGMember: widget.isSHGMember);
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
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Text(
                  _login_by == "email"
                      ? AppLocalizations.of(context)!.login_screen_email
                      : AppLocalizations.of(context)!.login_screen_phone,
                  style: TextStyle(
                      color: MyTheme.accent_color, fontWeight: FontWeight.w600),
                ),
              ),
              if (_login_by == "email")
                Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        height: 36,
                        child: TextField(
                          controller: _emailController,
                          autofocus: false,
                          decoration: InputDecorations.buildInputDecoration_1(
                              hintText: "johndoe@example.com"),
                        ),
                      ),
                      SizedBox(
                        height: 10.0,
                      ),
                      // otp_addon_installed.$
                      //     ? GestureDetector(
                      //         onTap: () {
                      //           setState(() {
                      //             _login_by = "phone";
                      //           });
                      //         },
                      //         child: Text(
                      //           AppLocalizations.of(context)
                      //               .login_screen_or_login_with_phone,
                      //           style: TextStyle(
                      //               color: MyTheme.accent_color,
                      //               fontStyle: FontStyle.italic,
                      //               decoration: TextDecoration.underline),
                      //         ),
                      //       )
                      //     : Container()
                    ],
                  ),
                )
              else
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
                          readOnly: true,
                          autoValidateMode: AutovalidateMode.disabled,
                          selectorTextStyle:
                              TextStyle(color: MyTheme.font_grey),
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
                      SizedBox(
                        height: 10.0,
                      ),
                    ],
                  ),
                ),
              Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Text(
                  AppLocalizations.of(context)!.login_screen_password,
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
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: MyTheme.medium_grey_50, width: 0.8),
                          borderRadius: BorderRadius.circular(5)),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 10, right: 10),
                        child: TextField(
                          controller: _passwordController,
                          autofocus: false,
                          obscureText: true,
                          enableSuggestions: false,
                          autocorrect: false,
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "• • • • • • • •",
                              hintStyle: TextStyle(color: MyTheme.medium_grey)),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10.0,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) {
                                return VerifyUser();
                              }));
                            },
                            child: Text(
                              AppLocalizations.of(context)!
                                  .you_have_edit_number,
                              style: TextStyle(
                                  fontSize: 12,
                                  color: MyTheme.dark_font_grey,
                                  decoration: TextDecoration.underline,
                                  fontStyle: FontStyle.italic),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (context) {
                              return PasswordForget();
                            }));
                          },
                          child: Text(
                            AppLocalizations.of(context)!
                                .login_screen_forgot_password,
                            style: TextStyle(
                                color: MyTheme.accent_color,
                                fontSize: 12,
                                fontStyle: FontStyle.italic,
                                decoration: TextDecoration.underline),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 30.0),
                child: Container(
                  height: 45,
                  decoration: BoxDecoration(
                      border:
                          Border.all(color: MyTheme.textfield_grey, width: 1),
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
                                color: MyTheme.accent_color, width: 0.0))),
                    child: Text(
                      AppLocalizations.of(context)!.login_screen_log_in,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600),
                    ),
                    onPressed: () {
                      onPressedLogin();
                    },
                  ),
                ),
              ),
              // Padding(
              //   padding: const EdgeInsets.only(top: 15.0, bottom: 15),
              //   child: Center(
              //       child: Text(
              //     AppLocalizations.of(context)!
              //         .login_screen_or_create_new_account,
              //     style: TextStyle(color: MyTheme.font_grey, fontSize: 12),
              //   )),
              // ),
              // Container(
              //   height: 45,
              //   child: TextButton(
              //     style: TextButton.styleFrom(
              //         backgroundColor: MyTheme.amber,
              //         minimumSize:
              //             Size(MediaQuery.of(context).size.width, 50.0),
              //         shape: RoundedRectangleBorder(
              //             borderRadius: BorderRadius.circular(6.0),
              //             side: BorderSide(
              //                 color: MyTheme.accent_color, width: 0.0))),
              //     child: Text(
              //       AppLocalizations.of(context)!.login_screen_sign_up,
              //       style: TextStyle(
              //           color: MyTheme.accent_color,
              //           fontSize: 13,
              //           fontWeight: FontWeight.w600),
              //     ),
              //     onPressed: () {
              //       Navigator.push(context,
              //           MaterialPageRoute(builder: (context) {
              //         return Registration();
              //       }));
              //     },
              //   ),
              // ),
              // Visibility(
              //   visible: allow_google_login.$ || allow_facebook_login.$,
              //   child: Padding(
              //     padding: const EdgeInsets.only(top: 20.0),
              //     child: Center(
              //         child: Text(
              //       AppLocalizations.of(context)!.login_screen_login_with,
              //       style: TextStyle(color: MyTheme.font_grey, fontSize: 12),
              //     )),
              //   ),
              // ),
              // Padding(
              //   padding: const EdgeInsets.only(top: 15.0),
              //   child: Center(
              //     child: Container(
              //       child: Row(
              //         mainAxisAlignment: MainAxisAlignment.center,
              //         children: [
              //           Visibility(
              //             visible: allow_google_login.$,
              //             child: InkWell(
              //               onTap: () {
              //                 onPressedGoogleLogin();
              //               },
              //               child: Container(
              //                 width: 28,
              //                 child: Image.asset("assets/google_logo.png"),
              //               ),
              //             ),
              //           ),
              //           if (allow_facebook_login.$)
              //             Padding(
              //               padding: const EdgeInsets.only(left: 15.0),
              //               child: Visibility(
              //                 visible: allow_facebook_login.$,
              //                 child: InkWell(
              //                   onTap: () {
              //                     onPressedFacebookLogin();
              //                   },
              //                   child: Container(
              //                     width: 28,
              //                     child:
              //                         Image.asset("assets/facebook_logo.png"),
              //                   ),
              //                 ),
              //               ),
              //             ),
              //           if (allow_twitter_login.$)
              //             Padding(
              //               padding: const EdgeInsets.only(left: 15.0),
              //               child: InkWell(
              //                 onTap: () {
              //                   onPressedTwitterLogin();
              //                 },
              //                 child: Container(
              //                   width: 28,
              //                   child: Image.asset("assets/twitter_logo.png"),
              //                 ),
              //               ),
              //             ),
              //           if (Platform.isIOS)
              //             Flexible(
              //               child: InkWell(
              //                 onTap: () async {
              //                   signInWithApple();
              //                 },
              //                 child: Container(
              //                   width: MediaQuery.of(context).size.width * 0.8,
              //                   height: 44.0,
              //                   decoration: BoxDecoration(
              //                       color: Colors.white,
              //                       borderRadius: BorderRadius.circular(8.0),
              //                       border: Border.all(
              //                           color: Colors.black, width: 1.0)),
              //                   child: Row(
              //                     mainAxisAlignment: MainAxisAlignment.center,
              //                     crossAxisAlignment: CrossAxisAlignment.center,
              //                     children: [
              //                       Image.asset(
              //                         "assets/apple_logo.png",
              //                         height: 25.0,
              //                         width: 25.0,
              //                       ),
              //                       SizedBox(
              //                         width: 10.0,
              //                       ),
              //                       Text(
              //                         "Sign in with Apple",
              //                         style: TextStyle(
              //                             color: Colors.black,
              //                             fontSize: 19.0,
              //                             fontWeight: FontWeight.bold),
              //                       )
              //                     ],
              //                   ),
              //                 ),
              //               ),
              //             )
              //         ],
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),
        )
      ],
    );
  }
}
