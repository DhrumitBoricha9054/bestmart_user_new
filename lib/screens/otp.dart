import 'dart:async';
import 'package:active_ecommerce_flutter/custom/toast_component.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/repositories/auth_repository.dart';
import 'package:active_ecommerce_flutter/screens/registration.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../l10n/app_localizations.dart';import 'package:otp_autofill/otp_autofill.dart';
import 'package:toast/toast.dart';

class Otp extends StatefulWidget {
  Otp(
      {Key? key,
      this.verify_by = "email",
      required this.user_id,
      this.isSHGMember = false,
      required this.phone})
      : super(key: key);
  final String verify_by, phone;
  final int user_id;
  final bool isSHGMember;

  @override
  _OtpState createState() => _OtpState();
}

class _OtpState extends State<Otp> {
  OTPTextEditController _verificationCodeController =
      OTPTextEditController(codeLength: 6);

  int second = 60;

  Timer? timer;

  @override
  void initState() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.bottom]);
    startTimer();
    super.initState();
    _verificationCodeController = OTPTextEditController(codeLength: 6)
      ..startListenUserConsent(
        (value) {
          final exp = RegEx.otpLengthRegex;
          final matchedString = exp.stringMatch(value ?? '') ?? '';
          if (exp.hasMatch(value ?? '')) {
            _verificationCodeController.text = matchedString;
            onPressConfirm();
          }
          return matchedString;
        },
      );

    print(widget.isSHGMember);
    print(widget.isSHGMember);
    print(widget.isSHGMember);
    print(widget.isSHGMember);
    print(widget.isSHGMember);
    print(widget.isSHGMember);
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
        overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom]);
    super.dispose();
  }

  onTapResend() async {
    var resendCodeResponse = await AuthRepository()
        .getResendCodeResponse(widget.user_id, widget.verify_by);

    if (resendCodeResponse.result == false) {
      ToastComponent.showDialog(resendCodeResponse.message ?? '',
          gravity: Toast.center, duration: Toast.lengthLong);
    } else {
      ToastComponent.showDialog(resendCodeResponse.message ?? '',
          gravity: Toast.center, duration: Toast.lengthLong);
    }
  }

  onPressConfirm() async {
    var code = _verificationCodeController.text.toString();
    if (code == "") {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.otp_screen_verification_code_warning,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    }

    var confirmCodeResponse =
        await AuthRepository().getConfirmCodeResponse(widget.user_id, code);

    if (confirmCodeResponse.result == false) {
      ToastComponent.showDialog(confirmCodeResponse.message ?? '',
          gravity: Toast.center, duration: Toast.lengthLong);
    } else {
      ToastComponent.showDialog(confirmCodeResponse.message ?? '',
          gravity: Toast.center, duration: Toast.lengthLong);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) {
            return Registration(
              id: widget.user_id,
              number: widget.phone,
              isSHGMember: widget.isSHGMember,
            );
            //Main();
            //Login();
          },
        ),
      );
    }
  }

  void startTimer() {
    second = 60;
    const oneSec = Duration(seconds: 1);
    timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (second == 0) {
          timer.cancel();
          setState(() {});
        } else {
          second--;
          setState(() {});
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    String _verify_by = widget.verify_by;
    final _screen_height = MediaQuery.of(context).size.height;
    final _screen_width = MediaQuery.of(context).size.width;
    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Container(
              width: _screen_width * (3 / 4),
              child: Image.asset(
                  "assets/splash_login_registration_background_image.png"),
            ),
            Container(
              width: double.infinity,
              child: SingleChildScrollView(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 50),
                  widget.isSHGMember == true
                      ? Padding(
                          padding: const EdgeInsets.only(top: 40.0, bottom: 15),
                          child: Column(
                            children: [
                              Container(
                                width: 75,
                                height: 75,
                                child: Image.asset(
                                    'assets/login_registration_form_logo.jpg'),
                              ),
                              Image.asset(
                                "assets/login_mepma_bulk_logo.png",
                              ),
                            ],
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.only(top: 40.0, bottom: 15),
                          child: Container(
                            width: 75,
                            height: 75,
                            child: Image.asset(
                                'assets/login_registration_form_logo.jpg'),
                          ),
                        ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20.0),
                    child: Text(
                      "${AppLocalizations.of(context)!.otp_screen_verify_your} " +
                          (_verify_by == "email"
                              ? AppLocalizations.of(context)!
                                  .otp_screen_email_account
                              : AppLocalizations.of(context)!
                                  .otp_screen_phone_number),
                      style: TextStyle(
                          color: MyTheme.accent_color,
                          fontSize: 18,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: Container(
                        width: _screen_width * (3 / 4),
                        child: _verify_by == "email"
                            ? Text(
                                AppLocalizations.of(context)!
                                    .otp_screen_enter_verification_code_to_email,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: MyTheme.dark_grey, fontSize: 14))
                            : Text(
                                AppLocalizations.of(context)!
                                    .otp_screen_enter_verification_code_to_phone,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: MyTheme.dark_grey, fontSize: 14))),
                  ),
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
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        color: MyTheme.medium_grey_50,
                                        width: 0.8),
                                    borderRadius: BorderRadius.circular(5)),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 10, right: 10),
                                  child: TextField(
                                    controller: _verificationCodeController,
                                    autofocus: false,
                                    decoration: InputDecoration(
                                        hintText: "Enter code here",
                                        border: InputBorder.none,
                                        // here black color
                                        hintStyle: TextStyle(
                                            color: Color(0xffCCCCCC))),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 40.0),
                          child: Container(
                            height: 45,
                            decoration: BoxDecoration(
                                border: Border.all(
                                    color: MyTheme.textfield_grey, width: 1),
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(12.0))),
                            child: TextButton(
                              style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  backgroundColor: MyTheme.accent_color,
                                  disabledBackgroundColor: MyTheme.grey_153,
                                  minimumSize: Size(
                                      MediaQuery.of(context).size.width, 50.0),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(12.0)))),
                              child: Text(
                                AppLocalizations.of(context)!
                                    .otp_screen_confirm,
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600),
                              ),
                              onPressed: () {
                                onPressConfirm();
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // add 60 second resend code
                  Padding(
                    padding: const EdgeInsets.only(top: 50),
                    child: second == 0
                        ? InkWell(
                            onTap: () {
                              startTimer();
                              onTapResend();
                            },
                            child: Text("Resend Otp",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                  color: MyTheme.accent_color,
                                )),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Request for new OTP in",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                " ${second} seconds",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: MyTheme.accent_color,
                                ),
                              ),
                            ],
                          ),
                    // InkWell(
                    //   onTap: () {
                    //     onTapResend();
                    //   },
                    //   child: Text(
                    //       AppLocalizations.of(context)!.otp_screen_resend_code,
                    //       textAlign: TextAlign.center,
                    //       style: TextStyle(
                    //           color: MyTheme.accent_color,
                    //           decoration: TextDecoration.underline,
                    //           fontSize: 13)),
                    // ),
                  ),
                ],
              )),
            )
          ],
        ),
      ),
    );
  }
}

class RegEx {
  static final validPasswordRegex = RegExp("^.{8,}\$");
  static final validEmailRegex = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
  static final validNameRegex = RegExp(r"^[a-zA-Z ]{3,50}$");
  static final validNomineeNameRegex = RegExp(r"^[a-zA-Z][a-zA-Z `']{1,32}$");
  static final validPANNameRegex = RegExp(r"^[a-zA-Z][a-zA-Z. `']{1,64}$");
  static final validPhoneNumberRegex = RegExp(r"^[0-9+]{10,13}$");
  static final startsWithCountryCodeRegex = RegExp(r"\+[0-9]{2}[0-9]+$");
  static final validPincodeRegex = RegExp(r"^[0-9]{6}$");
  static final validDateRegex =
      RegExp(r"^(([123]0|[012][1-9]|31)-(0[1-9]|1[012])-[0-9]{4})$");
  static final validPANRegex = RegExp(r"^[a-zA-Z]{5}[0-9]{4}[a-zA-Z]{1}$");
  static final validBankAccountNumber = RegExp(r"^[,0-9]{9,20}$");
  static final goalNameRegex = RegExp(r'^[\x00-\x7F]+$');
  static final validAccountHolderNameRegex = RegExp(r'^.{4,120}$');
  static final otpLengthRegex = RegExp(r'(\d{6})');
}
