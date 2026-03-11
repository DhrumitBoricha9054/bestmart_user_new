import 'package:active_ecommerce_flutter/custom/enum_classes.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/screens/checkout.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../custom/input_decorations.dart';
import '../custom/lang_text.dart';
import '../custom/style.dart';
import '../custom/submitButton.dart';
import '../custom/useful_elements.dart';
import '../data_model/message_master.dart';
import '../data_model/payment_details_request.dart';
import '../data_model/payment_type.dart';
import '../data_model/payment_type_response.dart';
import '../repositories/payment_repository.dart';
import 'offline_payment_screen.dart';

class BecomeAffialiteView extends StatefulWidget {
  String title, rechargeAmount, packageId, pinCode;
  PaymentFor paymentFor;
  PaymentDetailsRequest paymentDetailsRequest;

  BecomeAffialiteView(
      {Key? key,
      required String this.title,
      required this.rechargeAmount,
      required this.paymentFor,
      required this.packageId,required this.pinCode,
      required this.paymentDetailsRequest})
      : super(key: key);

  @override
  State<BecomeAffialiteView> createState() => _BecomeAffialiteViewState();
}

class _BecomeAffialiteViewState extends State<BecomeAffialiteView> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController gstController = TextEditingController();
  TextEditingController companyController = TextEditingController();

  bool isAddGst = false;
  List<PaymentTypeResponse> _onlinePaymentList = [];
  List<PaymentTypeResponse> _offlinePaymentList = [];
  PaymentTypeResponse? _selectedOnlinePaymentTypeValue;
  PaymentTypeResponse? _selectedOfflinePaymentTypeValue;
  final List<PaymentType> _paymentOptions = PaymentOption.getList();
  PaymentType? _selectedPaymentOption;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      emailController.text = user_email.$;
      nameController.text = user_name.$;
      phoneController.text = user_phone.$;
      _selectedPaymentOption = _paymentOptions.first;
      getOfflinePaymentList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: buildBottomAppBar(),
      appBar: AppBar(
        titleSpacing: 0,
        elevation: 0,
        backgroundColor: MyTheme.white,
        title: Text(
          "Enter Affiliate Details",
          style: MyStyle.appBarStyle,
        ),
        //leadingWidth: 20,
        leading: UsefulElements.backButton(context),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            SizedBox(
              height: 20.0,
            ),
            getTextField(
                hint: LangText(context).local!.send_inquiry_name,
                controller: nameController,
                textInputAction: TextInputAction.next),
            getTextField(
                hint: LangText(context).local!.send_inquiry_email,
                controller: emailController,
                textInputAction: TextInputAction.next),
            getTextField(
                hint: LangText(context).local!.login_screen_phone,
                controller: phoneController,
                textInputAction: TextInputAction.next),
            // InkWell(
            //   onTap: () {
            //     isAddGst = !isAddGst;
            //     setState(() {});
            //   },
            //   child: Row(
            //     children: [
            //       Icon(
            //         isAddGst
            //             ? Icons.check_box
            //             : Icons.check_box_outline_blank_sharp,
            //         color: isAddGst ? MyTheme.accent_color : Colors.grey,
            //       ),
            //       SizedBox(
            //         width: 10.0,
            //       ),
            //       Text(
            //         LangText(context).local!.addGST,
            //         style: TextStyle(
            //             color: Colors.grey,
            //             fontSize: 16.0,
            //             fontWeight: FontWeight.w500),
            //       )
            //     ],
            //   ),
            // ),
            // SizedBox(
            //   height: 20.0,
            // ),
            // if (isAddGst) ...[
            //   getTextField(
            //       hint: LangText(context).local!.gstNumber,
            //       controller: gstController,
            //       textInputAction: TextInputAction.next),
            //   getTextField(
            //       hint: LangText(context).local!.companyName,
            //       controller: companyController,
            //       textInputAction: TextInputAction.next),
            // ],
            // getPriceRow(
            //     label: LangText(context).local!.subTotal,
            //     price: widget.rechargeAmount.toString()),
            // getPriceRow(
            //     label: "${LangText(context).local!.gst} (9%)",
            //     price: (double.parse(widget.rechargeAmount) * 0.09).toString()),
            // getPriceRow(
            //     label: "${LangText(context).local!.sgst} (9%)",
            //     price: (double.parse(widget.rechargeAmount) * 0.09).toString()),
            // getPriceRow(
            //     label: LangText(context).local!.total,
            //     price: ((double.parse(widget.rechargeAmount) * 0.09 * 2) +
            //             double.parse(widget.rechargeAmount))
            //         .toString()),

            /// up side with gst calculation it's removed by krunal 11-9-24

            Text(
              "Amount",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 20,
                decoration: TextDecoration.underline,
              ),
            ),

            getPriceRow(
                label: LangText(context).local!.total,
                price: ((double.parse(widget.rechargeAmount))).toString()),
          ],
        ),
      ),
    );
  }

  BottomAppBar buildBottomAppBar() {
    return BottomAppBar(
      child: Container(
        color: Colors.transparent,
        height: 50,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: TextButton(
                style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    backgroundColor: MyTheme.accent_color,
                    disabledBackgroundColor: MyTheme.grey_153,
                    minimumSize: Size(MediaQuery.of(context).size.width, 50.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0.0),
                    )),
                child: Text(
                  LangText(context).local!.makePayment,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600),
                ),
                onPressed: () async {
                  print(PaymentFor.PackagePay);
                  print(emailController.text.trim());
                  print(widget.packageId);
                  print(widget.pinCode);
                  print(widget.paymentDetailsRequest.toJson());
                  if (isValidData()) {
                    if (user_email.$ == null || user_email.$.isEmpty) {
                      await updateEmail(emailController.text.trim());
                    }
                    // selectPaymentOption(
                    //     ((double.parse(widget.rechargeAmount) * 0.09 * 2) +
                    //         double.parse(widget.rechargeAmount)),
                    //     widget.packageId);
                    Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: (context) {
                          return Checkout(
                            title: "Select payment type",
                            paymentFor: PaymentFor.PackagePay,
                            email: emailController.text.trim(),
                            packageId: widget.packageId,
                            pinCode: widget.pinCode,
                            paymentDetailsRequest:
                            widget.paymentDetailsRequest,
                            // rechargeAmount:
                            // ((double.parse(widget.rechargeAmount) * 0.09 * 2) +
                            //     double.parse(widget.rechargeAmount)),

                            /// up side with gst calculation

                            rechargeAmount: double.parse(widget.rechargeAmount),
                          );
                        },
                      ),
                    );
                  }
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget getTextField({
    required TextEditingController controller,
    required TextInputAction textInputAction,
    required String hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsets.only(bottom: 5),
          child: Text(
            hint,
            style: TextStyle(
              color: MyTheme.accent_color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Container(
          height: 36,
          child: TextField(
            controller: controller,
            textInputAction: textInputAction,
            autofocus: false,
            decoration: InputDecorations.buildInputDecoration_1(
                hintText: hint, fillColor: Colors.grey.shade50),
          ),
        ),
        SizedBox(
          height: 20.0,
        ),
      ],
    );
  }

  Widget getPriceRow({required String label, required String price}) {
    return Container(
      child: Column(
        children: [
          SizedBox(
            height: 15.0,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14.0),
              ),
              Text("Rs ${price}",
                  style:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 14.0)),
            ],
          ),
          // SizedBox(
          //   height: 20.0,
          // ),
          Container(
            width: MediaQuery.of(context).size.width,
            height: 0.5,
            color: Colors.grey.shade300,
          )
        ],
      ),
    );
  }

  /// old code upper side

  bool isValidData() {
    if (nameController.text.isEmpty) {
      showRedToast("Please enter name", context);
      return false;
    } else if (emailController.text.isEmpty) {
      showRedToast("Please enter email", context);
      return false;
    } else if (!isValidEmail(emailController.text.trim())) {
      showRedToast("Please enter valid email", context);
      return false;
    } else if (phoneController.text.isEmpty) {
      showRedToast("Please enter phone", context);
      return false;
    } else if (!validPhoneNumber(phoneController.text.trim())) {
      showRedToast("Please enter valid phone", context);
      return false;
    } else if (isAddGst) {
      if (gstController.text.isEmpty) {
        showRedToast("Please enter gst number", context);
        return false; // Added return false
      } else if (!checkValidGstNumber(gstController.text.trim())) {
        showRedToast("Please enter valid gst number", context);
        return false; // Added return false
      } else if (companyController.text.isEmpty) {
        showRedToast("Please enter company name", context);
        return false; // Added return false
      }
    }
    return true; // Moved this outside of the else block
  }

  Future<bool> getOfflinePaymentList() async {
    var response = await PaymentRepository()
        .getPaymentResponseList(list: "offline", mode: "seller_package");

    _offlinePaymentList.addAll(response);
    if (_offlinePaymentList.isNotEmpty) {
      _selectedOfflinePaymentTypeValue = _offlinePaymentList.first;
    }
    setState(() {});
    return true;
  }

  Future<bool> getOnlinePaymentList() async {
    var response = await PaymentRepository()
        .getPaymentResponseList(list: "online", mode: "seller_package");

    _onlinePaymentList.addAll(response);

    if (_onlinePaymentList.isNotEmpty) {
      _selectedOnlinePaymentTypeValue = _onlinePaymentList.first;
    } else {
      print("Online payment List is Empty");
    }
    setState(() {});
    return true;
  }

  // selectPaymentOption(amount, package_id) {
  //   print("selectPaymentOption plz come........");
  //   return showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return StatefulBuilder(
  //         builder: (BuildContext context, StateSetter setState) {
  //           print("StatefulBuilder .......................");
  //           return AlertDialog(
  //             title: Text("Payment option"),
  //             content: DropdownButton<PaymentType>(
  //               underline: Container(),
  //               elevation: 2,
  //               isExpanded: true,
  //               items: _paymentOptions
  //                   .map<DropdownMenuItem<PaymentType>>(
  //                       (paymentType) => DropdownMenuItem(
  //                             child: Text(paymentType.value),
  //                             value: paymentType,
  //                           ))
  //                   .toList(),
  //               value: _selectedPaymentOption,
  //               onChanged: (newValue) {
  //                 setState(() {
  //                   _selectedPaymentOption = newValue;
  //                 });
  //                 if (_selectedPaymentOption?.key == "offline") {
  //                   Navigator.pop(context);
  //                   print("hello offline payment option.........");
  //                   selectOfflinePaymentType(amount, package_id);
  //                 }
  //               },
  //             ),
  //             actions: [
  //               TextButton(
  //                 onPressed: () {
  //                   Navigator.pop(context);
  //                 },
  //                 child: Text(
  //                   "Cancel",
  //                   style: TextStyle(color: MyTheme.white, fontSize: 12),
  //                 ),
  //                 style: TextButton.styleFrom(
  //                   backgroundColor: MyTheme.red,
  //                   minimumSize: Size(40, 30),
  //                 ),
  //               ),
  //               if (_selectedPaymentOption?.key == "online")
  //                 TextButton(
  //                   onPressed: () {
  //                     Navigator.pop(context);
  //                     if (isValidData()) {
  //                       if (isAddGst && widget.paymentDetailsRequest != null) {
  //                         widget.paymentDetailsRequest.gstNumber =
  //                             gstController.text;
  //                         widget.paymentDetailsRequest.companyName =
  //                             companyController.text;
  //                       }
  //                       Navigator.push(
  //                         context,
  //                         CupertinoPageRoute(
  //                           builder: (context) {
  //                             return Checkout(
  //                               title: "Select payment type",
  //                               paymentFor: PaymentFor.PackagePay,
  //                               email: emailController.text.trim(),
  //                               packageId: widget.packageId,
  //                               paymentDetailsRequest:
  //                                   widget.paymentDetailsRequest,
  //                               rechargeAmount:
  //                                   ((double.parse(widget.rechargeAmount) *
  //                                           0.09 *
  //                                           2) +
  //                                       double.parse(widget.rechargeAmount)),
  //                             );
  //                           },
  //                         ),
  //                       );
  //                     }
  //                   },
  //                   child: Text("Continue",
  //                       style: TextStyle(color: MyTheme.white, fontSize: 12)),
  //                   style: TextButton.styleFrom(
  //                     backgroundColor: MyTheme.green,
  //                     minimumSize: Size(60, 30),
  //                   ),
  //                 ),
  //             ],
  //           );
  //         },
  //       );
  //     },
  //   );
  // }

  selectOfflinePaymentType(amount, package_id) {
    print("selectOfflinePaymentType...............");
    return showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            print("Offline Payment to come............");
            return AlertDialog(
              title: Text("Offline Payment"),
              content: DropdownButton<PaymentTypeResponse>(
                underline: Container(),
                elevation: 2,
                isExpanded: true,
                items: _offlinePaymentList
                    .map<DropdownMenuItem<PaymentTypeResponse>>(
                        (paymentType) => DropdownMenuItem(
                              child: Text(paymentType.name ?? ''),
                              value: paymentType,
                            ))
                    .toList(),
                value: _selectedOfflinePaymentTypeValue,
                onChanged: (newValue) {
                  // Delay the state update to avoid calling setState during build
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    setState(() {
                      _selectedOfflinePaymentTypeValue = newValue;
                    });
                  });
                },
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Cancel",
                    style: TextStyle(color: MyTheme.white, fontSize: 12),
                  ),
                  style: TextButton.styleFrom(
                    backgroundColor: MyTheme.red,
                    minimumSize: Size(40, 30),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(context,
                        CupertinoPageRoute(builder: (context) {
                      return OfflineScreen(
                        details:
                            _selectedOfflinePaymentTypeValue?.details ?? '',
                        rechargeAmount: double.parse(amount.toString()),
                        paymentMethodName:
                            _selectedOfflinePaymentTypeValue?.title ?? '',
                        package_id: package_id,
                      );
                    },),);
                  },
                  child: Text("Continue",
                      style: TextStyle(color: MyTheme.white, fontSize: 12)),
                  style: TextButton.styleFrom(
                    backgroundColor: MyTheme.green,
                    minimumSize: Size(60, 30),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> updateEmail(String email) async {
    showProgressDialog();
    MessageMaster messageMaster =
        await PaymentRepository().updateProfileEmail(email: email);
    hideProgressDialog();
    if (messageMaster.success) {
      user_email.$ = email;
      user_email.save();
    }
    //hideProgressDialog();
  }
}
