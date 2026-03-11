import 'dart:async';

import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:logger/logger.dart';
import 'package:one_context/one_context.dart';
import 'package:progress_dialog_null_safe/progress_dialog_null_safe.dart';
import 'package:toast/toast.dart';
import 'package:url_launcher/url_launcher.dart';

// this is for become affiliate
String selectedPincode = "";
String packagesharing = "";
String pincodeId = "";
String sendApiPincode = "";

// this is for common functionality

String userCity = "";
String userDistrict = "";
String userState = "";
String userPinCode = "";
String userArea = "";
bool isPaymentVisible = true;
bool isShowing = false;

class CommonUtils {
  static int totalUnRead = 0;

  static void printf(dynamic message) {
    if (kDebugMode) {
      print(message);
    }
  }

  static Widget getBottomProgress(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10.0),
      width: MediaQuery.of(context).size.width,
      height: 40.0,
      child: Center(
          child: CircularProgressIndicator(
        color: MyTheme.accent_color,
        strokeWidth: 1,
      )),
    );
  }

  // static void openUrl(String url) async {
  //   await launchUrl(Uri.parse(url)).onError((error, stackTrace) {
  //     print("failed to launch url");
  //   });
  // }

  static FutureOr<bool> openUrl(String url) async {
    try {
      await launchUrl(Uri.parse(url));
      return true;
    } catch (error) {
      print("failed to launch url: $error");
      return false;
    }
  }

  static void showToast(String url, BuildContext context) {
    ToastContext().init(context);
    Toast.show(url,
        backgroundColor: MyTheme.accent_color,
        textStyle: TextStyle(color: Colors.white));
  }

  static void showRedToast(String url, BuildContext context) {
    ToastContext().init(context);
    Toast.show(url,
        backgroundColor: Colors.red,
        duration: 3,
        backgroundRadius: 2.0,
        textStyle: TextStyle(color: Colors.white));
  }

  static void showGreenToast(String url, BuildContext context) {
    ToastContext().init(context);
    Toast.show(url,
        backgroundColor: Colors.green,
        textStyle: TextStyle(color: Colors.white));
  }
}

var logger = Logger();
ProgressDialog progressDialog = ProgressDialog(OneContext().context!,
    showLogs: true, type: ProgressDialogType.normal, isDismissible: true);

logError(dynamic message) {
  logger.e(message);
}

void showGreenToast(String message, BuildContext context) {
  ToastContext().init(context);
  Toast.show(message,
      duration: Toast.lengthLong,
      gravity: Toast.bottom,
      textStyle: TextStyle(color: Colors.white),
      backgroundColor: Colors.green);
}

void showRedToast(String message, BuildContext context) {
  ToastContext().init(context);
  Toast.show(message,
      duration: Toast.lengthLong,
      gravity: Toast.bottom,
      textStyle: TextStyle(color: Colors.white),
      backgroundColor: Colors.red);
}

bool checkValidGstNumber(String gstNumber) {
  // [0-9]{2}[A-Z]{3}[ABCFGHLJPTF]{1}[A-Z]{1}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}

  final bool emailValid = RegExp(
          r"[0-9]{2}[A-Z]{3}[ABCFGHLJPTF]{1}[A-Z]{1}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}")
      .hasMatch(gstNumber);

  return emailValid;
}

bool isValidEmail(String email) {
  final bool emailValid = RegExp(
          r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
      .hasMatch(email);

  return emailValid;
}

bool validPhoneNumber(String phoneNumber) {
  return phoneNumber.length == 10 || phoneNumber.length == 13;
}

showProgressDialog() {
  isShowing = true;
  if (!progressDialog.isShowing()) {
    progressDialog.show();
  }
}

Future<void> hideProgressDialog() async {
  print("HIDE PROGRESS DIALOG...");
  if (isShowing = true) {
    progressDialog.hide().then((value) {
      if (!value) {
        print("FAILED TO HIDE DIALOG....");
        Navigator.pop(OneContext().navigator.context!);
      }
    });
    isShowing = false;
  }
}

String getFormatedDate(String dateStr) {
  try {
    return DateFormat('d MMM yyyy', 'en').format(DateTime.parse(dateStr));
  } on Exception catch (e) {
    return dateStr;
  }
}

printf(dynamic message) {
  if (!kReleaseMode) {
    print(message);
  }
}

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${this.substring(1).toLowerCase()}";
  }
}
