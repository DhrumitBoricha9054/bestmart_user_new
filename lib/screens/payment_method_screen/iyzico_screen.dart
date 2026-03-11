import 'dart:convert';
import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/custom/toast_component.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/repositories/payment_repository.dart';
import 'package:active_ecommerce_flutter/screens/order_list.dart';
import 'package:active_ecommerce_flutter/screens/wallet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';import 'package:toast/toast.dart';
import 'package:webview_flutter/webview_flutter.dart';

class IyzicoScreen extends StatefulWidget {
  double amount;
  String payment_type;
  String payment_method_key;
  var package_id;

  IyzicoScreen(
      {Key? key,
        this.amount = 0.00,
        this.payment_type = "",
        this.package_id = "0",
        this.payment_method_key = ""})
      : super(key: key);

  @override
  _IyzicoScreenState createState() => _IyzicoScreenState();
}

class _IyzicoScreenState extends State<IyzicoScreen> {
  int _combined_order_id = 0;
  bool _order_init = false;

  late final WebViewController _webViewController;

  @override
  void initState() {
    super.initState();

    // if (widget.payment_type == "cart_payment") {
    //   createOrder();
    // }

    _initializeWebViewController();
  }

  void _initializeWebViewController() {
    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {
            print(url);
            getData();
          },
          onWebResourceError: (WebResourceError error) {
            print("Web resource error: $error");
          },
          onNavigationRequest: (NavigationRequest request) {
            return NavigationDecision.navigate;
          },
        ),
      );
  }

  // createOrder() async {
  //   var orderCreateResponse = await PaymentRepository()
  //       .getOrderCreateResponse(widget.payment_method_key);
  //
  //   if (orderCreateResponse.result == false) {
  //     ToastComponent.showDialog(orderCreateResponse.message,
  //         gravity: Toast.center, duration: Toast.lengthLong);
  //     Navigator.of(context).pop();
  //     return;
  //   }
  //
  //   _combined_order_id = orderCreateResponse.combined_order_id;
  //   _order_init = true;
  //   setState(() {});
  // }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: buildAppBar(context),
        body: buildBody(),
      ),
    );
  }

  void getData() {
    print('called.........');
    var payment_details = '';
    _webViewController
        .runJavaScriptReturningResult("document.body.innerText")
        .then((data) {
      // var decodedJSON = jsonDecode(data);
      print("Lyzico Payment:=>  $data");
      Map<String, dynamic> responseJSON = jsonDecode(data.toString());
      //print(responseJSON.toString());
      if (responseJSON["result"] == false) {
        Toast.show(responseJSON["message"],
            duration: Toast.lengthLong, gravity: Toast.center);

        Navigator.pop(context);
      } else if (responseJSON["result"] == true) {
        print("a");
        payment_details = responseJSON['payment_details'];
        onPaymentSuccess(payment_details);
      }
    });
  }

  onPaymentSuccess(payment_details) async {
    print("b");

    var iyzicoPaymentSuccessResponse = await PaymentRepository()
        .getIyzicoPaymentSuccessResponse(
        widget.payment_type, widget.amount, payment_details);

    if (iyzicoPaymentSuccessResponse.result == false) {
      print("c");
      Toast.show(iyzicoPaymentSuccessResponse.message ?? '',
          duration: Toast.lengthLong, gravity: Toast.center);
      Navigator.pop(context);
      return;
    }

    Toast.show(iyzicoPaymentSuccessResponse.message ?? '',
        duration: Toast.lengthLong, gravity: Toast.center);
    if (widget.payment_type == "cart_payment") {
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return OrderInquiryList(from_checkout: true);
      }));
    } else if (widget.payment_type == "wallet_payment") {
      print("d");
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return Wallet(from_recharge: true);
      }));
    }
  }

  buildBody() {
    String initial_url =
        "${AppConfig.BASE_URL}/iyzico/init?payment_type=${widget.payment_type}&amount=${widget.amount}&user_id=${user_id.$}&package_id=${widget.package_id}";

    //print("init url");
    print(initial_url);

    if (_order_init == false &&
        _combined_order_id == 0 &&
        widget.payment_type == "cart_payment") {
      return Container(
        child: Center(
          child: Text(AppLocalizations.of(context)!.common_creating_order),
        ),
      );
    } else {
      return SizedBox.expand(
        child: Container(
          child: WebViewWidget(controller: _webViewController),
        ),
      );
    }
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      centerTitle: true,
      leading: Builder(
        builder: (context) => IconButton(
          icon: Icon(CupertinoIcons.arrow_left, color: MyTheme.dark_grey),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      title: Text(
        AppLocalizations.of(context)!.iyzico_screen_pay_with_iyzico,
        style: TextStyle(fontSize: 16, color: MyTheme.accent_color),
      ),
      elevation: 0.0,
      titleSpacing: 0,
    );
  }
}



// import 'dart:convert';
//
// import 'package:active_ecommerce_flutter/app_config.dart';
// import 'package:active_ecommerce_flutter/custom/toast_component.dart';
// import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
// import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
// import 'package:active_ecommerce_flutter/my_theme.dart';
// import 'package:active_ecommerce_flutter/repositories/payment_repository.dart';
// import 'package:active_ecommerce_flutter/screens/order_list.dart';
// import 'package:active_ecommerce_flutter/screens/wallet.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import '../../l10n/app_localizations.dart';// import 'package:toast/toast.dart';
// import 'package:webview_flutter/webview_flutter.dart';
//
// class IyzicoScreen extends StatefulWidget {
//   double amount;
//   String payment_type;
//   String payment_method_key;
//   var package_id;
//
//   IyzicoScreen(
//       {Key? key,
//       this.amount = 0.00,
//       this.payment_type = "",
//       this.package_id = "0",
//       this.payment_method_key = ""})
//       : super(key: key);
//
//   @override
//   _IyzicoScreenState createState() => _IyzicoScreenState();
// }
//
// class _IyzicoScreenState extends State<IyzicoScreen> {
//   int _combined_order_id = 0;
//   bool _order_init = false;
//
//   WebViewController? _webViewController;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // if (widget.payment_type == "cart_payment") {
//     //   createOrder();
//     // }
//   }
//
//   // createOrder() async {
//   //   var orderCreateResponse = await PaymentRepository()
//   //       .getOrderCreateResponse(widget.payment_method_key);
//   //
//   //   if (orderCreateResponse.result == false) {
//   //     ToastComponent.showDialog(orderCreateResponse.message,
//   //         gravity: Toast.center, duration: Toast.lengthLong);
//   //     Navigator.of(context).pop();
//   //     return;
//   //   }
//   //
//   //   _combined_order_id = orderCreateResponse.combined_order_id;
//   //   _order_init = true;
//   //   setState(() {});
//   // }
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: buildAppBar(context),
//         body: buildBody(),
//       ),
//     );
//   }
//
//   void getData() {
//     print('called.........');
//     var payment_details = '';
//     _webViewController
//         ?.runJavaScriptReturningResult("document.body.innerText")
//         .then((data) {
//       // var decodedJSON = jsonDecode(data);
//       printf("Lyzico Payment:=>  $data");
//       Map<String, dynamic> responseJSON = jsonDecode(data.toString());
//       //print(responseJSON.toString());
//       if (responseJSON["result"] == false) {
//         Toast.show(responseJSON["message"],
//             duration: Toast.lengthLong, gravity: Toast.center);
//
//         Navigator.pop(context);
//       } else if (responseJSON["result"] == true) {
//         print("a");
//         payment_details = responseJSON['payment_details'];
//         onPaymentSuccess(payment_details);
//       }
//     });
//   }
//
//   onPaymentSuccess(payment_details) async {
//     print("b");
//
//     var iyzicoPaymentSuccessResponse = await PaymentRepository()
//         .getIyzicoPaymentSuccessResponse(
//             widget.payment_type, widget.amount, payment_details);
//
//     if (iyzicoPaymentSuccessResponse.result == false) {
//       print("c");
//       Toast.show(iyzicoPaymentSuccessResponse.message ?? '',
//           duration: Toast.lengthLong, gravity: Toast.center);
//       Navigator.pop(context);
//       return;
//     }
//
//     Toast.show(iyzicoPaymentSuccessResponse.message ?? '',
//         duration: Toast.lengthLong, gravity: Toast.center);
//     if (widget.payment_type == "cart_payment") {
//       Navigator.push(context, MaterialPageRoute(builder: (context) {
//         return OrderInquiryList(from_checkout: true);
//       }));
//     } else if (widget.payment_type == "wallet_payment") {
//       print("d");
//       Navigator.push(context, MaterialPageRoute(builder: (context) {
//         return Wallet(from_recharge: true);
//       }));
//     }
//   }
//
//   buildBody() {
//     String initial_url =
//         "${AppConfig.BASE_URL}/iyzico/init?payment_type=${widget.payment_type}&amount=${widget.amount}&user_id=${user_id.$}&package_id=${widget.package_id}";
//
//     //print("init url");
//     print(initial_url);
//
//     if (_order_init == false &&
//         _combined_order_id == 0 &&
//         widget.payment_type == "cart_payment") {
//       return Container(
//         child: Center(
//           child: Text(AppLocalizations.of(context)!.common_creating_order),
//         ),
//       );
//     } else {
//       return SizedBox.expand(
//         child: Container(
//           child: WebView(
//             debuggingEnabled: false,
//             javascriptMode: JavascriptMode.unrestricted,
//             onWebViewCreated: (controller) {
//               _webViewController = controller;
//               _webViewController.loadUrl(initial_url);
//             },
//             onWebResourceError: (error) {},
//             onPageFinished: (page) {
//               print(page.toString());
//               getData();
//             },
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
//         AppLocalizations.of(context)!.iyzico_screen_pay_with_iyzico,
//         style: TextStyle(fontSize: 16, color: MyTheme.accent_color),
//       ),
//       elevation: 0.0,
//       titleSpacing: 0,
//     );
//   }
// }
