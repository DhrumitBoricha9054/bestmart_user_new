import 'dart:math';

import 'package:active_ecommerce_flutter/custom/lang_text.dart';
import 'package:active_ecommerce_flutter/data_model/inquiry_list_master.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/repositories/inquiry_repository.dart';
import 'package:active_ecommerce_flutter/screens/chat_view.dart';
import 'package:active_ecommerce_flutter/ui_elements/round_image_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';import 'package:intl/intl.dart';

class InquiryListView extends StatefulWidget {
  final bool fromBottomBar;

  const InquiryListView({Key? key, this.fromBottomBar = false})
      : super(key: key);

  @override
  _InquiryListViewState createState() => _InquiryListViewState();
}

class _InquiryListViewState extends State<InquiryListView> {
  int totalInquiry = 0;
  List<InquiryDetails> inquiryList = [];
  bool isApiLoading = false;
  int page = 0;
  int totalIsUnread = 0;

  @override
  void initState() {
    super.initState();
    getInquiryList();
  }

  void loadMore() async {
    // inquiryList.add(null);
    inquiryList.clear();
    isApiLoading = true;
    setState(() {});
    getInquiryList();
  }

  void getInquiryList() async {
    print("dfdfdfddfdfdfdfdfdfdfdf");

    if (page == 0) {
      isApiLoading = true;
      setState(() {});
    }
    InquiryListMaster inquiryListMaster =
        await InquiryRepository().getInquiryList(
            page: page,
            onFailed: () {
              CommonUtils.showRedToast("Failed to get inquiry list", context);
            });
    isApiLoading = false;
    if (inquiryList.length > 0) {
      inquiryList.removeLast();
    }

    if (inquiryListMaster.data.isNotEmpty) {
      inquiryList.addAll(inquiryListMaster.data);
      inquiryList.forEach((element) {
        if (element.isRead == 0) {
          totalIsUnread = totalIsUnread + 1;
        }
      });
      CommonUtils.totalUnRead = totalIsUnread;
    } else {
      print("Failed to get the list");
      CommonUtils.totalUnRead = 0;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    Widget inquiryListView = ListView.builder(
        itemCount: inquiryList.length,
        shrinkWrap: true,
        physics: ClampingScrollPhysics(),
        itemBuilder: (context, index) {
          if (inquiryList[index].customerInfo.name.isNotEmpty) {
            // Show seller inquiry item if we have seller info
            return getInquiryItem(inquiryDetails: inquiryList[index]);
          } else {
            // Show subcategory item for general inquiries
            return getInquirySubCategoryItem(
                inquiryDetails: inquiryList[index]);
          }
        });

    final notificationListener = (inquiryList.length > 0)
        // ? NotificationListener<ScrollNotification>(
        //     child: inquiryListView,
        //     onNotification: (ScrollNotification scrollInfo) {
        //       if (scrollInfo.metrics.pixels ==
        //           scrollInfo.metrics.maxScrollExtent) {
        //         if (!isApiLoading) {
        //           print("Load more....");
        //           page = page + 1;
        //           loadMore();
        //         }
        //       }
        //     },
        //   )

        /// upper code old code

        ? NotificationListener<ScrollNotification>(
            child: inquiryListView,
            onNotification: (ScrollNotification scrollInfo) {
              if (scrollInfo is ScrollEndNotification &&
                  scrollInfo.metrics.extentAfter == 0) {
                // Check if the scroll event is at the bottom of the list
                if (!isApiLoading) {
                  print("Load more....");
                  page++; // Increment page number
                  loadMore();
                }
              }
              return false; // Return false to continue bubbling the notification
            },
          )
        : Center(
            child: Text(LangText(context).local!.noInquiriesFound),
          );

    return Scaffold(
      appBar: AppBar(
        //backgroundColor: Colors.white,
        centerTitle: false,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(CupertinoIcons.arrow_left, color: MyTheme.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        title: Text(
          AppLocalizations.of(context)!.profile_screen_inquiry_history,
          style: TextStyle(
              fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
        ),
        elevation: 0.0,
        titleSpacing: 0,
      ),
      body: Container(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // buildTopSection(context),
          SizedBox(
            height: 10.0,
          ),
          (isApiLoading && page == 0)
              ? Container(
                  height: MediaQuery.of(context).size.height * 0.8,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: MyTheme.accent_color,
                      strokeWidth: 1,
                    ),
                  ),
                )
              : Flexible(child: notificationListener)
        ],
      )),
    );
  }

  // Column buildTopSection(BuildContext context) {
  //   return Column(
  //     children: [
  //       buildAppBar(context),
  //     ],
  //   );
  // }

  // Visibility buildAppBar(BuildContext context) {
  //   return Visibility(
  //       visible: !widget.fromBottomBar,
  //       child: SizedBox(
  //         height: AppBar().preferredSize.height + 20,
  //         child: MyAppBar(
  //                 context: context, title: LangText(context).local.inquiries)
  //             .show(),
  //       ));
  // }

  Widget getInquiryItem({required InquiryDetails inquiryDetails}) {
    return Container(
      constraints: BoxConstraints(minHeight: 100.0),
      margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
      padding: EdgeInsets.all(10.0),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.0),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.grey,
                spreadRadius: 1.0,
                blurRadius: 1.0,
                offset: Offset.zero)
          ]),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            clipBehavior: Clip.antiAlias,
            decoration:
                BoxDecoration(borderRadius: BorderRadius.circular(10.0)),
            child: RoundImage(
              imageUrl: "${inquiryDetails.customerInfo.image}",
              height: 50.0,
              width: 50.0,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(
            width: 10.0,
          ),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      flex: 2,
                      fit: FlexFit.tight,
                      child: Text(
                        "${inquiryDetails.customerInfo.name}",
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: 18.0),
                      ),
                    ),
                    Spacer(),
                    Flexible(
                      fit: FlexFit.tight,
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          DateFormat("dd MMM yy").format(
                              DateTime.parse(inquiryDetails.inquiryDate)),
                          style: TextStyle(
                              color: Colors.black.withOpacity(0.5),
                              fontWeight: FontWeight.w500,
                              fontSize: 12.0),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 5.0,
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        // "${inquiryDetails.customerInfo.address}  (${calculateDistance(inquiryDetails.customerInfo.lat, inquiryDetails.customerInfo.long, shop_lat.$, shop_long.$)})",
                        "${inquiryDetails.customerInfo.address}",
                        maxLines: 2,
                        style: TextStyle(
                          color: Colors.black.withOpacity(0.7),
                          fontWeight: FontWeight.normal,
                          fontSize: 14.0,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      // "${inquiryDetails.customerInfo.address}  (${calculateDistance(inquiryDetails.customerInfo.lat, inquiryDetails.customerInfo.long, shop_lat.$, shop_long.$)})",
                      "(${inquiryDetails.distance})",
                      // maxLines: 3,
                      style: TextStyle(
                        color: Colors.black.withOpacity(0.7),
                        fontWeight: FontWeight.normal,
                        fontSize: 14.0,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10.0,
                ),
                Row(
                  children: [
                    Text(
                      LangText(context).local!.inquiryFor,
                      maxLines: 1,
                      style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.normal,
                          decoration: TextDecoration.underline,
                          fontSize: 12.0),
                    ),
                    // Text(
                    //   inquiryDetails.productInfo.subCategory.isNotEmpty
                    //       ? ": ${inquiryDetails.productInfo.subCategory}"
                    //       : "",
                    //   maxLines: 1,
                    //   style: TextStyle(
                    //       color: Colors.black,
                    //       fontWeight: FontWeight.normal,
                    //       decoration: TextDecoration.underline,
                    //       fontSize: 12.0),
                    // ),
                  ],
                ),
                SizedBox(
                  height: 10.0,
                ),
                if (inquiryDetails.productInfo.productName.isNotEmpty) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RoundImage(
                        imageUrl: "${inquiryDetails.productInfo.productImage}",
                        height: 40.0,
                        width: 40.0,
                        fit: BoxFit.cover,
                        radius: 5.0,
                      ),
                      SizedBox(width: 8.0),
                      Flexible(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${inquiryDetails.productInfo.productName}",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                                fontSize: 14.0,
                              ),
                            ),
                            SizedBox(height: 5.0),
                            Text(
                              "Rs ${inquiryDetails.productInfo.productPrice}",
                              style: TextStyle(
                                color: Colors.black.withOpacity(0.8),
                                fontWeight: FontWeight.bold,
                                fontSize: 14.0,
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ] else ...[
                  // Show subcategory info if no product info
                  if (inquiryDetails
                      .subCategoryInfo.subCategoryName.isNotEmpty) ...[
                    Text(
                      "${inquiryDetails.subCategoryInfo.subCategoryName}",
                      style: TextStyle(
                        color: Colors.deepOrange,
                        fontWeight: FontWeight.bold,
                        fontSize: 14.0,
                      ),
                    ),
                  ] else ...[
                    Text(
                      inquiryDetails.shopInfo.shopName.isNotEmpty
                          ? inquiryDetails.shopInfo.shopName
                          : "General Inquiry",
                      style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                        fontSize: 14.0,
                      ),
                    ),
                  ],
                ],
                SizedBox(height: 10.0),
                GestureDetector(
                  onTap: () {
                    if (inquiryDetails.customerInfo.mobile.isNotEmpty) {
                      final isNoWith91 =
                          inquiryDetails.customerInfo.mobile.startsWith('91');
                      final isNoWithPlus91 =
                          inquiryDetails.customerInfo.mobile.startsWith('+91');
                      String number;
                      print(inquiryDetails.customerInfo.mobile);
                      if (isNoWith91) {
                        print("removing 91");
                        number = inquiryDetails.customerInfo.mobile
                            .replaceFirst('91', '');
                      } else if (isNoWithPlus91) {
                        print("removing +91");
                        number = inquiryDetails.customerInfo.mobile
                            .replaceFirst('+91', '');
                      } else {
                        print("only num");
                        number = inquiryDetails.customerInfo.mobile;
                      }
                      CommonUtils.openUrl('tel:+91$number');
                    }
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(
                        Icons.call,
                        color: MyTheme.accent_color,
                      ),
                      SizedBox(width: 5.0),
                      Text(
                        LangText(context).local!.call,
                        maxLines: 2,
                        style: TextStyle(
                            color: MyTheme.accent_color,
                            fontWeight: FontWeight.bold,
                            fontSize: 14.0),
                      ),
                      SizedBox(width: 10.0),
                      if (inquiryDetails.customerInfo.userId != "0" &&
                          inquiryDetails.customerInfo.userId.isNotEmpty)
                        InkWell(
                          onTap: () {
                            Navigator.push(context,
                                CupertinoPageRoute(builder: (context) {
                              return ChatView(
                                peerId: inquiryDetails.customerInfo.userId,
                                name: inquiryDetails.customerInfo.name,
                                productName: inquiryDetails
                                        .productInfo.productName.isNotEmpty
                                    ? inquiryDetails.productInfo.productName
                                    : inquiryDetails
                                        .subCategoryInfo.subCategoryName,
                                peerAvatar: inquiryDetails.customerInfo.image,
                              );
                            }));
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.chat,
                                color: MyTheme.accent_color,
                              ),
                              SizedBox(width: 5.0),
                              Text(
                                LangText(context).local!.chat,
                                maxLines: 1,
                                style: TextStyle(
                                  color: MyTheme.accent_color,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.0,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget getInquirySubCategoryItem({required InquiryDetails inquiryDetails}) {
    return Container(
      constraints: BoxConstraints(minHeight: 40.0),
      margin: EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
      padding: EdgeInsets.all(10.0),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5.0),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.grey,
                spreadRadius: 1.0,
                blurRadius: 1.0,
                offset: Offset.zero)
          ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${LangText(context).local!.inquiryFor} :",
                maxLines: 1,
                style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.normal,
                    decoration: TextDecoration.underline,
                    fontSize: 12.0),
              ),
              Text(
                DateFormat("dd MMM yy")
                    .format(DateTime.parse(inquiryDetails.inquiryDate)),
                maxLines: 1,
                style: TextStyle(
                    color: Colors.black.withOpacity(0.5),
                    fontWeight: FontWeight.w500,
                    fontSize: 12.0),
              ),
            ],
          ),
          SizedBox(
            height: 5,
          ),
          Text(
            inquiryDetails.subCategoryInfo.subCategoryName.isNotEmpty
                ? inquiryDetails.subCategoryInfo.subCategoryName
                : "--",
            maxLines: 2,
            style: TextStyle(
                color: Colors.deepOrange,
                fontWeight: FontWeight.bold,
                fontSize: 12.0),
          ),
          SizedBox(
            height: 10,
          ),
          GestureDetector(
            onTap: () {
              String number = "99888 22888";
              CommonUtils.openUrl('tel:+91$number');
            },
            child: Center(
              child: Text(
                "There is no any service provider in your location\nplease contact: 99888 22888",
                maxLines: 2,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Color(0xffCCCCCC),
                    fontWeight: FontWeight.w500,
                    fontSize: 12.0),
              ),
            ),
          ),

          // There is no any service provider in your location\nplease contact: 99888 22888
        ],
      ),
    );
  }

  String calculateDistance(lat1, lon1, lat2, lon2) {
    var p = 0.017453292519943295;
    var c = cos;
    var a = 0.5 -
        c((lat2 - lat1) * p) / 2 +
        c(lat1 * p) * c(lat2 * p) * (1 - c((lon2 - lon1) * p)) / 2;
    double distance = 12742 * asin(sqrt(a));
    if (distance < 1) {
      return "${(distance * 1000).toStringAsFixed(0)} m";
    } else {
      return "${(distance * 1000).toStringAsFixed(1)} Km";
    }
  }
}
