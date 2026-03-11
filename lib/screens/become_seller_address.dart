import 'package:active_ecommerce_flutter/custom/input_decorations.dart';
import 'package:active_ecommerce_flutter/data_model/message_master.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/repositories/payment_repository.dart';
import 'package:active_ecommerce_flutter/screens/location_info.dart';
import 'package:active_ecommerce_flutter/screens/main.dart';
import 'package:active_ecommerce_flutter/screens/search_pincodes_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';import 'package:flutter_google_places/flutter_google_places.dart';
import 'package:google_api_headers/google_api_headers.dart';
import 'package:google_maps_webservice/places.dart';

import '../app_config.dart';
import '../data_model/search_location_master.dart';
import '../helpers/auth_helper.dart';
import '../repositories/product_repository.dart';

class BecomeSellerAddress extends StatefulWidget {
  final String businessName;
  final String address;
  final String lat;
  final String long;

  const BecomeSellerAddress({
    Key? key,
    required this.businessName,
    required this.address,
    required this.lat,
    required this.long,
  }) : super(key: key);

  @override
  State<BecomeSellerAddress> createState() => _BecomeSellerAddressState();
}

class _BecomeSellerAddressState extends State<BecomeSellerAddress> {
  TextEditingController shopNameController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController shopNoController = TextEditingController();
  TextEditingController pinCodeController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController countryController = TextEditingController();

  List<LocationDetails> pinCodeList = [];
  LocationDetails? selectedLocationDetails;
  bool isAddGst = false;

  @override
  void initState() {
    super.initState();
    shopNameController.text = widget.businessName;
    if (widget.address.isNotEmpty) {
      List<String> parts = widget.address.split(",");

      if (parts.isNotEmpty) {
        addressController.text =
            (parts[0] + (parts.length > 1 ? ", ${parts[1]}" : "")).trim();
      }
      if (parts.length > 2) {
        stateController.text = parts[2].trim();
      }
      if (parts.length > 3) {
        pinCodeController.text = parts[3].trim();
      }
      if (parts.length > 4) {
        countryController.text = parts[4].trim();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final titleStyle = TextStyle(
      color: MyTheme.accent_color,
      fontWeight: FontWeight.w600,
      fontSize: 12,
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Text(
          "Register your business",
          style: TextStyle(
            fontSize: 16,
            color: MyTheme.dark_font_grey,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0.0,
        titleSpacing: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: 20.0,
          vertical: 10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              child: Text(
                'Business info',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Container(
              width: double.infinity,
              height: 1,
              color: MyTheme.dark_grey,
              margin: EdgeInsets.symmetric(
                vertical: 15,
              ),
            ),
            Container(
              margin: EdgeInsets.only(bottom: 5),
              child: Text(
                "Business name",
                style: titleStyle,
              ),
            ),
            Container(
              height: 36,
              child: TextField(
                controller: shopNameController,
                readOnly: true,
                decoration: InputDecorations.buildInputDecoration_1(
                  hintText: "Enter Business name",
                ),
                style: InputDecorations.textstyle(),
              ),
            ),
            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.only(bottom: 5),
              child: Text(
                "Shop no",
                style: titleStyle,
              ),
            ),
            Container(
              height: 36,
              child: TextField(
                controller: shopNoController,
                decoration: InputDecorations.buildInputDecoration_1(
                  hintText: "Enter Shop no",
                ),
                style: InputDecorations.textstyle(),
              ),
            ),
            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.only(bottom: 5),
              child: Text(
                "Address",
                style: titleStyle,
              ),
            ),
            Container(
              height: 36,
              child: TextField(
                controller: addressController,
                readOnly: true,
                decoration: InputDecorations.buildInputDecoration_1(
                  hintText: "Enter address",
                ),
                style: InputDecorations.textstyle(),
              ),
            ),
            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.only(bottom: 5),
              child: Text(
                "State",
                style: titleStyle,
              ),
            ),
            Container(
              height: 36,
              child: TextField(
                controller: stateController,
                readOnly: true,
                decoration: InputDecorations.buildInputDecoration_1(
                  hintText: "Enter State",
                ),
                style: InputDecorations.textstyle(),
              ),
            ),
            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.only(bottom: 5),
              child: Text(
                "Pincode",
                style: titleStyle,
              ),
            ),
            Container(
              height: 36,
              child: TextField(
                controller: pinCodeController,
                readOnly: true,
                decoration: InputDecorations.buildInputDecoration_1(
                  hintText: "Enter Pincode",
                ),
                style: InputDecorations.textstyle(),
              ),
            ),
            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.only(bottom: 5),
              child: Text(
                "Country",
                style: titleStyle,
              ),
            ),
            Container(
              height: 36,
              child: TextField(
                controller: countryController,
                readOnly: true,
                decoration: InputDecorations.buildInputDecoration_1(
                  hintText: "Enter Country",
                ),
                style: InputDecorations.textstyle(),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          5,
          16,
          30,
        ),
        child: Container(
          height: 45,
          decoration: BoxDecoration(
            border: Border.all(color: MyTheme.textfield_grey, width: 1),
            borderRadius: const BorderRadius.all(
              Radius.circular(12.0),
            ),
          ),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: MyTheme.accent_color,
              shape: RoundedRectangleBorder(
                borderRadius: const BorderRadius.all(
                  Radius.circular(6.0),
                ),
              ),
            ),
            child: Text(
              AppLocalizations.of(context)!.send_inquiry_submit,
              style: TextStyle(
                fontSize: 13,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            onPressed: () {
              if (isValid()) {
                registerSeller();
              }
            },
          ),
        ),
      ),
    );
  }

  void registerSeller() async {
    showProgressDialog();
    MessageMaster? messageMaster = await PaymentRepository().createSeller(
        onFailed: () {
          hideProgressDialog();
        },
        address: shopNoController.text.trim() + widget.address,
        latitude: widget.lat,
        longitude: widget.long,
        pincodeId: pinCodeController.text.trim(),
        shopName: widget.businessName);
    hideProgressDialog();

    if (messageMaster != null) {
      if (messageMaster.success) {
        showGreenToast(messageMaster.message, context);
        await AuthHelper().fetch_and_set();
        Navigator.pushAndRemoveUntil(context,
            CupertinoPageRoute(builder: (context) {
          return Main();
        }), (route) => false);
      } else {
        showRedToast(messageMaster.message, context);
      }
    } else {
      showRedToast("oops something went wrong", context);
    }
  }

  bool isValid() {
    if (shopNoController.text.isEmpty) {
      showRedToast("Please enter shop no.", context);
      return false;
    } else {
      return true;
    }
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
}
