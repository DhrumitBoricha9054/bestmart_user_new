import 'package:active_ecommerce_flutter/custom/style.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'main.dart';

class AffiliateSuccessScreen extends StatefulWidget {
  bool isFromSeller;
  bool isOfflinePayment;

  AffiliateSuccessScreen(
      {Key? key, required this.isFromSeller, required this.isOfflinePayment})
      : super(key: key);

  @override
  State<AffiliateSuccessScreen> createState() => _AffiliateSuccessScreenState();
}

class _AffiliateSuccessScreenState extends State<AffiliateSuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        Navigator.pushAndRemoveUntil(context,
            CupertinoPageRoute(builder: (context) {
          return Main();
        }), (route) => false);
        return Future(() => true);
      },
      child: Scaffold(
        body: Container(
          padding: EdgeInsets.all(20.0),
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      color: Colors.green,
                      size: 80.0,
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    Text(
                      (widget.isOfflinePayment != null &&
                              widget.isOfflinePayment)
                          ? "Offline payment has been done. Please wait for response"
                          : (widget.isFromSeller
                              ? "You have successfully completed"
                              : "You have successfully become affiliate partner!"),
                      textAlign: TextAlign.center,
                      style: MyStyle.appBarStyle,
                    ),
                    SizedBox(
                      height: 20.0,
                    ),
                    TextButton(
                        style: TextButton.styleFrom(
                            backgroundColor: MyTheme.accent_color,
                            minimumSize: Size(
                                MediaQuery.of(context).size.width * 0.7, 40.0)),
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(context,
                              CupertinoPageRoute(builder: (context) {
                            return Main();
                          }), (route) => false);
                        },
                        child: Text(
                          "Back to home",
                          style: TextStyle(color: Colors.white),
                        )),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
