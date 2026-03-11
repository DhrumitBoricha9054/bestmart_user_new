import 'dart:convert';
import 'dart:io';
import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/custom/toast_component.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/repositories/payment_repository.dart';
import 'package:active_ecommerce_flutter/screens/wallet.dart';
import 'package:active_ecommerce_flutter/data_model/message_master.dart';
import 'package:active_ecommerce_flutter/data_model/payment_details_request.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/repositories/payment_repository.dart';
import 'package:active_ecommerce_flutter/screens/affiliate_success_screen.dart';
import 'package:active_ecommerce_flutter/screens/wallet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';import 'package:toast/toast.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';
import '../../my_theme.dart';

class PaytmScreen extends StatefulWidget {
  final double amount;
  final String payment_type;
  final String payment_method_key;
  final dynamic package_id;
  final String? email;
  final PaymentDetailsRequest paymentDetailsRequest;

  PaytmScreen({
    Key? key,
    this.amount = 0.00,
    this.payment_type = "",
    this.package_id = "0",
    this.payment_method_key = "",
    required this.paymentDetailsRequest,
    this.email,
  }) : super(key: key);

  @override
  _PaytmScreenState createState() => _PaytmScreenState();
}

class _PaytmScreenState extends State<PaytmScreen> {
  int _combined_order_id = 0;
  bool _order_init = false;
  late final WebViewController _webViewController;

  @override
  void initState() {
    super.initState();
    print("Email ${widget.email}");
    _initWebViewController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadInitialUrl();
    });
    // createOrder();
  }

  void _initWebViewController() {
    late final PlatformWebViewControllerCreationParams params;
    if (WebViewPlatform.instance is WebKitWebViewPlatform) {
      params = WebKitWebViewControllerCreationParams(
        allowsInlineMediaPlayback: true,
        mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
      );
    } else {
      params = const PlatformWebViewControllerCreationParams();
    }

    _webViewController = WebViewController.fromPlatformCreationParams(params)
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {
            if (url.contains("/paytm/payment/callback")) {
              getData();
            }
          },
          onWebResourceError: (WebResourceError error) {
            print("URL LOAD ERROR: ${error.errorCode} ${error.description}");
          },
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith('https://www.youtube.com/')) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      );
  }

  void loadInitialUrl() {
    String initial_url =
        "${AppConfig.BASE_URL}/paytm/payment/pay?payment_type=${widget.payment_type}&combined_order_id=${_combined_order_id}&amount=${widget.amount}&user_id=${user_id.$}&package_id=${widget.package_id}&email=${widget.email}";

    print("Called.......................");

    // if (widget.refferalCode != null && widget.refferalCode!.isNotEmpty) {
    //   initial_url = "$initial_url&referral_code=${widget.refferalCode}";
    // }

    // if (widget.coupon_code != null && widget.coupon_code!.isNotEmpty) {
    //   initial_url = "$initial_url&coupon_code=${widget.coupon_code}";
    // }
    // if (widget.gstNo != null &&
    //     widget.gstNo!.isNotEmpty &&
    //     widget.companyName != null &&
    //     widget.companyName!.isNotEmpty) {
    //   initial_url = "$initial_url&gst_number=${widget.gstNo}&company_name=${widget.companyName}";
    // }

    print(initial_url);

    if (_webViewController != null) {
      _webViewController.loadRequest(Uri.parse(initial_url));
    } else {
      // Handle the case where _webViewController is null
      print("WebViewController is not initialized.");
    }
  }

  // Future<void> createOrder() async {
  //   var orderCreateResponse = await PaymentRepository()
  //       .getOrderCreateResponse(widget.payment_method_key);
  //
  //   if (orderCreateResponse.result == false) {
  //     ToastComponent.showDialog(orderCreateResponse.message,
  //         gravity: Toast.center, duration: Toast.lengthLong);
  //     Navigator.of(context).pop();
  //     print("1111111111111111111....................");
  //     return;
  //   }
  //
  //   _combined_order_id = orderCreateResponse.combined_order_id;
  //   _order_init = true;
  //   setState(() {
  //     _webViewController.loadRequest(Uri.parse(_getInitialUrl()));
  //   });
  // }

  // String _getInitialUrl() {
  //   return "${AppConfig.BASE_URL}/paytm/payment/pay?payment_type=${widget.payment_type}&combined_order_id=${_combined_order_id}&amount=${widget.amount}&user_id=${user_id.$}&package_id=${widget.package_id}&email=${widget.email}";
  // }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      centerTitle: true,
      leading: Builder(
        builder: (context) => IconButton(
          icon: Icon(Icons.arrow_back, color: MyTheme.dark_grey),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      title: Text(
        AppLocalizations.of(context)!.paytm_screen_pay_with_paytm,
        style: TextStyle(fontSize: 16, color: MyTheme.dark_font_grey),
      ),
      elevation: 0.0,
      titleSpacing: 0,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: buildAppBar(context),
        body: WebViewWidget(controller: _webViewController),
      ),
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Directionality(
  //     textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
  //     child: Scaffold(
  //       backgroundColor: Colors.white,
  //       body: WebViewWidget(controller: _webViewController),
  //       // body: _order_init
  //       //     ? WebViewWidget(controller: _webViewController)
  //       //     : Center(
  //       //         child:
  //       //             Text(AppLocalizations.of(context)!.common_creating_order),
  //       //       ),
  //     ),
  //   );
  // }

  void getData() async {
    String jsonData = await _webViewController
        .runJavaScriptReturningResult("document.body.innerText") as String;
    if (jsonData.isEmpty) {
      Navigator.pop(context);
    } else {
      Map<String, dynamic> responseJSON;
      if (Platform.isAndroid) {
        responseJSON = jsonDecode(
            jsonData.substring(1, jsonData.length - 1).replaceAll(r'\', ""));
      } else {
        responseJSON = jsonDecode(jsonData);
      }
      if (responseJSON["result"] == false) {
        Toast.show(responseJSON["message"],
            duration: Toast.lengthLong, gravity: Toast.center);
        Navigator.pop(context);
      } else if (responseJSON["result"] == true) {
        var payment_details = responseJSON['payment_details'];
        showGreenToast(responseJSON["message"], context);
        if (widget.paymentDetailsRequest != null) {
          PaymentDetails paymentDetails = PaymentDetails();
          paymentDetails.method = payment_details['method'];
          paymentDetails.id = payment_details['id'];
          paymentDetails.amount = payment_details['amount'].toString();
          paymentDetails.currency = payment_details['currency'];
          widget.paymentDetailsRequest.paymentDetails = paymentDetails;
          widget.paymentDetailsRequest.status = "captured";
          print(jsonEncode(widget.paymentDetailsRequest));
          insertPaymentDetails();
        } else {
          onPaymentSuccess(payment_details.toString());
        }
      }
    }
  }

  Future<void> insertPaymentDetails() async {
    showProgressDialog();
    MessageMaster? messageMaster =
        await PaymentRepository().insertPaymentDetails(
            onFailed: () {
              hideProgressDialog();
              showRedToast("Oops, something went wrong", context);
            },
            paymentDetailsRequest: widget.paymentDetailsRequest);

    hideProgressDialog();

    if (messageMaster != null) {
      if (messageMaster.success) {
        createAffiliate();
      } else {
        showRedToast("Failed to insert payment details", context);
      }
    } else {
      showRedToast("Oops, something went wrong", context);
    }
  }

  Future<void> createAffiliate() async {
    MessageMaster? messageMaster = await PaymentRepository().createAffiliate(
        userId: user_id.$.toString(),
        packageId: widget.paymentDetailsRequest.packageId,
        pinCode: sendApiPincode,
        sharing: packagesharing,
        onFailed: () {
          hideProgressDialog();
          showRedToast("Oops, something went wrong", context);
        });

    if (messageMaster != null) {
      if (messageMaster.success) {
        Navigator.pushAndRemoveUntil(context,
            CupertinoPageRoute(builder: (context) {
          return AffiliateSuccessScreen(
            isFromSeller: false,
            isOfflinePayment: false,
          );
        }), (route) => false);
      } else {
        showRedToast("Failed to insert payment details", context);
      }
    } else {
      showRedToast("Oops, something went wrong", context);
    }
  }

  void onPaymentSuccess(String paymentDetails) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => Wallet(
            //paymentDetails: paymentDetails,
            ),
      ),
    );
  }

  void showProgressDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return WillPopScope(
          onWillPop: () async => false,
          child: Center(
            child: CircularProgressIndicator(),
          ),
        );
      },
    );
  }

  void hideProgressDialog() {
    Navigator.pop(context);
  }

  void showGreenToast(String message, BuildContext context) {
    ToastComponent.showDialog(
      message,
      gravity: Toast.center,
      duration: Toast.lengthLong,
      //backgroundColor: Colors.green,
    );
  }

  void showRedToast(String message, BuildContext context) {
    ToastComponent.showDialog(
      message,
      gravity: Toast.center,
      duration: Toast.lengthLong,
      //backgroundColor: Colors.red,
    );
  }
}

// import 'dart:convert';
// import 'dart:io';
// import 'dart:typed_data';
//
// import 'package:active_ecommerce_flutter/app_config.dart';
// import 'package:active_ecommerce_flutter/custom/toast_component.dart';
// import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
// import 'package:active_ecommerce_flutter/repositories/payment_repository.dart';
// import 'package:active_ecommerce_flutter/repositories/profile_repository.dart';
// import 'package:active_ecommerce_flutter/screens/wallet.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import '../../l10n/app_localizations.dart';// import 'package:toast/toast.dart';
// import 'package:webview_flutter/webview_flutter.dart';
//
// import '../../data_model/message_master.dart';
// import '../../data_model/payment_details_request.dart';
// import '../../helpers/common_utils.dart';
// import '../affiliate_success_screen.dart';
//
// class PaytmScreen extends StatefulWidget {
//   double amount;
//   String payment_type;
//   String payment_method_key;
//   var package_id;
//   String? email;
//   PaymentDetailsRequest paymentDetailsRequest;
//
//   PaytmScreen(
//       {Key? key,
//       this.amount = 0.00,
//       this.payment_type = "",
//       this.package_id = "0",
//       this.payment_method_key = "",
//       required this.paymentDetailsRequest,
//       this.email})
//       : super(key: key);
//
//   @override
//   _PaytmScreenState createState() => _PaytmScreenState();
// }
//
// class _PaytmScreenState extends State<PaytmScreen> {
//   int _combined_order_id = 0;
//   bool _order_init = false;
//
//   WebViewController? _webViewController;
//
//   @override
//   void initState() {
//     super.initState();
//     print("Email ${widget.email}");
//
//     // checkPhoneAvailability().then((val) {
//     //   //print(val);
//     //   // if (widget.payment_type == "customer_package_payment") {
//     //
//     //   createOrder();
//     //   //}
//     // });
//   }
//
//   createOrder() async {
//     var orderCreateResponse = await PaymentRepository()
//         .getOrderCreateResponse(widget.payment_method_key);
//
//     if (orderCreateResponse.result == false) {
//       ToastComponent.showDialog(orderCreateResponse.message,
//           gravity: Toast.center, duration: Toast.lengthLong);
//       Navigator.of(context).pop();
//       return;
//     }
//
//     _combined_order_id = orderCreateResponse.combined_order_id;
//     _order_init = true;
//     setState(() {});
//   }
//
//   checkPhoneAvailability() async {
//     var phoneEmailAvailabilityResponse =
//         await ProfileRepository().getPhoneEmailAvailabilityResponse();
//     if (phoneEmailAvailabilityResponse.phone_available == false) {
//       ToastComponent.showDialog(
//           phoneEmailAvailabilityResponse.phone_available_message,
//           gravity: Toast.center,
//           duration: Toast.lengthLong);
//       Navigator.of(context).pop();
//       return;
//     }
//     return;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         //  appBar: buildAppBar(context),
//         body: buildBody(),
//       ),
//     );
//   }
//
//   void getData() {
//     Map<String, dynamic> payment_details = Map();
//     _webViewController
//         ?.runJavaScriptReturningResult("document.body.innerText")
//         .then((data) {
//       String jsonData = data as String;
//       if (jsonData == null || jsonData.isEmpty) {
//         Navigator.pop(context);
//       } else {
//         Map<String, dynamic> responseJSON;
//         if (Platform.isAndroid) {
//           responseJSON = jsonDecode(
//               jsonData.substring(1, jsonData.length - 1).replaceAll(r'\', ""));
//         } else {
//           responseJSON = jsonDecode(jsonData);
//         }
//         if (responseJSON["result"] == false) {
//           Toast.show(responseJSON["message"],
//               duration: Toast.lengthLong, gravity: Toast.center);
//           Navigator.pop(context);
//         } else if (responseJSON["result"] == true) {
//           payment_details = responseJSON['payment_details'];
//           showGreenToast(responseJSON["message"], context);
//           if (widget.paymentDetailsRequest != null) {
//             PaymentDetails paymentDetails = PaymentDetails();
//             paymentDetails.method = payment_details['method'];
//             paymentDetails.id = payment_details['id'];
//             paymentDetails.amount = payment_details['amount'].toString();
//             paymentDetails.currency = payment_details['currency'];
//             widget.paymentDetailsRequest.paymentDetails = paymentDetails;
//             widget.paymentDetailsRequest.status = "captured";
//             print(jsonEncode(widget.paymentDetailsRequest));
//             insertPaymentDetails();
//           } else {
//             onPaymentSuccess(payment_details.toString());
//           }
//         }
//       }
//     });
//   }
//
//   // void getData() {
//   //   Map<String, dynamic> payment_details = Map();
//   //   _webViewController
//   //       ?.runJavascriptReturningResult("document.body.innerText")
//   //       .then((data) {
//   //     if (data == null || data.isEmpty) {
//   //       Navigator.pop(context);
//   //     } else {
//   //       Map<String, dynamic> responseJSON;
//   //       if (Platform.isAndroid) {
//   //         responseJSON = jsonDecode(
//   //             data.substring(1, data.length - 1).replaceAll(r'\', ""));
//   //       } else {
//   //         responseJSON = jsonDecode(data);
//   //       }
//   //       if (responseJSON["result"] == false) {
//   //         Toast.show(responseJSON["message"],
//   //             duration: Toast.lengthLong, gravity: Toast.center);
//   //         Navigator.pop(context);
//   //       } else if (responseJSON["result"] == true) {
//   //         payment_details = responseJSON['payment_details'];
//   //         showGreenToast(responseJSON["message"], context);
//   //         if (widget.paymentDetailsRequest != null) {
//   //           PaymentDetails paymentDetails = PaymentDetails();
//   //           paymentDetails.method = payment_details['method'];
//   //           paymentDetails.id = payment_details['id'];
//   //           paymentDetails.amount = payment_details['amount'].toString();
//   //           paymentDetails.currency = payment_details['currency'];
//   //           widget.paymentDetailsRequest.paymentDetails = paymentDetails;
//   //           widget.paymentDetailsRequest.status = "captured";
//   //           print(jsonEncode(widget.paymentDetailsRequest));
//   //           insertPaymentDetails();
//   //         } else {
//   //           onPaymentSuccess(payment_details.toString());
//   //         }
//   //       }
//   //     }
//   //   });
//   // }
//
//   buildBody() {
//     String initial_url =
//         "${AppConfig.BASE_URL}/paytm/payment/pay?payment_type=${widget.payment_type}&combined_order_id=${_combined_order_id}&amount=${widget.amount}&user_id=${user_id.$}&package_id=${widget.package_id}&email=${widget.email}";
//
//     print(initial_url);
//     if (_order_init == false &&
//         _combined_order_id == 0 &&
//         widget.payment_type == "cart_payment") {
//       return Container(
//         child: Center(
//           child: Text(AppLocalizations.of(context)!.common_creating_order),
//         ),
//       );
//     } else {
//       print("Initial Url => " + initial_url);
//       return SingleChildScrollView(
//         child: Container(
//           width: MediaQuery.of(context).size.width,
//           height: MediaQuery.of(context).size.height,
//           padding: EdgeInsets.only(top: MediaQuery.of(context).viewPadding.top),
//           child: WebView(
//             debuggingEnabled: true,
//             javascriptMode: JavascriptMode.unrestricted,
//             onWebViewCreated: (controller) {
//               _webViewController = controller;
//               _webViewController.loadUrl(initial_url);
//             },
//             onWebResourceError: (error) {
//               print("URL LOAD URL ${error.errorCode} ${error.description}");
//             },
//             onPageFinished: (page) {
//               print("FINISH URL $page");
//               if (page.contains("/paytm/payment/callback")) {
//                 getData();
//               }
//             },
//           ),
//         ),
//       );
//     }
//   }
//
//   onPaymentSuccess(payment_details) async {
//     Navigator.push(context, MaterialPageRoute(builder: (context) {
//       return Wallet(from_recharge: true);
//     }));
//   }
//
//   void insertPaymentDetails() async {
//     showProgressDialog();
//     MessageMaster? messageMaster =
//         await PaymentRepository().insertPaymentDetails(
//             onFailed: () {
//               hideProgressDialog();
//               showRedToast("oops something went wrong", context);
//             },
//             paymentDetailsRequest: widget.paymentDetailsRequest);
//
//     if (messageMaster != null) {
//       if (messageMaster.success) {
//         createAffialite();
//       } else {
//         showRedToast("failed to insert payment details", context);
//       }
//     } else {
//       showRedToast("oops something went wrong", context);
//     }
//   }
//
//   void createAffialite() async {
//     MessageMaster? messageMaster = await PaymentRepository().createAffiliate(
//         userId: user_id.$.toString(),
//         packageId: widget.paymentDetailsRequest.packageId,
//         pinCode: sendApiPincode,
//         sharing: packagesharing,
//         onFailed: () {
//           hideProgressDialog();
//           showRedToast("oops something went wrong", context);
//         });
//
//     hideProgressDialog();
//
//     if (messageMaster != null) {
//       if (messageMaster.success) {
//         Navigator.pushAndRemoveUntil(context,
//             CupertinoPageRoute(builder: (context) {
//           return AffiliateSuccessScreen(
//             isFromSeller: false,
//             isOfflinePayment: false,
//           );
//         }), (route) => false);
//       } else {
//         showRedToast("failed to insert payment details", context);
//       }
//     } else {
//       showRedToast("oops something went wrong", context);
//     }
//   }
// }
