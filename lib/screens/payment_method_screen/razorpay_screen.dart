import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:active_ecommerce_flutter/app_config.dart';
import 'package:active_ecommerce_flutter/custom/toast_component.dart';
import 'package:active_ecommerce_flutter/data_model/message_master.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/repositories/payment_repository.dart';
import 'package:active_ecommerce_flutter/screens/affiliate_success_screen.dart';
import 'package:active_ecommerce_flutter/screens/order_list.dart';
import 'package:active_ecommerce_flutter/screens/wallet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';import 'package:toast/toast.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../data_model/payment_details_request.dart';

class RazorpayScreen extends StatefulWidget {
  double amount;
  String payment_type;
  String payment_method_key;
  var package_id;
  PaymentDetailsRequest paymentDetailsRequest;

  RazorpayScreen(
      {Key? key,
      this.amount = 0.00,
      this.payment_type = "",
      this.package_id = "0",
      this.payment_method_key = "",
      required this.paymentDetailsRequest})
      : super(key: key);

  @override
  _RazorpayScreenState createState() => _RazorpayScreenState();
}

class _RazorpayScreenState extends State<RazorpayScreen> {
  int _combined_order_id = 0;
  bool _order_init = false;

  late WebViewController _webViewController;
  bool isPaymentProcessing = false;
  BuildContext? mContext;

  @override
  void initState() {
    super.initState();

    print(widget.payment_type);
    _initializeWebViewController();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: buildAppBar(context),
        body: Builder(builder: (context) {
          mContext = context;
          return buildBody();
        }),
      ),
    );
  }

  // void getData() {
  //   print('called.........');
  //   Map<String, dynamic> payment_details = Map();
  //
  //   _webViewController
  //       ?.runJavascriptReturningResult("document.body.innerText")
  //       .then((data) {
  //     // print("Data ${data}");
  //     try {
  //       //  printf("Razorpay Payment:=> ${jsonDecode(data).toString()}");
  //       if (data != null && data.isNotEmpty && data.contains("result")) {
  //         Map<String, dynamic> responseJSON;
  //         if (Platform.isAndroid) {
  //           responseJSON = jsonDecode(
  //               data.substring(1, data.length - 1).replaceAll(r'\', ""));
  //         } else {
  //           responseJSON = jsonDecode(data);
  //         }
  //         if (responseJSON != null && responseJSON["result"] == false) {
  //           showRedToast(responseJSON["message"], mContext!);
  //         } else if (responseJSON != null && responseJSON["result"] == true) {
  //           payment_details = responseJSON['payment_details'];
  //           // showGreenToast(responseJSON["message"], context);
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
  //         } else {
  //           print("failed to parse json");
  //         }
  //       } else {
  //         print("NOT STARTING WITH {");
  //       }
  //     } on Exception catch (e) {
  //       print(e.toString());
  //     }
  //   });
  // }

  void getData() {
    print('called.........');
    Map<String, dynamic> payment_details = Map();

    _webViewController
        ?.runJavaScriptReturningResult("document.body.innerText")
        .then((dynamic data) {
      if (data is String) {
        try {
          //  printf("Razorpay Payment:=> ${jsonDecode(data).toString()}");
          if (data.isNotEmpty && data.contains("result")) {
            Map<String, dynamic> responseJSON;
            if (Platform.isAndroid) {
              responseJSON = jsonDecode(
                  data.substring(1, data.length - 1).replaceAll(r'\', ""));
            } else {
              responseJSON = jsonDecode(data);
            }
            if (responseJSON != null && responseJSON["result"] == false) {
              showRedToast(responseJSON["message"], mContext!);
            } else if (responseJSON != null && responseJSON["result"] == true) {
              payment_details = responseJSON['payment_details'];
              // showGreenToast(responseJSON["message"], context);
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
            } else {
              print("failed to parse json");
            }
          } else {
            print("NOT STARTING WITH {");
          }
        } on Exception catch (e) {
          print(e.toString());
        }
      } else {
        print("Data is not a String");
      }
    });
  }

  void _initializeWebViewController() {
    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {
            print("UUUU => $url");
            if (url.contains("https://api.razorpay.com/v1/checkout/onyx")) {
              isPaymentProcessing = true;
              setState(() {});
            }
          },
          onPageFinished: (page) {
            print(page.toString());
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

  onPaymentSuccess(payment_details) async {
    print("b");

    var razorpayPaymentSuccessResponse = await PaymentRepository()
        .getRazorpayPaymentSuccessResponse(
            widget.payment_type, widget.amount, payment_details);

    if (razorpayPaymentSuccessResponse.result == false) {
      print("c");
      CommonUtils.showRedToast(
          razorpayPaymentSuccessResponse.message ?? '', mContext!);
      Navigator.pop(mContext!);
      return;
    }

    if (widget.payment_type == "cart_payment") {
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return OrderInquiryList(from_checkout: true);
      }));
    } else if (widget.payment_type == "wallet_payment") {
      print("d");
      Navigator.push(context, CupertinoPageRoute(builder: (context) {
        return Wallet(from_recharge: true);
      }));
    }
  }

  // https://api.razorpay.com/v1/checkout/onyx

  buildBody() {
    String initial_url =
        "${AppConfig.BASE_URL}/razorpay/pay-with-razorpay?payment_type=${widget.payment_type}&amount=${widget.amount}&user_id=${user_id.$}";

    if (widget.package_id != null) {
      initial_url = "$initial_url&package_id=${widget.package_id}";
    }

    print("init url");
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
      _webViewController.loadRequest(Uri.parse(initial_url));
      return SizedBox.expand(
        child: Container(
          child: Stack(
            children: [
              // WebView(
              //   debuggingEnabled: false,
              //   javascriptMode: JavascriptMode.unrestricted,
              //   onPageStarted: (String url) {
              //     print("UUUU => $url");
              //     if (url
              //         .contains("https://api.razorpay.com/v1/checkout/onyx")) {
              //       isPaymentProcessing = true;
              //       setState(() {});
              //     }
              //   },
              //   onWebViewCreated: (controller) {
              //     _webViewController = controller;
              //     _webViewController.loadUrl(initial_url);
              //   },
              //   onWebResourceError: (error) {},
              //   onPageFinished: (page) {
              //     print(page.toString());
              //     getData();
              //   },
              // ),
              WebViewWidget(controller: _webViewController),
              if (isPaymentProcessing)
                Container(
                  color: Colors.white,
                  constraints: BoxConstraints.expand(),
                  padding: EdgeInsets.symmetric(horizontal: 40.0),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(
                          color: MyTheme.accent_color,
                          strokeWidth: 1.0,
                        ),
                        SizedBox(
                          height: 30.0,
                        ),
                        Text(
                          "Please do not press back or close the app while we are processing your payment.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16.0,
                            color: Colors.red,
                          ),
                        )
                      ],
                    ),
                  ),
                )
            ],
          ),
        ),
      );
    }
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      centerTitle: true,
      leading: Builder(
        builder: (context) => isPaymentProcessing
            ? SizedBox.shrink()
            : IconButton(
                icon: Icon(CupertinoIcons.arrow_left, color: MyTheme.dark_grey),
                onPressed: () => Navigator.of(context).pop(),
              ),
      ),
      title: Text(
        AppLocalizations.of(context)!.razorpay_screen_pay_with_razorpay,
        style: TextStyle(fontSize: 16, color: MyTheme.accent_color),
      ),
      elevation: 0.0,
      titleSpacing: 0,
    );
  }

  void insertPaymentDetails() async {
    MessageMaster? messageMaster =
        await PaymentRepository().insertPaymentDetails(
            onFailed: () {
              showRedToast("oops something went wrong", context);
            },
            paymentDetailsRequest: widget.paymentDetailsRequest);

    if (messageMaster != null) {
      if (messageMaster.success) {
        createAffialite();
      } else {
        showRedToast("failed to insert payment details", context);
      }
    } else {
      showRedToast("oops something went wrong", context);
    }
  }

  void createAffialite() async {
    MessageMaster? messageMaster = await PaymentRepository().createAffiliate(
        userId: user_id.$.toString(),
        packageId: widget.paymentDetailsRequest.packageId,
        pinCode: sendApiPincode,
        sharing: packagesharing,
        onFailed: () {
          showRedToast("oops something went wrong", context);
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
        showRedToast("failed to insert payment details", context);
      }
    } else {
      showRedToast("oops something went wrong", context);
    }
  }
}
