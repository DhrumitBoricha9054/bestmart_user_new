import 'package:active_ecommerce_flutter/custom/enum_classes.dart';
import 'package:active_ecommerce_flutter/custom/input_decorations.dart';
import 'package:active_ecommerce_flutter/custom/toast_component.dart';
import 'package:active_ecommerce_flutter/data_model/message_master.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/helpers/file_helper.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/repositories/file_repository.dart';
import 'package:active_ecommerce_flutter/repositories/offline_payment_repository.dart';
import 'package:active_ecommerce_flutter/repositories/offline_wallet_recharge_repository.dart';
import 'package:active_ecommerce_flutter/screens/affiliate_success_screen.dart';
import 'package:active_ecommerce_flutter/screens/order_details.dart';
import 'package:active_ecommerce_flutter/screens/wallet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';import 'package:flutter_html/flutter_html.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:toast/toast.dart';

import '../../repositories/payment_repository.dart';

class OfflineScreen extends StatefulWidget {
  int order_id;
  String? paymentInstruction;
  PaymentFor? offLinePaymentFor;
  int? offline_payment_id;
  final double? rechargeAmount;
  var packageId;
  final String? pinCode;

  OfflineScreen(
      {Key? key,
      required this.order_id,
      this.paymentInstruction,
      this.offLinePaymentFor,
      this.offline_payment_id,
      this.packageId = "0",
      this.pinCode,
      this.rechargeAmount})
      : super(key: key);

  @override
  _OfflineState createState() => _OfflineState();
}

class _OfflineState extends State<OfflineScreen> {
  ScrollController _mainScrollController = ScrollController();

  TextEditingController _amountController = TextEditingController();
  TextEditingController _nameController = TextEditingController();
  TextEditingController _trxIdController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  XFile? _image;

  XFile? _photo_file;
  String _photo_path = "";
  int _photo_upload_id = 0;
  BuildContext? loadingcontext;

  Future<void> _onPageRefresh() async {
    reset();
  }

  reset() {
    _amountController.clear();
    _nameController.clear();
    _trxIdController.clear();
    _photo_path = "";
    _photo_upload_id = 0;
    setState(() {});
  }

  onPressSubmit() async {
    // Validate inputs
    final amount = _amountController.text.trim();
    final name = _nameController.text.trim();
    final trx_id = _trxIdController.text.trim();

    if (amount.isEmpty || name.isEmpty || trx_id.isEmpty) {
      ToastComponent.showDialog(
        AppLocalizations.of(context)!.offline_screen_amount_name_trxid_warning,
        gravity: Toast.center,
        duration: Toast.lengthLong,
      );
      return;
    }

    if (_photo_path.isEmpty || _photo_upload_id == 0) {
      ToastComponent.showDialog(
        AppLocalizations.of(context)!.offline_screen_photo_warning,
        gravity: Toast.center,
        duration: Toast.lengthLong,
      );
      return;
    }

    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        loadingcontext = context;
        return AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(width: 15),
              Text("processing_text"),
            ],
          ),
        );
      },
    );

    try {
      if (widget.offLinePaymentFor == PaymentFor.WalletRecharge) {
        final submitResponse = await OfflineWalletRechargeRepository()
            .getOfflineWalletRechargeResponse(
          amount: amount,
          name: name,
          trx_id: trx_id,
          photo: _photo_upload_id,
        );

        Navigator.pop(loadingcontext!); // Close loading dialog

        if (submitResponse.result) {
          ToastComponent.showDialog(
            submitResponse.message ?? "processing_text",
            gravity: Toast.center,
            duration: Toast.lengthLong,
          );

          // Wait for toast to show before navigating
          await Future.delayed(Duration(seconds: 2));

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) => Wallet(from_recharge: true)),
          );
        } else {
          ToastComponent.showDialog(
            submitResponse.message ?? "recharge_failed",
            gravity: Toast.center,
            duration: Toast.lengthLong,
          );
        }
      } else if (widget.offLinePaymentFor == PaymentFor.ManualPayment) {
        final submitResponse =
            await OfflinePaymentRepository().getOfflinePaymentSubmitResponse(
          order_id: widget.order_id,
          amount: amount,
          name: name,
          trx_id: trx_id,
          photo: _photo_upload_id,
        );

        Navigator.pop(loadingcontext!); // Close loading dialog

        if (submitResponse.result) {
          ToastComponent.showDialog(
            submitResponse.message ?? "payment_success",
            gravity: Toast.center,
            duration: Toast.lengthLong,
          );

          await Future.delayed(Duration(seconds: 2));

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  OrderDetails(id: widget.order_id, go_back: false),
            ),
          );
        } else {
          ToastComponent.showDialog(
            submitResponse.message ?? "payment_failed",
            gravity: Toast.center,
            duration: Toast.lengthLong,
          );
        }
      } else if (widget.offLinePaymentFor == PaymentFor.PackagePay) {
        final submitResponse =
            await PaymentRepository().getOfflinePaymentResponse(
          amount: amount,
          name: name,
          trx_id: trx_id,
          photo: _photo_upload_id,
          paymentMethodName: "Bank Transfer",
          package_id: widget.packageId,
          pincode: widget.pinCode,
        );

        Navigator.pop(loadingcontext!); // Close loading dialog

        if (submitResponse.result!) {
          ToastComponent.showDialog(
            submitResponse.message ?? "package_payment_success",
            gravity: Toast.center,
            duration: Toast.lengthLong,
          );
          await createAffiliate();
        } else {
          ToastComponent.showDialog(
            submitResponse.message ?? "package_payment_failed",
            gravity: Toast.center,
            duration: Toast.lengthLong,
          );
          await createAffiliate();
        }
      }
    } catch (e) {
      Navigator.pop(loadingcontext!); // Close loading dialog on error
      ToastComponent.showDialog(
        "network_error",
        gravity: Toast.center,
        duration: Toast.lengthLong,
      );
      debugPrint("Error during submission: $e");
    }
  }

  Future<void> createAffiliate() async {
    MessageMaster? messageMaster = await PaymentRepository().createAffiliate(
        // Correct method name here
        userId: user_id.$.toString(),
        packageId: widget.packageId,
        pinCode: widget.pinCode ?? "",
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
            isOfflinePayment: true,
          );
        }), (route) => false);
      } else {
        showRedToast("failed to insert payment details", context);
      }
    } else {
      showRedToast("oops something went wrong", context);
    }
  }

  Future<void> _requestPermissions() async {
    var status = await Permission.photos.status;
    if (!status.isGranted) {
      await Permission.photos.request();
    }
  }

  onPickPhoto(context) async {
    // var status = await Permission.photos.request();
    //
    // if (status.isDenied) {
    //   // We didn't ask for permission yet.
    //   showDialog(
    //       context: context,
    //       builder: (BuildContext context) => CupertinoAlertDialog(
    //             title:
    //                 Text(AppLocalizations.of(context)!.common_photo_permission),
    //             content: Text(
    //                 AppLocalizations.of(context)!.common_app_needs_permission),
    //             actions: <Widget>[
    //               CupertinoDialogAction(
    //                 child: Text(AppLocalizations.of(context)!.common_deny),
    //                 onPressed: () => Navigator.of(context).pop(),
    //               ),
    //               CupertinoDialogAction(
    //                 child: Text(AppLocalizations.of(context)!.common_settings),
    //                 onPressed: () => openAppSettings(),
    //               ),
    //             ],
    //           ));
    // } else if (status.isRestricted) {
    //   ToastComponent.showDialog(
    //       AppLocalizations.of(context)!.common_give_photo_permission,
    //       gravity: Toast.center,
    //       duration: Toast.lengthLong);
    // } else if (status.isGranted) {
    //file = await ImagePicker.pickImage(source: ImageSource.camera);

    await _requestPermissions();

    _photo_file = await _picker.pickImage(source: ImageSource.gallery);

    if (_photo_file == null) {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.common_no_file_chosen,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    }

    //return;
    String base64Image =
        FileHelper.getBase64FormateFile(_photo_file?.path ?? '');
    String? fileName = _photo_file?.path.split("/").last;

    var imageUpdateResponse =
        await FileRepository().getSimpleImageUploadResponse(
      base64Image,
      fileName ?? '',
    );

    if (imageUpdateResponse.result == false) {
      print(imageUpdateResponse.message);
      ToastComponent.showDialog(imageUpdateResponse.message,
          gravity: Toast.center, duration: Toast.lengthLong);
      return;
    } else {
      ToastComponent.showDialog(imageUpdateResponse.message,
          gravity: Toast.center, duration: Toast.lengthLong);

      _photo_path = imageUpdateResponse.path;
      _photo_upload_id = imageUpdateResponse.upload_id;
      setState(() {});
    }
  }

  @override
  void initState() {
    _amountController.text = widget.rechargeAmount.toString();
    print("Data ---- ${widget.paymentInstruction}");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: buildAppBar(context),
        body: buildBody(context),
      ),
    );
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
        AppLocalizations.of(context)!.offline_screen_offline_payment,
        style: TextStyle(fontSize: 16, color: MyTheme.accent_color),
      ),
      elevation: 0.0,
      titleSpacing: 0,
    );
  }

  buildBody(context) {
    String htmlContent =
        widget.paymentInstruction?.replaceAll('<br>', '') ?? '';

    if (is_logged_in == false) {
      return Container(
        height: 100,
        child: Center(
          child: Text(
            AppLocalizations.of(context)!.common_login_warning,
            style: TextStyle(color: MyTheme.font_grey),
          ),
        ),
      );
    } else {
      return RefreshIndicator(
        color: MyTheme.accent_color,
        backgroundColor: Colors.white,
        onRefresh: _onPageRefresh,
        displacement: 10,
        child: CustomScrollView(
          controller: _mainScrollController,
          physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics()),
          slivers: [
            SliverList(
              delegate: SliverChildListDelegate([
                // Padding(
                //   padding: const EdgeInsets.all(16.0),
                //   child: Html(data: widget.paymentInstruction),
                // ),

                SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Html(
                      data: htmlContent,
                      style: {
                        // "p": Style(
                        //   textAlign: TextAlign.center,
                        // ),
                        "img": Style(
                          width: Width(250, Unit.percent), // Set image width
                          display: Display.block, // Display as block element
                          margin: Margins.all(0), // Remove margins
                          padding: HtmlPaddings.all(0), // Remove padding
                        ),
                        // "ul": Style(
                        //   listStyleType: ListStyleType.disc,
                        //   padding: HtmlPaddings.only(left: 20),
                        // ),
                        // "li": Style(
                        //   margin: Margins.symmetric(
                        //       vertical: 5), // Adding some vertical margin for list items
                        // ),
                      },
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Divider(
                    height: 24,
                  ),
                ),
                buildProfileForm(context)
              ]),
            )
          ],
        ),
      );
    }
  }

  buildProfileForm(context) {
    return Padding(
      padding:
          const EdgeInsets.only(top: 8.0, bottom: 8.0, left: 16.0, right: 16.0),
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                AppLocalizations.of(context)!.offline_screen_fields_mandatory,
                style: TextStyle(
                    color: MyTheme.grey_153,
                    fontWeight: FontWeight.w600,
                    fontSize: 14.0),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                AppLocalizations.of(context)!
                    .offline_screen_fill_up_necessary_info,
                style: TextStyle(color: MyTheme.grey_153, fontSize: 14.0),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 4.0),
              child: Text(
                "${AppLocalizations.of(context)!.offline_screen_amount}*",
                style: TextStyle(
                    color: MyTheme.accent_color, fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Container(
                height: 36,
                child: TextField(
                  controller: _amountController,
                  autofocus: false,
                  decoration: InputDecorations.buildInputDecoration_1(
                      hintText: "12,000 or Tweleve Thousand Only"),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 4.0),
              child: Text(
                "${AppLocalizations.of(context)!.offline_screen_name}*",
                style: TextStyle(
                    color: MyTheme.accent_color, fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Container(
                height: 36,
                child: TextField(
                  controller: _nameController,
                  autofocus: false,
                  decoration: InputDecorations.buildInputDecoration_1(
                      hintText: "Enter Your Name"),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 4.0),
              child: Text(
                "${AppLocalizations.of(context)!.offline_screen_transaction_id}*",
                style: TextStyle(
                    color: MyTheme.accent_color, fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Container(
                height: 36,
                child: TextField(
                  controller: _trxIdController,
                  autofocus: false,
                  decoration: InputDecorations.buildInputDecoration_1(
                      hintText: "BNI-4654321354"),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 4.0),
              child: Text(
                "${AppLocalizations.of(context)!.offline_screen_photo_proof}* (${AppLocalizations.of(context)!.offline_screen_only_image_file_allowed})",
                style: TextStyle(
                    color: MyTheme.accent_color, fontWeight: FontWeight.w600),
              ),
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Container(
                    width: 180,
                    height: 36,
                    decoration: BoxDecoration(
                        border:
                            Border.all(color: MyTheme.textfield_grey, width: 1),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(8.0))),
                    child: TextButton(
                      style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          backgroundColor: MyTheme.medium_grey,
                          minimumSize:
                              Size(MediaQuery.of(context).size.width, 50.0),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              side:
                                  BorderSide(color: Colors.black, width: 1.0))),
                      child: Text(
                        AppLocalizations.of(context)!
                            .offline_screen_photo_proof,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                      onPressed: () async {
                        onPickPhoto(context);
                      },
                    ),
                  ),
                ),
                _photo_path != ""
                    ? Padding(
                        padding: const EdgeInsets.all(8.0),
                        child:
                            Text(AppLocalizations.of(context)!.common_selected),
                      )
                    : Container()
              ],
            ),
            Row(
              children: [
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(top: 16.0),
                  child: Container(
                    width: 120,
                    height: 36,
                    decoration: BoxDecoration(
                        border:
                            Border.all(color: MyTheme.textfield_grey, width: 1),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(8.0))),
                    child: TextButton(
                      style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          backgroundColor: MyTheme.accent_color,
                          minimumSize:
                              Size(MediaQuery.of(context).size.width, 50.0),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              side:
                                  BorderSide(color: Colors.black, width: 1.0))),
                      child: Text(
                        AppLocalizations.of(context)!.common_submit,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                      onPressed: () {
                        onPressSubmit();
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  loading() {
    showDialog(
        context: context,
        builder: (context) {
          loadingcontext = context;
          return AlertDialog(
              content: Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(
                width: 10,
              ),
              Text("${AppLocalizations.of(context)!.loading_text}"),
            ],
          ));
        });
  }
}
