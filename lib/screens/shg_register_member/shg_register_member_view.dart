import 'dart:developer';
import 'package:active_ecommerce_flutter/custom/box_decorations.dart';
import 'package:active_ecommerce_flutter/custom/device_info.dart';
import 'package:active_ecommerce_flutter/custom/input_decorations.dart';
import 'package:active_ecommerce_flutter/custom/intl_phone_input.dart';
import 'package:active_ecommerce_flutter/custom/toast_component.dart';
import 'package:active_ecommerce_flutter/helpers/app_preferences.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/screens/login.dart';
import 'package:active_ecommerce_flutter/screens/otp.dart';
import 'package:active_ecommerce_flutter/screens/registration.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import '../../l10n/app_localizations.dart';import 'package:toast/toast.dart';
import '../../helpers/common_utils.dart';
import '../../repositories/auth_repository.dart';

class ShgRegisterMemberView extends StatefulWidget {
  const ShgRegisterMemberView({super.key});

  @override
  State<ShgRegisterMemberView> createState() => _ShgRegisterMemberViewState();
}

class _ShgRegisterMemberViewState extends State<ShgRegisterMemberView> {
  String phone = "";
  final PhoneNumber _phoneCode = PhoneNumber(isoCode: 'IN', dialCode: "+91");
  final TextEditingController edPhoneNumController = TextEditingController();
  String _login_by = "phone";
  @override
  void initState() {
    super.initState();
    _setSystemUIOverlay();
  }

  void _setSystemUIOverlay() {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.white,
        statusBarIconBrightness: Brightness.light,
      ),
    );
  }

  Future<void> verifyUser() async {
    var deviceToken = await AppPreference().getDeviceToken();

    if (_login_by == 'phone' && edPhoneNumController.text.isEmpty) {
      ToastComponent.showDialog(
        AppLocalizations.of(context)!.login_screen_phone_warning,
        gravity: Toast.center,
        duration: Toast.lengthLong,
      );
      return;
    }

    if (deviceToken == null || deviceToken.isEmpty) {
      ToastComponent.showDialog(
        "Device token not found",
        gravity: Toast.center,
        duration: Toast.lengthLong,
      );
      return;
    }

    showProgressDialog();

    try {
      var verifyUserResponse = await AuthRepository()
          .verifyUserResponse(phone: edPhoneNumController.text);

      hideProgressDialog();
      log("User Data Response ========> :- ${verifyUserResponse.result}");

      final message = verifyUserResponse.message ?? "";

      if (message == "User Already registered") {
        // 🔹 Existing user → Login
        is_logged_in.$ = true;
        is_logged_in.save();

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Login(
              number: edPhoneNumController.text,
              isSHGMember: true,
            ),
          ),
        );
      } else if (message.contains("Otp send") ||
          message.contains("not verified") ||
          message.contains("User not found") ||
          message.contains("New user")) {
        // 🔹 OTP Flow (both new user & verification pending users)
        access_token.$ = verifyUserResponse.user?.accessToken ?? '';
        access_token.save();

        ToastComponent.showDialog(
          message.isEmpty ? "OTP sent to your number" : message,
          gravity: Toast.center,
          duration: Toast.lengthLong,
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Otp(
              verify_by: "phone",
              user_id: verifyUserResponse.user?.id ?? 0,
              phone: edPhoneNumController.text,
              isSHGMember: true,
            ),
          ),
        );
      } else {
        // 🔹 Fallback → Registration
        ToastComponent.showDialog(
          message,
          gravity: Toast.center,
          duration: Toast.lengthLong,
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => Registration(
              number: edPhoneNumController.text,
              id: verifyUserResponse.user?.id ?? 0,
              isSHGMember: true,
            ),
          ),
        );
      }
    } catch (e) {
      hideProgressDialog();
      log("An error occurred: $e");
      ToastComponent.showDialog(
        "An error occurred: $e",
        gravity: Toast.center,
        duration: Toast.lengthLong,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return SHGRegisterMemberScreen.buildScreen(
      context,
      "Login as a SHG Member",
      _buildBody(context, screenWidth),
    );
  }

  Widget _buildBody(BuildContext context, double screenWidth) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: screenWidth * 0.75,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPhoneLabel(context),
              const SizedBox(height: 8),
              _buildPhoneInput(),
              const SizedBox(height: 30),
              _buildLoginButton(context),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPhoneLabel(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Text(
        AppLocalizations.of(context)!.login_screen_phone,
        style: TextStyle(
          color: MyTheme.accent_color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildPhoneInput() {
    return SizedBox(
      height: 36,
      child: CustomInternationalPhoneNumberInput(
        onInputChanged: (PhoneNumber number) {
          log(number.phoneNumber ?? '');
          setState(() => phone = number.phoneNumber ?? '');
        },
        onInputValidated: (bool value) => log("$value"),
        selectorConfig: const SelectorConfig(
          selectorType: PhoneInputSelectorType.DIALOG,
        ),
        ignoreBlank: false,
        autoValidateMode: AutovalidateMode.disabled,
        selectorTextStyle: TextStyle(color: MyTheme.font_grey),
        textStyle: TextStyle(color: MyTheme.font_grey),
        initialValue: _phoneCode,
        textFieldController: edPhoneNumController,
        formatInput: true,
        keyboardType: const TextInputType.numberWithOptions(
          signed: true,
          decimal: true,
        ),
        inputDecoration: InputDecorations.buildInputDecoration_phone(
          hintText: "XXX XXX XXX",
        ),
        maxLength: 12,
        onSaved: (PhoneNumber number) => log('On Saved: $number'),
      ),
    );
  }

  Widget _buildLoginButton(BuildContext context) {
    return SizedBox(
      height: 45,
      child: TextButton(
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          backgroundColor: MyTheme.accent_color,
          disabledBackgroundColor: MyTheme.grey_153,
          minimumSize: Size(MediaQuery.of(context).size.width, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6.0),
            side: BorderSide(color: MyTheme.accent_color, width: 0.0),
          ),
        ),
        onPressed: verifyUser,
        child: Text(
          AppLocalizations.of(context)!.login_screen_log_in,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class SHGRegisterMemberScreen {
  static Widget buildScreen(
      BuildContext context, String headerText, Widget child) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.white,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            _buildBackground(context),
            CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      SizedBox(
                          height:
                              headerText == "Welcome to BestMart" ? 110 : 75),
                      _buildHeader(context),
                      _buildHeaderText(headerText),
                      _buildFormContainer(child),
                    ],
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildBackground(BuildContext context) {
    return Container(
      height: DeviceInfo(context).height! / 2.5,
      width: DeviceInfo(context).width,
      color: MyTheme.accent_color,
      alignment: Alignment.topRight,
      child: Image.asset("assets/background_1.png"),
    );
  }

  static Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: MediaQuery.of(context).viewPadding.top),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: MyTheme.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Image.asset('assets/login_registration_form_logo.jpg'),
              ),
              const SizedBox(height: 10),
              Image.asset("assets/login_mepma_bulk_logo.png"),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _buildHeaderText(String headerText) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0, top: 10),
      child: Text(
        headerText,
        style: TextStyle(
          color: MyTheme.white,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  static Widget _buildFormContainer(Widget child) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecorations.buildBoxDecoration_1(radius: 16),
        child: child,
      ),
    );
  }
}
