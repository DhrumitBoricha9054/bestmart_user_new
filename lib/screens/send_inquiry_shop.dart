import 'package:active_ecommerce_flutter/custom/text_styles.dart';
import 'package:active_ecommerce_flutter/custom/toast_component.dart';
import 'package:active_ecommerce_flutter/custom/useful_elements.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/repositories/inquiry_repository.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';import '../app_config.dart';
import '../custom/input_decorations.dart';
import '../my_theme.dart';
import 'package:google_api_headers/google_api_headers.dart';
import 'package:google_maps_webservice/places.dart' as gmw;

class SendInquiryShop extends StatefulWidget {
  final bool isFromHome;
  final String? shopName;
  final String? sellerId;

  SendInquiryShop(
      {Key? key, this.isFromHome = false, this.sellerId, this.shopName})
      : super(key: key);

  @override
  _SendInquiryState createState() => _SendInquiryState();
}

class _SendInquiryState extends State<SendInquiryShop> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _shopNameController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  double inquiryLat = 0.0, inquiryLong = 0.0;
  double space = 10.0;

  @override
  void initState() {
    super.initState();
    if (widget.shopName != null) {
      _shopNameController.text = widget.shopName!;
    }
    _addressController.text = fullAddress.$;
    if (is_logged_in.$) {
      _nameController.text = user_name.$;
      _contactController.text = user_phone.$;
    }
  }

  Future<void> displayPrediction(gmw.Prediction p) async {
    showProgressDialog();
    final places = gmw.GoogleMapsPlaces(
      apiKey: AppConfig.googleApiKey,
      apiHeaders: await const GoogleApiHeaders().getHeaders(),
    );

    final detail = await places.getDetailsByPlaceId(p.placeId!);
    if (detail.result.geometry != null) {
      inquiryLat = detail.result.geometry!.location.lat;
      inquiryLong = detail.result.geometry!.location.lng;
      _addressController.text = detail.result.formattedAddress!;

      for (var element in detail.result.addressComponents) {
        if (element.types.contains("locality")) userCity = element.longName;
        if (element.types.contains("administrative_area_level_3"))
          userDistrict = element.longName;
        if (element.types.contains("administrative_area_level_1"))
          userState = element.longName;
        if (element.types.contains("postal_code"))
          userPinCode = element.longName;
      }
    }
    hideProgressDialog();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: Colors.white,
        appBar: buildAppBar(context),
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 5, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              fieldLabel(
                  AppLocalizations.of(context)!.send_inquiry_product_name),
              buildDisabledField(_shopNameController, "Shop Name"),
              fieldLabel(AppLocalizations.of(context)!.send_inquiry_name),
              buildEditableField(
                  _nameController, "User name", widget.isFromHome),
              fieldLabel(AppLocalizations.of(context)!.send_inquiry_contact),
              buildEditableField(_contactController, "User contact number",
                  widget.isFromHome || _contactController.text.isEmpty),
              fieldLabel(AppLocalizations.of(context)!.send_inquiry_location),
              buildLocationField(),
              if (widget.isFromHome) ...[
                fieldLabel(AppLocalizations.of(context)!.send_inquiry_email),
                buildEditableField(_emailController, "User E-mail", true),
              ],
            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.fromLTRB(
              16, 5, 16, MediaQuery.of(context).viewPadding.bottom + 10),
          child: SizedBox(
            height: 45,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: MyTheme.accent_color,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6)),
              ),
              onPressed: () => dataValid() ? sendInquiryApi() : null,
              child: Text(
                AppLocalizations.of(context)!.send_inquiry_submit,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget fieldLabel(String text) => Padding(
    padding: EdgeInsets.only(bottom: space),
    child: Text(text,
        style: TextStyle(
            color: MyTheme.accent_color, fontWeight: FontWeight.w600)),
  );

  Widget buildDisabledField(
      TextEditingController controller, String hintText) =>
      Padding(
        padding: EdgeInsets.only(bottom: space),
        child: SizedBox(
          height: 36,
          child: TextField(
            controller: controller,
            enabled: false,
            decoration:
            InputDecorations.inquiryFormDecoration(hintText: hintText),
            style: InputDecorations.textstyle(),
          ),
        ),
      );

  Widget buildEditableField(
      TextEditingController controller, String hintText, bool enabled) =>
      Padding(
        padding: EdgeInsets.only(bottom: space),
        child: SizedBox(
          height: 36,
          child: TextField(
            controller: controller,
            enabled: enabled,
            decoration:
            InputDecorations.inquiryFormDecoration(hintText: hintText),
            style: InputDecorations.textstyle(),
          ),
        ),
      );

  Widget buildLocationField() => Padding(
    padding: EdgeInsets.only(bottom: space),
    child: SizedBox(
      height: 36,
      child: TextField(
        controller: _addressController,
        style: InputDecorations.textstyle(),
        readOnly: true,
        decoration: InputDecorations.inquiryFormDecoration(
            hintText: "Select Location"),
      ),
    ),
  );

  AppBar buildAppBar(BuildContext context) => AppBar(
    backgroundColor: Colors.white,
    leading: UsefulElements.backButton(context),
    title: Text(AppLocalizations.of(context)!.send_inquiry_screen_title,
        style: TextStyles.buildAppBarTexStyle()),
    elevation: 0,
    titleSpacing: 0,
  );

  bool dataValid() {
    if (widget.sellerId == null) {
      ToastComponent.showDialog("Seller ID missing");
      return false;
    } else if (_nameController.text.isEmpty) {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.send_inquiry_pl_enter_name);
      return false;
    } else if (_contactController.text.isEmpty) {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.send_inquiry_pl_enter_contact);
      return false;
    } else if (_addressController.text.isEmpty) {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.send_inquiry_pl_select_location);
      return false;
    }
    return true;
  }

  void sendInquiryApi() {
    showProgressDialog();
    InquiryRepository().sendInquiryApi(
      buyerId: user_id.$.toString(),
      subCategoryId: "",
      contact: int.parse(_contactController.text.trim()),
      email: _emailController.text.trim(),
      userCity: userCity,
      userDistrict: userDistrict,
      fullAddress: _addressController.text,
      userState: userState,
      name: _nameController.text.trim(),
      productName: widget.shopName ?? '',
      sellerId: widget.sellerId,
      isCustomerInterested: "yes",
      onFailed: hideProgressDialog,
      onSuccess: () {
        hideProgressDialog();
        Navigator.pop(context);
      },
    );
  }
}
