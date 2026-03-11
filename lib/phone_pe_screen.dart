// import 'dart:convert';
//
// import 'package:active_ecommerce_flutter/app_config.dart';
// import 'package:active_ecommerce_flutter/custom/toast_component.dart';
// import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
// import 'package:active_ecommerce_flutter/my_theme.dart';
// import 'package:active_ecommerce_flutter/repositories/payment_repository.dart';
// import 'package:active_ecommerce_flutter/screens/order_list.dart';
// import 'package:active_ecommerce_flutter/screens/profile.dart';
// import 'package:active_ecommerce_flutter/screens/wallet.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import '../../l10n/app_localizations.dart';// import 'package:webview_flutter/webview_flutter.dart';
//
// import 'data_model/currency_response.dart';
// import 'data_model/login_response.dart';
//
// class SystemConfig{
//   static CurrencyInfo? defaultCurrency;
//   static BuildContext? context;
//   static CurrencyInfo? systemCurrency;
//   static User? systemUser;
//   static bool isShownSplashScreed = false;
// }
//
// class PhonepayScreen extends StatefulWidget {
//   double? amount;
//   String payment_type;
//   String? payment_method_key;
//   String package_id;
//   int? orderId;
//   PhonepayScreen(
//       {Key? key,
//         this.amount = 0.00,
//         this.orderId = 0,
//         this.payment_type = "",
//         this.payment_method_key = "",
//         this.package_id = "0"})
//       : super(key: key);
//
//   @override
//   PhonepayScreenState createState() => PhonepayScreenState();
// }
//
// class PhonepayScreenState extends State<PhonepayScreen> {
//   int? _combined_order_id = 0;
//   bool _order_init = false;
//
//   WebViewController _webViewController = WebViewController();
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     if (widget.payment_type == "cart_payment") {
//       createOrder();
//     } else {
//       phonepay();
//     }
//   }
//
//   phonepay() {
//     String _initial_url =
//         "${AppConfig.BASE_URL}/phonepe/payment/pay?payment_type=${widget.payment_type}&combined_order_id=${_combined_order_id}&amount=${widget.amount}&user_id=${user_id.$}&package_id=${widget.package_id}&order_id=${widget.orderId}";
//
//     print(_initial_url);
//
//     _webViewController
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setBackgroundColor(const Color(0x00000000))
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onWebResourceError: (error) {},
//           onPageFinished: (page) {
//             if (page.contains("/phonepe/redirecturl")) {
//               getData();
//             }
//           },
//         ),
//       )
//       ..loadRequest(Uri.parse(_initial_url), headers: {
//         "Content-Type": "application/json",
//         "App-Language": app_language.$,
//         "Accept": "application/json",
//         "System-Key": AppConfig.system_key,
//         "Authorization": "Bearer ${access_token.$}",
//         "Currency-Code": SystemConfig.systemCurrency?.code ?? '',
//         "Currency-Exchange-Rate":
//         SystemConfig.systemCurrency?.exchangeRate,
//       });
//   }
//
//   createOrder() async {
//     var orderCreateResponse = await PaymentRepository()
//         .getOrderCreateResponse(widget.payment_method_key);
//
//     if (orderCreateResponse.result == false) {
//       ToastComponent.showDialog(
//         orderCreateResponse.message,
//       );
//       Navigator.of(context).pop();
//       return;
//     }
//
//     _combined_order_id = orderCreateResponse.combined_order_id;
//     _order_init = true;
//     setState(() {});
//     phonepay();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection:
//       app_language_rtl.$! ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: buildAppBar(context),
//         body: buildBody(),
//       ),
//     );
//   }
//
//   void getData() {
//     _webViewController
//         .runJavaScriptReturningResult("document.body.innerText")
//         .then((data) {
//       var responseJSON = jsonDecode(data as String);
//       if (responseJSON.runtimeType == String) {
//         responseJSON = jsonDecode(responseJSON);
//       }
//       if (responseJSON["result"] == false) {
//         ToastComponent.showDialog(
//           responseJSON["message"],
//         );
//
//         Navigator.pop(context);
//       } else if (responseJSON["result"] == true) {
//         ToastComponent.showDialog(
//           responseJSON["message"],
//         );
//
//         if (widget.payment_type == "cart_payment") {
//           Navigator.pushReplacement(context,
//               MaterialPageRoute(builder: (context) {
//                 return OrderInquiryList(from_checkout: true);
//               }));
//         } else if (widget.payment_type == "order_re_payment") {
//           Navigator.push(context, MaterialPageRoute(builder: (context) {
//             return OrderInquiryList(from_checkout: true);
//           }));
//         } else if (widget.payment_type == "wallet_payment") {
//           Navigator.pushReplacement(context,
//               MaterialPageRoute(builder: (context) {
//                 return Wallet(from_recharge: true);
//               }));
//         } else if (widget.payment_type == "customer_package_payment") {
//           Navigator.pushReplacement(context,
//               MaterialPageRoute(builder: (context) {
//                 return Profile();
//               }));
//         }
//       }
//     });
//   }
//
//   buildBody() {
//     if (_order_init == false &&
//         _combined_order_id == 0 &&
//         widget.payment_type == "cart_payment") {
//       return Container(
//         child: Center(
//           child: Text("Creating order"),
//         ),
//       );
//     } else {
//       return SingleChildScrollView(
//         child: Container(
//           width: MediaQuery.of(context).size.width,
//           height: MediaQuery.of(context).size.height,
//           child: WebViewWidget(
//             controller: _webViewController,
//           ),
//         ),
//       );
//     }
//   }
//
//   AppBar buildAppBar(BuildContext context) {
//     return AppBar(
//       backgroundColor: Colors.white,
//       centerTitle: true,
//       leading: Builder(
//         builder: (context) => IconButton(
//           icon: Icon(CupertinoIcons.arrow_left, color: MyTheme.dark_grey),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//       ),
//       title: Text(
//         "Pay with Phonepay",
//         style: TextStyle(fontSize: 16, color: MyTheme.accent_color),
//       ),
//       elevation: 0.0,
//       titleSpacing: 0,
//     );
//   }
//


/// up side old code

// import 'dart:convert';
//
// import 'package:active_ecommerce_flutter/app_config.dart';
// import 'package:active_ecommerce_flutter/custom/toast_component.dart';
// import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
// import 'package:active_ecommerce_flutter/my_theme.dart';
// import 'package:active_ecommerce_flutter/repositories/payment_repository.dart';
// import 'package:active_ecommerce_flutter/screens/order_list.dart';
// import 'package:active_ecommerce_flutter/screens/profile.dart';
// import 'package:active_ecommerce_flutter/screens/wallet.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import '../../l10n/app_localizations.dart';// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';
//
// import 'data_model/currency_response.dart';
// import 'data_model/login_response.dart';
//
// class SystemConfig{
//   static CurrencyInfo? defaultCurrency;
//   static BuildContext? context;
//   static CurrencyInfo? systemCurrency;
//   static User? systemUser;
//   static bool isShownSplashScreed = false;
// }
//
// class PhonepayScreen extends StatefulWidget {
//   double? amount;
//   String payment_type;
//   String? payment_method_key;
//   String package_id;
//   int? orderId;
//   PhonepayScreen(
//       {Key? key,
//         this.amount = 0.00,
//         this.orderId = 0,
//         this.payment_type = "",
//         this.payment_method_key = "",
//         this.package_id = "0"})
//       : super(key: key);
//
//   @override
//   PhonepayScreenState createState() => PhonepayScreenState();
// }
//
// class PhonepayScreenState extends State<PhonepayScreen> {
//   int? _combined_order_id = 0;
//   bool _order_init = false;
//
//   WebViewController _webViewController = WebViewController();
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     _initWebViewController();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       loadInitialUrl();
//     });
//   }
//
//   void _initWebViewController() {
//     late final PlatformWebViewControllerCreationParams params;
//     if (WebViewPlatform.instance is WebKitWebViewPlatform) {
//       params = WebKitWebViewControllerCreationParams(
//         allowsInlineMediaPlayback: true,
//         mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
//       );
//     } else {
//       params = const PlatformWebViewControllerCreationParams();
//     }
//
//     _webViewController = WebViewController.fromPlatformCreationParams(params)
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setBackgroundColor(const Color(0x00000000))
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onProgress: (int progress) {
//             // Update loading bar.
//           },
//           onPageStarted: (String url) {},
//           onPageFinished: (String url) {
//             if (url.contains("/paytm/payment/callback")) {
//               getData();
//             }
//           },
//           onWebResourceError: (WebResourceError error) {
//             print("URL LOAD ERROR: ${error.errorCode} ${error.description}");
//           },
//           onNavigationRequest: (NavigationRequest request) {
//             if (request.url.startsWith('https://www.youtube.com/')) {
//               return NavigationDecision.prevent;
//             }
//             return NavigationDecision.navigate;
//           },
//         ),
//       );
//   }
//
//   void loadInitialUrl() {
//     String initial_url =
//         "${AppConfig.BASE_URL}/phonepe/payment/pay?payment_type=${widget.payment_type}&combined_order_id=${_combined_order_id}&amount=${widget.amount}&user_id=${user_id.$}&package_id=${widget.package_id}&order_id=${widget.orderId}";
//
//     print("Called.......................");
//
//     // if (widget.refferalCode != null && widget.refferalCode!.isNotEmpty) {
//     //   initial_url = "$initial_url&referral_code=${widget.refferalCode}";
//     // }
//
//     // if (widget.coupon_code != null && widget.coupon_code!.isNotEmpty) {
//     //   initial_url = "$initial_url&coupon_code=${widget.coupon_code}";
//     // }
//     // if (widget.gstNo != null &&
//     //     widget.gstNo!.isNotEmpty &&
//     //     widget.companyName != null &&
//     //     widget.companyName!.isNotEmpty) {
//     //   initial_url = "$initial_url&gst_number=${widget.gstNo}&company_name=${widget.companyName}";
//     // }
//
//     print(initial_url);
//
//     if (_webViewController != null) {
//       _webViewController.loadRequest(Uri.parse(initial_url));
//     } else {
//       // Handle the case where _webViewController is null
//       print("WebViewController is not initialized.");
//     }
//   }
//
//   // phonepay() {
//   //   String _initial_url =
//   //       "${AppConfig.BASE_URL}/phonepe/payment/pay?payment_type=${widget.payment_type}&combined_order_id=${_combined_order_id}&amount=${widget.amount}&user_id=${user_id.$}&package_id=${widget.package_id}&order_id=${widget.orderId}";
//   //
//   //   print(_initial_url);
//   //
//   //   _webViewController
//   //     ..setJavaScriptMode(JavaScriptMode.unrestricted)
//   //     ..setBackgroundColor(const Color(0x00000000))
//   //     ..setNavigationDelegate(
//   //       NavigationDelegate(
//   //         onWebResourceError: (error) {},
//   //         onPageFinished: (page) {
//   //           if (page.contains("/phonepe/redirecturl")) {
//   //             getData();
//   //           }
//   //         },
//   //       ),
//   //     )
//   //     ..loadRequest(Uri.parse(_initial_url), headers: {
//   //       "Content-Type": "application/json",
//   //       "App-Language": app_language.$,
//   //       "Accept": "application/json",
//   //       "System-Key": AppConfig.system_key,
//   //       "Authorization": "Bearer ${access_token.$}",
//   //       "Currency-Code": SystemConfig.systemCurrency?.code ?? '',
//   //       "Currency-Exchange-Rate":
//   //       SystemConfig.systemCurrency?.exchangeRate,
//   //     });
//   // }
//
//   // createOrder() async {
//   //   var orderCreateResponse = await PaymentRepository()
//   //       .getOrderCreateResponse(widget.payment_method_key);
//   //
//   //   if (orderCreateResponse.result == false) {
//   //     ToastComponent.showDialog(
//   //       orderCreateResponse.message,
//   //     );
//   //     Navigator.of(context).pop();
//   //     return;
//   //   }
//   //
//   //   _combined_order_id = orderCreateResponse.combined_order_id;
//   //   _order_init = true;
//   //   setState(() {});
//   //   phonepay();
//   // }
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection:
//       app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: buildAppBar(context),
//         // body: WebViewWidget(controller: _webViewController),
//         body: buildBody(),
//       ),
//     );
//   }
//
//   void getData() {
//     _webViewController
//         .runJavaScriptReturningResult("document.body.innerText")
//         .then((data) {
//       var responseJSON = jsonDecode(data as String);
//       if (responseJSON.runtimeType == String) {
//         responseJSON = jsonDecode(responseJSON);
//       }
//       if (responseJSON["result"] == false) {
//         ToastComponent.showDialog(
//           responseJSON["message"],
//         );
//
//         Navigator.pop(context);
//       } else if (responseJSON["result"] == true) {
//         ToastComponent.showDialog(
//           responseJSON["message"],
//         );
//
//         if (widget.payment_type == "cart_payment") {
//           Navigator.pushReplacement(context,
//               MaterialPageRoute(builder: (context) {
//                 return OrderInquiryList(from_checkout: true);
//               }));
//         } else if (widget.payment_type == "order_re_payment") {
//           Navigator.push(context, MaterialPageRoute(builder: (context) {
//             return OrderInquiryList(from_checkout: true);
//           }));
//         } else if (widget.payment_type == "wallet_payment") {
//           Navigator.pushReplacement(context,
//               MaterialPageRoute(builder: (context) {
//                 return Wallet(from_recharge: true);
//               }));
//         } else if (widget.payment_type == "customer_package_payment") {
//           Navigator.pushReplacement(context,
//               MaterialPageRoute(builder: (context) {
//                 return Profile();
//               }));
//         }
//       }
//     });
//   }
//
//   buildBody() {
//     if (_order_init == false &&
//         _combined_order_id == 0 &&
//         widget.payment_type == "cart_payment") {
//       return Container(
//         child: Center(
//           child: Text("Creating order"),
//         ),
//       );
//     } else {
//       return SingleChildScrollView(
//         child: Container(
//           width: MediaQuery.of(context).size.width,
//           height: MediaQuery.of(context).size.height,
//           child: WebViewWidget(
//             controller: _webViewController,
//           ),
//         ),
//       );
//     }
//   }
//
//   AppBar buildAppBar(BuildContext context) {
//     return AppBar(
//       backgroundColor: Colors.white,
//       centerTitle: true,
//       leading: Builder(
//         builder: (context) => IconButton(
//           icon: Icon(CupertinoIcons.arrow_left, color: MyTheme.dark_grey),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//       ),
//       title: Text(
//         "Pay with Phonepay",
//         style: TextStyle(fontSize: 16, color: MyTheme.accent_color),
//       ),
//       elevation: 0.0,
//       titleSpacing: 0,
//     );
//   }
// }

///

import 'package:active_ecommerce_flutter/screens/home.dart';
import 'package:active_ecommerce_flutter/screens/main.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:one_context/one_context.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';


class PhonePeWebViewPage extends StatefulWidget {
  final String url;

  PhonePeWebViewPage({required this.url});

  @override
  _PhonePeWebViewPageState createState() => _PhonePeWebViewPageState();
}

class _PhonePeWebViewPageState extends State<PhonePeWebViewPage> {
  WebViewController _controller = WebViewController();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Initialize WebView on iOS
    _initWebViewController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadInitialUrl();
    });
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

    _controller = WebViewController.fromPlatformCreationParams(params)
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {
            // if (url.contains("/paytm/payment/callback")) {
            //   getData();
            // }
            if (url.contains("/phonepe/payment/callback")) {
              Navigator.pushAndRemoveUntil(
                  OneContext().context!,
                  MaterialPageRoute(builder: (context) => Main()),
                      (route) => false);
            }

            print(".......... On Page Finished ..............");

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

    print(widget.url);

    if (_controller != null) {
      _controller.loadRequest(Uri.parse(widget.url));
    } else {
      // Handle the case where _webViewController is null
      print("WebViewController is not initialized.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Payment with Phonepe'),
      ),
      body: Stack(
        children: <Widget>[
          WebViewWidget(controller: _controller),
        ],
      ),
    );
  }
}
