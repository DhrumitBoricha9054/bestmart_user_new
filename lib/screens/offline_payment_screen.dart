import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';import 'package:flutter_html/flutter_html.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:toast/toast.dart';
import '../custom/input_decorations.dart';
import '../custom/toast_component.dart';
import '../data_model/message_master.dart';
import '../helpers/common_utils.dart';
import '../helpers/file_helper.dart';
import '../helpers/shared_value_helper.dart';
import '../my_appbar.dart';
import '../my_theme.dart';
import '../repositories/file_repository.dart';
import '../repositories/payment_repository.dart';
import 'affiliate_success_screen.dart';

class OfflineScreen extends StatefulWidget {
  final String details;
  final String package_id;
  final double rechargeAmount;
  final String paymentMethodName;

  OfflineScreen(
      {Key? key,
        required this.details,
        required this.rechargeAmount,
        required this.package_id,
        required this.paymentMethodName})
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
  XFile? _photoFile;
  String _photoPath = "";
  int _photoUploadId = 0;
  late BuildContext loadingContext;

  Future<void> _onPageRefresh() async {
    reset();
  }

  void reset() {
    _amountController.clear();
    _nameController.clear();
    _trxIdController.clear();
    _photoPath = "";
    _photoUploadId = 0;
    setState(() {});
  }

  void onPressSubmit() async {
    var amount = _amountController.text.toString();
    var name = _nameController.text.toString();
    var trx_id = _trxIdController.text.toString();

    if (amount.isEmpty || name.isEmpty || trx_id.isEmpty) {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.offline_screen_amount_name_trxid_warning,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    }

    if (_photoPath.isEmpty || _photoUploadId == 0) {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.offline_screen_photo_warning,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    }

    loading();
    var submitResponse = await PaymentRepository().getOfflinePaymentResponse(
        amount: amount,
        name: name,
        trx_id: trx_id,
        photo: _photoUploadId,
        paymentMethodName: widget.paymentMethodName,
        package_id: widget.package_id);

    Navigator.pop(loadingContext);

    if (submitResponse.result == false) {
      ToastComponent.showDialog(submitResponse.message ?? '',
          gravity: Toast.center, duration: Toast.lengthLong);
    } else {
      ToastComponent.showDialog(submitResponse.message ?? '',
          gravity: Toast.center, duration: Toast.lengthLong);
      createAffiliate();
    }
  }
  Future<void> _requestPermissions() async {
    var status = await Permission.photos.status;
    if (!status.isGranted) {
      await Permission.photos.request();
    }
  }
  onPickPhoto(context) async {
    await _requestPermissions();
    _photoFile = await _picker.pickImage(source: ImageSource.gallery);

    if (_photoFile == null) {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.common_no_file_chosen,
          gravity: Toast.center,
          duration: Toast.lengthLong);
      return;
    }

    //return;
    String base64Image =
    FileHelper.getBase64FormateFile(_photoFile?.path ?? '');
    String? fileName = _photoFile?.path.split("/").last;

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

      _photoPath = imageUpdateResponse.path;
      _photoUploadId = imageUpdateResponse.upload_id;
      setState(() {});
    }

  }

  // void onPickPhoto(BuildContext context) async {
  //   try {
  //     final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
  //
  //     if (photo == null) {
  //       ToastComponent.showDialog(
  //           AppLocalizations.of(context)!.common_no_file_chosen,
  //           gravity: Toast.center,
  //           duration: Toast.lengthLong);
  //       return;
  //     }
  //
  //     String base64Image = FileHelper.getBase64FormateFile(photo.path);
  //     String fileName = photo.path.split("/").last;
  //
  //     var imageUpdateResponse =
  //     await FileRepository().getSimpleImageUploadResponse(
  //       base64Image,
  //       fileName,
  //     );
  //
  //     if (imageUpdateResponse.result == false) {
  //       ToastComponent.showDialog(imageUpdateResponse.message,
  //           gravity: Toast.center, duration: Toast.lengthLong);
  //       return;
  //     } else {
  //       ToastComponent.showDialog(imageUpdateResponse.message,
  //           gravity: Toast.center, duration: Toast.lengthLong);
  //       _photoPath = imageUpdateResponse.path;
  //       _photoUploadId = imageUpdateResponse.upload_id;
  //       setState(() {});
  //     }
  //   } on Exception catch (e) {
  //     print("...................................${e.toString()}");
  //   }
  // }

  @override
  void initState() {
    _amountController.text = widget.rechargeAmount.toString();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: MyAppBar(
          context: context,
          // title: AppLocalizations.of(context)!.offline_screen_offline_payment,
          title: "Offline",
        ).show(),
        body: buildBody(context),
      ),
    );
  }

  Widget buildBody(BuildContext context) {
    print("details :---- ${widget.details}");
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
              //   child: Html(data: widget.details),
              // ),

              SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Html(
                    data: widget.details,
                    style: {
                      // "p": Style(
                      //   textAlign: TextAlign.center,
                      // ),
                      "img": Style(
                        width: Width(250, Unit.percent),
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

  Widget buildProfileForm(BuildContext context) {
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
                AppLocalizations.of(context)!
                    .offline_screen_fields_mandatory,
                style: TextStyle(
                    color: MyTheme.grey_153,
                    fontWeight: FontWeight.w600,
                    fontSize: 14.0),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Text(
                AppLocalizations.of(context)!
                    .offline_screen_fill_up_necessary_info,
                style: TextStyle(color: MyTheme.grey_153, fontSize: 14.0),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Text(
                "${AppLocalizations.of(context)!.offline_screen_amount}*",
                style: TextStyle(
                    color: MyTheme.accent_color, fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Container(
                height: 36,
                child: TextField(
                  controller: _amountController,
                  autofocus: false,
                  decoration: InputDecorations.buildInputDecoration_1(
                      hintText: "12,000 or Twelve Thousand Only"),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Text(
                "${AppLocalizations.of(context)!.offline_screen_name}*",
                style: TextStyle(
                    color: MyTheme.accent_color, fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Container(
                height: 36,
                child: TextField(
                  controller: _nameController,
                  autofocus: false,
                  decoration: InputDecorations.buildInputDecoration_1(
                      hintText: "Enter name"),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Text(
                "${AppLocalizations.of(context)!.offline_screen_transaction_id}*",
                style: TextStyle(
                    color: MyTheme.accent_color, fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Container(
                height: 36,
                child: TextField(
                  controller: _trxIdController,
                  autofocus: false,
                  decoration: InputDecorations.buildInputDecoration_1(
                      hintText: "Ex. BNI-4654321354"),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: Text(
                "${AppLocalizations.of(context)!.offline_screen_photo_proof}* (${AppLocalizations.of(context)!.offline_screen_only_image_file_allowed})",
                style: TextStyle(
                    color: MyTheme.accent_color, fontWeight: FontWeight.w600),
              ),
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 0.0),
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
                        backgroundColor: MyTheme.accent_color,
                        shape: RoundedRectangleBorder(
                          borderRadius: const BorderRadius.all(
                            Radius.circular(8.0),
                          ),
                        ),
                      ),
                      child: Text(
                        AppLocalizations.of(context)!.offline_screen_photo_proof,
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
                _photoPath.isNotEmpty
                    ? Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(AppLocalizations.of(context)!.common_selected),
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
                        backgroundColor: MyTheme.accent_color,
                        shape: RoundedRectangleBorder(
                            borderRadius:
                            const BorderRadius.all(Radius.circular(8.0))),
                      ),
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

  void loading() {
    showDialog(
        context: context,
        builder: (context) {
          loadingContext = context;
          return AlertDialog(
              content: Row(
                children: [
                  CircularProgressIndicator(),
                  SizedBox(
                    width: 10,
                  ),
                  Text("Loading......"),
                ],
              ));
        });
  }

  void createAffiliate() async {
    MessageMaster? messageMaster = await PaymentRepository().createAffiliate(
      // Correct method name here
        userId: user_id.$.toString(),
        packageId: widget.package_id,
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
}



// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import '../../l10n/app_localizations.dart';// import 'package:flutter_html/flutter_html.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:toast/toast.dart';
// import '../custom/input_decorations.dart';
// import '../custom/toast_component.dart';
// import '../data_model/message_master.dart';
// import '../helpers/common_utils.dart';
// import '../helpers/file_helper.dart';
// import '../helpers/shared_value_helper.dart';
// import '../my_appbar.dart';
// import '../my_theme.dart';
// import '../repositories/file_repository.dart';
// import '../repositories/payment_repository.dart';
// import 'affiliate_success_screen.dart';
//
// class OfflineScreen extends StatefulWidget {
//   String details;
//   final String package_id;
//   final double rechargeAmount;
//   final String paymentMethodName;
//
//   OfflineScreen(
//       {Key? key,
//       required this.details,
//       required this.rechargeAmount,
//       required this.package_id,
//       required this.paymentMethodName})
//       : super(key: key);
//
//   @override
//   _OfflineState createState() => _OfflineState();
// }
//
// class _OfflineState extends State<OfflineScreen> {
//   ScrollController _mainScrollController = ScrollController();
//
//   TextEditingController _amountController = TextEditingController();
//   TextEditingController _nameController = TextEditingController();
//   TextEditingController _trxIdController = TextEditingController();
//
//   final ImagePicker _picker = ImagePicker();
//   late XFile _photo_file;
//   String _photo_path = "";
//   int _photo_upload_id = 0;
//   late BuildContext loadingcontext;
//
//   Future<void> _onPageRefresh() async {
//     reset();
//   }
//
//   reset() {
//     _amountController.clear();
//     _nameController.clear();
//     _trxIdController.clear();
//     _photo_path = "";
//     _photo_upload_id = 0;
//     setState(() {});
//   }
//
//   onPressSubmit() async {
//     var amount = _amountController.text.toString();
//     var name = _nameController.text.toString();
//     var trx_id = _trxIdController.text.toString();
//
//     if (amount == "" || name == "" || trx_id == "") {
//       ToastComponent.showDialog(
//           AppLocalizations.of(context)!
//               .offline_screen_amount_name_trxid_warning,
//           gravity: Toast.center,
//           duration: Toast.lengthLong);
//       return;
//     }
//
//     if (_photo_path == "" || _photo_upload_id == 0) {
//       ToastComponent.showDialog(
//           AppLocalizations.of(context)!.offline_screen_photo_warning,
//           gravity: Toast.center,
//           duration: Toast.lengthLong);
//       return;
//     }
//     loading();
//     var submitResponse = await PaymentRepository().getOfflinePaymentResponse(
//         amount: amount,
//         name: name,
//         trx_id: trx_id,
//         photo: _photo_upload_id,
//         paymentMethodName: widget.paymentMethodName,
//         package_id: widget.package_id);
//     Navigator.pop(loadingcontext);
//     if (submitResponse.result == false) {
//       ToastComponent.showDialog(submitResponse.message ?? '',
//           gravity: Toast.center, duration: Toast.lengthLong);
//     } else {
//       ToastComponent.showDialog(submitResponse.message ?? '',
//           gravity: Toast.center, duration: Toast.lengthLong);
//       createAffialite();
//     }
//   }
//
//   onPickPhoto(context) async {
//     try {
//       _photo_file = (await _picker.pickImage(source: ImageSource.gallery))!;
//
//       if (_photo_file == null) {
//         ToastComponent.showDialog(
//             AppLocalizations.of(context)!.common_no_file_chosen,
//             gravity: Toast.center,
//             duration: Toast.lengthLong);
//         return;
//       }
//
//       String base64Image = FileHelper.getBase64FormateFile(_photo_file.path);
//       String fileName = _photo_file.path.split("/").last;
//
//       var imageUpdateResponse =
//           await FileRepository().getSimpleImageUploadResponse(
//         base64Image,
//         fileName,
//       );
//       if (imageUpdateResponse.result == false) {
//         print(imageUpdateResponse.message);
//         ToastComponent.showDialog(imageUpdateResponse.message,
//             gravity: Toast.center, duration: Toast.lengthLong);
//         return;
//       } else {
//         ToastComponent.showDialog(imageUpdateResponse.message,
//             gravity: Toast.center, duration: Toast.lengthLong);
//         _photo_path = imageUpdateResponse.path;
//         _photo_upload_id = imageUpdateResponse.upload_id;
//         setState(() {});
//       }
//     } on Exception catch (e) {
//       // TODO
//       print(e.toString());
//     }
//   }
//
//   @override
//   void initState() {
//     _amountController.text = widget.rechargeAmount.toString();
//     // TODO: implement initState
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: MyAppBar(
//           context: context,
//           title: AppLocalizations.of(context)!.offline_screen_offline_payment,
//         ).show(),
//         body: buildBody(context),
//       ),
//     );
//   }
//
//   buildBody(context) {
//     print("details :- ${widget.details}");
//     return RefreshIndicator(
//       color: MyTheme.accent_color,
//       backgroundColor: Colors.white,
//       onRefresh: _onPageRefresh,
//       displacement: 10,
//       child: CustomScrollView(
//         controller: _mainScrollController,
//         physics: const BouncingScrollPhysics(
//             parent: AlwaysScrollableScrollPhysics()),
//         slivers: [
//           SliverList(
//             delegate: SliverChildListDelegate([
//               Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Html(data: widget.details),
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                 child: Divider(
//                   height: 24,
//                 ),
//               ),
//               buildProfileForm(context)
//             ]),
//           )
//         ],
//       ),
//     );
//   }
//
//   buildProfileForm(context) {
//     return Padding(
//       padding:
//           const EdgeInsets.only(top: 8.0, bottom: 8.0, left: 16.0, right: 16.0),
//       child: Container(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//               padding: const EdgeInsets.only(bottom: 8.0),
//               child: Text(
//                 AppLocalizations.of(context)!.offline_screen_fields_mandatory,
//                 style: TextStyle(
//                     color: MyTheme.grey_153,
//                     fontWeight: FontWeight.w600,
//                     fontSize: 14.0),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(bottom: 15.0),
//               child: Text(
//                 AppLocalizations.of(context)!
//                     .offline_screen_fill_up_necessary_info,
//                 style: TextStyle(color: MyTheme.grey_153, fontSize: 14.0),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(bottom: 15.0),
//               child: Text(
//                 "${AppLocalizations.of(context)!.offline_screen_amount}*",
//                 style: TextStyle(
//                     color: MyTheme.accent_color, fontWeight: FontWeight.w600),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(bottom: 15.0),
//               child: Container(
//                 height: 36,
//                 child: TextField(
//                   controller: _amountController,
//                   autofocus: false,
//                   decoration: InputDecorations.buildInputDecoration_1(
//                       hintText: "12,000 or Tweleve Thousand Only"),
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(bottom: 15.0),
//               child: Text(
//                 "${AppLocalizations.of(context)!.offline_screen_name}*",
//                 style: TextStyle(
//                     color: MyTheme.accent_color, fontWeight: FontWeight.w600),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(bottom: 15.0),
//               child: Container(
//                 height: 36,
//                 child: TextField(
//                   controller: _nameController,
//                   autofocus: false,
//                   decoration: InputDecorations.buildInputDecoration_1(
//                       hintText: "Enter name"),
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(bottom: 15.0),
//               child: Text(
//                 "${AppLocalizations.of(context)!.offline_screen_transaction_id}*",
//                 style: TextStyle(
//                     color: MyTheme.accent_color, fontWeight: FontWeight.w600),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(bottom: 15.0),
//               child: Container(
//                 height: 36,
//                 child: TextField(
//                   controller: _trxIdController,
//                   autofocus: false,
//                   decoration: InputDecorations.buildInputDecoration_1(
//                       hintText: "Ex. BNI-4654321354"),
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.only(bottom: 15.0),
//               child: Text(
//                 "${AppLocalizations.of(context)!.offline_screen_photo_proof}* (${AppLocalizations.of(context)!.offline_screen_only_image_file_allowed})",
//                 style: TextStyle(
//                     color: MyTheme.accent_color, fontWeight: FontWeight.w600),
//               ),
//             ),
//             Row(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.only(top: 0.0),
//                   child: Container(
//                     width: 180,
//                     height: 36,
//                     decoration: BoxDecoration(
//                         border:
//                             Border.all(color: MyTheme.textfield_grey, width: 1),
//                         borderRadius:
//                             const BorderRadius.all(Radius.circular(8.0))),
//                     child: TextButton(
//                       // minWidth: MediaQuery.of(context).size.width,
//                       //height: 50,
//                       style: TextButton.styleFrom(
//                         backgroundColor: MyTheme.accent_color,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: const BorderRadius.all(
//                             Radius.circular(8.0),
//                           ),
//                         ),
//                       ),
//                       child: Text(
//                         AppLocalizations.of(context)!
//                             .offline_screen_photo_proof,
//                         style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600),
//                       ),
//                       onPressed: () {
//                         onPickPhoto(context);
//                       },
//                     ),
//                   ),
//                 ),
//                 _photo_path != ""
//                     ? Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child:
//                             Text(AppLocalizations.of(context)!.common_selected),
//                       )
//                     : Container()
//               ],
//             ),
//             Row(
//               children: [
//                 Spacer(),
//                 Padding(
//                   padding: const EdgeInsets.only(top: 16.0),
//                   child: Container(
//                     width: 120,
//                     height: 36,
//                     decoration: BoxDecoration(
//                         border:
//                             Border.all(color: MyTheme.textfield_grey, width: 1),
//                         borderRadius:
//                             const BorderRadius.all(Radius.circular(8.0))),
//                     child: TextButton(
//                       // minWidth: MediaQuery.of(context).size.width,
//                       //height: 50,
//                       style: TextButton.styleFrom(
//                         backgroundColor: MyTheme.accent_color,
//                         shape: RoundedRectangleBorder(
//                             borderRadius:
//                                 const BorderRadius.all(Radius.circular(8.0))),
//                       ),
//                       child: Text(
//                         AppLocalizations.of(context)!.common_submit,
//                         style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600),
//                       ),
//                       onPressed: () {
//                         onPressSubmit();
//                       },
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   loading() {
//     showDialog(
//         context: context,
//         builder: (context) {
//           loadingcontext = context;
//           return AlertDialog(
//               content: Row(
//             children: [
//               CircularProgressIndicator(),
//               SizedBox(
//                 width: 10,
//               ),
//               Text("Loading......"),
//             ],
//           ));
//         });
//   }
//
//   void createAffialite() async {
//     MessageMaster? messageMaster = await PaymentRepository().createAffiliate(
//         // Correct method name here
//         userId: user_id.$.toString(),
//         packageId: widget.package_id,
//         pinCode: sendApiPincode,
//         sharing: packagesharing,
//         onFailed: () {
//           showRedToast("oops something went wrong", context);
//         });
//
//     if (messageMaster != null) {
//       if (messageMaster.success) {
//         Navigator.pushAndRemoveUntil(context,
//             CupertinoPageRoute(builder: (context) {
//           return AffiliateSuccessScreen(
//             isFromSeller: false,
//             isOfflinePayment: true,
//           );
//         }), (route) => false);
//       } else {
//         showRedToast("failed to insert payment details", context);
//       }
//     } else {
//       showRedToast("oops something went wrong", context);
//     }
//   }
//
// }
