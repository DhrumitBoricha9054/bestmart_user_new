import 'dart:convert';
import 'package:active_ecommerce_flutter/custom/box_decorations.dart';
import 'package:active_ecommerce_flutter/custom/device_info.dart';
import 'package:active_ecommerce_flutter/custom/enum_classes.dart';
import 'package:active_ecommerce_flutter/custom/lang_text.dart';
import 'package:active_ecommerce_flutter/custom/style.dart';
import 'package:active_ecommerce_flutter/custom/useful_elements.dart';
import 'package:active_ecommerce_flutter/data_model/customer_package_response.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/helpers/shimmer_helper.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/repositories/customer_package_repository.dart';
import 'package:active_ecommerce_flutter/screens/become_affiliate_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../data_model/message_master.dart';
import '../../data_model/payment_details_request.dart';

class UpdatePackage extends StatefulWidget {
  final String? pincode;
  const UpdatePackage({Key? key, this.pincode}) : super(key: key);

  @override
  State<UpdatePackage> createState() => _UpdatePackageState();
}

class _UpdatePackageState extends State<UpdatePackage> {
  List<Package> _packages = [];
  bool _isFetchAllData = false;
  int subscribedPackageIndex = -1;
  PaymentDetailsRequest paymentDetailsRequest = new PaymentDetailsRequest();

  Future<bool> getPackageList() async {
    var response = await CustomerPackageRepository()
        .getList(pincode: widget.pincode ?? '');
    _packages.addAll(response.data);
    _packages.forEach((element) {
      if (element.id.toString() == userPackageId.$.toString()) {
        subscribedPackageIndex = _packages.indexOf(element);
        print("subscribedPackageIndex $subscribedPackageIndex");
      }
    });
    setState(() {});
    return true;
  }

  Future<bool> sendFreePackageReq(id) async {
    // var response = await ShopRepository().purchaseFreePackageRequest(id);
    // ToastComponent.showDialog(response.message,
    //     gravity: Toast.center, duration: Toast.lengthLong);
    // setState(() {});
    return true;
  }

  Future<bool> fetchData() async {
    await getPackageList();
    _isFetchAllData = true;
    setState(() {});
    return true;
  }

  clearData() {
    _isFetchAllData = false;
    _packages = [];
    setState(() {});
  }

  Future<bool> resetData() {
    clearData();
    return fetchData();
  }

  Future<void> refresh() async {
    await resetData();
    return Future.delayed(const Duration(seconds: 0));
  }

  Future<void> checkofflineApproval(
      {required String packageId,
      required String price,
      required String sharing}) async {
    try {
      Map<String, dynamic> mapParams = Map();
      mapParams['package_id'] = packageId;
      mapParams['user_id'] = user_id.$;
      MessageMaster response = await CustomerPackageRepository()
          .checkOfflineApproval(jsonEncode(mapParams));
      if (response.success != null && response.success) {
        if (double.parse(price.toString()) <= 0) {
          sendFreePackageReq(packageId);
          return;
        } else {
          paymentDetailsRequest.packageId = packageId.toString();
          paymentDetailsRequest.userId = user_id.$.toString();
          packagesharing = sharing;
          Navigator.push(context, CupertinoPageRoute(builder: (context) {
            return BecomeAffialiteView(
              title: "Purchase Package",
              rechargeAmount: price.toString(),
              paymentDetailsRequest: paymentDetailsRequest,
              packageId: packageId,
              paymentFor: PaymentFor.PackagePay,
              pinCode: widget.pincode ?? '',
            );
          }));
        }
      } else {
        CommonUtils.showRedToast(response.message, context);
      }
    } on Exception catch (e) {
      print(e.toString());
    }
    setState(() {});
    return;
  }

  @override
  void initState() {
    fetchData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        elevation: 0,
        backgroundColor: MyTheme.white,
        title: Text(
          LangText(context).local!.package_screen_title,
          style: MyStyle.appBarStyle,
        ),
        //leadingWidth: 20,
        leading: UsefulElements.backButton(context),
      ),
      body: RefreshIndicator(
        onRefresh: refresh,
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: buildList(),
          ),
        ),
      ),
    );
  }

  Widget buildList() {
    return _isFetchAllData
        ? ListView.separated(
            padding: EdgeInsets.only(top: 10),
            separatorBuilder: (context, index) {
              return SizedBox(
                height: 10,
              );
            },
            itemCount: _packages.length,
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return index < subscribedPackageIndex
                  ? Container(
                      foregroundDecoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(10.0)),
                      child: packageItem(
                        index,
                        context,
                        _packages[index].logo ?? '',
                        _packages[index].name ?? '',
                        _packages[index].amount ?? '',
                        _packages[index].productUploadLimit.toString(),
                        _packages[index].price,
                        _packages[index].id,
                        _packages[index].timeLimit ?? '',
                        _packages[index].sharing ?? '',
                        _packages[index].description ?? '',
                      ),
                    )
                  : (index == subscribedPackageIndex &&
                          index != _packages.length - 1)
                      ? Container(
                          foregroundDecoration: BoxDecoration(
                              color: Colors.grey.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(10.0)),
                          child: packageItem(
                            index,
                            context,
                            _packages[index].logo ?? '',
                            _packages[index].name ?? '',
                            _packages[index].amount ?? '',
                            _packages[index].productUploadLimit.toString(),
                            _packages[index].price,
                            _packages[index].id,
                            _packages[index].timeLimit ?? '',
                            _packages[index].sharing ?? '',
                            _packages[index].description ?? '',
                          ),
                        )
                      : packageItem(
                          index,
                          context,
                          _packages[index].logo ?? '',
                          _packages[index].name ?? '',
                          _packages[index].amount ?? '',
                          _packages[index].productUploadLimit.toString(),
                          _packages[index].price,
                          _packages[index].id,
                          _packages[index].timeLimit ?? '',
                          _packages[index].sharing ?? '',
                          _packages[index].description ?? '',
                        );
            })
        : loadingShimmer();
  }

  Widget loadingShimmer() {
    return ShimmerHelper().buildListShimmer(item_count: 10, item_height: 170.0);
  }

  Widget packageItem(
    int index,
    BuildContext context,
    String url,
    String packageName,
    String packagePrice,
    String packageProduct,
    price,
    package_id,
    String packageLimit,
    String sharing,
    String description,
  ) {
    print(url);
    return Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecorations.buildBoxDecoration_1(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UsefulElements.roundImageWithPlaceholder(
                width: 100.0,
                height: 100.0,
                url: url,
                backgroundColor: MyTheme.noColor),
            Padding(
              padding: const EdgeInsets.only(top: 4.0),
              child: Text(
                packageName,
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Container(
                width: DeviceInfo(context).width! / 2,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      description,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          height: 2,
                          fontSize: 12,
                          fontWeight: FontWeight.normal),
                    ),
                  ],
                ),
              ),
            ),
            // Padding(
            //   padding: const EdgeInsets.only(top: 8.0),
            //   child: Container(
            //     width: DeviceInfo(context).width! / 2,
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.center,
            //       children: [
            //         // Icon(
            //         //   Icons.check_circle,
            //         //   color: MyTheme.accent_color,
            //         //   size: 11,
            //         // ),
            //         Text(
            //           packageLimit,
            //           style: TextStyle(
            //               fontSize: 12, fontWeight: FontWeight.normal),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
            // SizedBox(height: 6),
            // Padding(
            //   padding: const EdgeInsets.only(top: 4.0),
            //   child: Text(
            //     "${sharing}% ${LangText(context).local?.sharing} ",
            //     style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900),
            //   ),
            // ),
            Padding(
              padding: const EdgeInsets.only(top: 8.0, bottom: 10),
              child: Container(
                width: DeviceInfo(context).width! / 2,
                decoration: BoxDecoration(
                    color: MyTheme.accent_color,
                    borderRadius: BorderRadius.circular(6)),
                padding: EdgeInsets.symmetric(vertical: 10),
                child: InkWell(
                    onTap: () {
                      if (index < subscribedPackageIndex) {
                        return;
                      }
                      checkofflineApproval(
                          packageId: _packages[index].id.toString(),
                          price: _packages[index].price ?? '',
                          sharing: sharing);
                    },
                    radius: 3.0,
                    child: Text(
                      packagePrice,
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: MyTheme.white),
                      textAlign: TextAlign.center,
                    )),
              ),
            ),
            if (index == subscribedPackageIndex)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      color: Colors.green,
                      size: 20.0,
                    ),
                    SizedBox(
                      width: 10.0,
                    ),
                    Text(
                      "Subscribed",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                          fontSize: 16.0),
                    )
                  ],
                ),
              ),
            // Padding(
            //   padding: const EdgeInsets.only(top: 8.0),
            //   child: Container(
            //     width: DeviceInfo(context).width! / 2,
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.center,
            //       children: [
            //         // Icon(
            //         //   Icons.check_circle,
            //         //   color: MyTheme.accent_color,
            //         //   size: 11,
            //         // ),
            //         Text(
            //           packageLimit,
            //           style: TextStyle(
            //               fontSize: 12, fontWeight: FontWeight.normal),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
          ],
        ));
  }
}
