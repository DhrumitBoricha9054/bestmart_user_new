// import 'package:active_ecommerce_flutter/custom/input_decorations.dart';
// import 'package:active_ecommerce_flutter/data_model/message_master.dart';
// import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
// import 'package:active_ecommerce_flutter/my_theme.dart';
// import 'package:active_ecommerce_flutter/repositories/payment_repository.dart';
// import 'package:active_ecommerce_flutter/screens/location_info.dart';
// import 'package:active_ecommerce_flutter/screens/main.dart';
// import 'package:active_ecommerce_flutter/screens/search_pincodes_view.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import '../../l10n/app_localizations.dart';// import 'package:flutter_google_places/flutter_google_places.dart';
// import 'package:google_api_headers/google_api_headers.dart';
// import 'package:google_maps_webservice/places.dart';
//
// import '../app_config.dart';
// import '../data_model/search_location_master.dart';
// import '../helpers/auth_helper.dart';
// import '../repositories/product_repository.dart';
//
// class BecomeSeller extends StatefulWidget {
//   const BecomeSeller({Key? key}) : super(key: key);
//
//   @override
//   State<BecomeSeller> createState() => _BecomeSellerState();
// }
//
// class _BecomeSellerState extends State<BecomeSeller> {
//   // TextEditingController nameController = TextEditingController();
//   // TextEditingController emailController = TextEditingController();
//   // TextEditingController phoneController = TextEditingController();
//   // TextEditingController passwordController = TextEditingController();
//   // TextEditingController confirmPasswordController = TextEditingController();
//   TextEditingController shopNameController = TextEditingController();
//   TextEditingController addressController = TextEditingController();
//   TextEditingController pinCodeController = TextEditingController();
//
//   // TextEditingController gstController = TextEditingController();
//   // TextEditingController companyController = TextEditingController();
//   List<LocationDetails> pinCodeList = [];
//   LocationDetails? selectedLocationDetails;
//   bool isAddGst = false;
//
//   @override
//   void initState() {
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final titleStyle = TextStyle(
//       color: MyTheme.accent_color,
//       fontWeight: FontWeight.w600,
//       fontSize: 12,
//     );
//
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         centerTitle: true,
//         // leading: Builder(
//         //   builder: (context) => IconButton(
//         //     icon: UsefulElements.backButton(context),
//         //     onPressed: () => Navigator.of(context).pop(),
//         //   ),
//         // ),
//         title: Text(
//           "Register your business",
//           // AppLocalizations.of(context)!.become_seller_page_title,
//           style: TextStyle(
//             fontSize: 16,
//             color: MyTheme.dark_font_grey,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         elevation: 0.0,
//         titleSpacing: 0,
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.symmetric(
//           horizontal: 20.0,
//           vertical: 10,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Container(
//             //   child: Text(
//             //     'Personal information',
//             //     style: TextStyle(
//             //       fontSize: 18,
//             //       fontWeight: FontWeight.w600,
//             //     ),
//             //   ),
//             // ),
//             // Container(
//             //   width: double.infinity,
//             //   height: 1,
//             //   color: MyTheme.dark_grey,
//             //   margin: EdgeInsets.symmetric(vertical: 15),
//             // ),
//             // Container(
//             //   margin: EdgeInsets.only(bottom: 5),
//             //   child: Text(
//             //     AppLocalizations.of(context).become_seller_name,
//             //     style: titleStyle,
//             //   ),
//             // ),
//             // Container(
//             //   height: 36,
//             //   child: TextField(
//             //     controller: nameController,
//             //     autofocus: false,
//             //     decoration: InputDecorations.buildInputDecoration_1(
//             //       hintText: "Enter name",
//             //     ),
//             //     style: InputDecorations.textstyle(),
//             //   ),
//             // ),
//             // SizedBox(height: 10),
//             // Container(
//             //   margin: EdgeInsets.only(bottom: 5),
//             //   child: Text(
//             //     AppLocalizations.of(context).become_seller_email,
//             //     style: titleStyle,
//             //   ),
//             // ),
//             // Container(
//             //   height: 36,
//             //   child: TextField(
//             //     controller: emailController,
//             //     autofocus: false,
//             //     decoration: InputDecorations.buildInputDecoration_1(
//             //       hintText: "Enter e-mail",
//             //     ),
//             //     style: InputDecorations.textstyle(),
//             //   ),
//             // ),
//             // SizedBox(height: 10),
//             // Container(
//             //   margin: EdgeInsets.only(bottom: 5),
//             //   child: Text(
//             //     AppLocalizations.of(context).login_screen_phone,
//             //     style: titleStyle,
//             //   ),
//             // ),
//             // Container(
//             //   height: 36,
//             //   child: TextField(
//             //     controller: phoneController,
//             //     autofocus: false,
//             //     maxLength: 10,
//             //     maxLines: 1,
//             //     inputFormatters: <TextInputFormatter>[
//             //       FilteringTextInputFormatter.digitsOnly
//             //     ],
//             //     keyboardType: TextInputType.number,
//             //     decoration: InputDecorations.buildInputDecoration_1(
//             //       hintText: "Enter phone",
//             //     ),
//             //     style: InputDecorations.textstyle(),
//             //   ),
//             // ),
//             // SizedBox(height: 10),
//             // Container(
//             //   margin: EdgeInsets.only(bottom: 5),
//             //   child: Text(
//             //     AppLocalizations.of(context).become_seller_password,
//             //     style: titleStyle,
//             //   ),
//             // ),
//             // Container(
//             //   height: 36,
//             //   child: TextField(
//             //     controller: passwordController,
//             //     obscureText: true,
//             //     autofocus: false,
//             //     decoration: InputDecorations.buildInputDecoration_1(
//             //       hintText: "Enter password",
//             //     ),
//             //     style: InputDecorations.textstyle(),
//             //   ),
//             // ),
//             // SizedBox(height: 10),
//             // Container(
//             //   margin: EdgeInsets.only(bottom: 5),
//             //   child: Text(
//             //     AppLocalizations.of(context).become_seller_confirm_password,
//             //     style: titleStyle,
//             //   ),
//             // ),
//             // Container(
//             //   height: 36,
//             //   child: TextField(
//             //     controller: confirmPasswordController,
//             //     autofocus: false,
//             //     obscureText: true,
//             //     decoration: InputDecorations.buildInputDecoration_1(
//             //       hintText: "Enter confirm password",
//             //     ),
//             //     style: InputDecorations.textstyle(),
//             //   ),
//             // ),
//             // SizedBox(height: 30),
//             Container(
//               child: Text(
//                 'Business info',
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//             Container(
//               width: double.infinity,
//               height: 1,
//               color: MyTheme.dark_grey,
//               margin: EdgeInsets.symmetric(
//                 vertical: 15,
//               ),
//             ),
//             Container(
//               margin: EdgeInsets.only(bottom: 5),
//               child: Text(
//                 "Business name",
//                 style: titleStyle,
//               ),
//             ),
//             Container(
//               height: 36,
//               child: TextField(
//                 controller: shopNameController,
//                 autofocus: true,
//                 decoration: InputDecorations.buildInputDecoration_1(
//                   hintText: "Enter Business name",
//                 ),
//                 style: InputDecorations.textstyle(),
//               ),
//             ),
//             // =================== Old CodeAddress and Pincode =================== //
//             /*SizedBox(height: 10),
//             Container(
//               margin: EdgeInsets.only(bottom: 5),
//               child: Text(
//                 AppLocalizations.of(context)!.become_seller_address,
//                 style: titleStyle,
//               ),
//             ),
//             InkWell(
//               onTap: () {
//                 searchAddress();
//               },
//               child: Container(
//                 height: 36,
//                 child: TextField(
//                   controller: addressController,
//                   autofocus: false,
//                   enabled: false,
//                   onTap: () {},
//                   decoration: InputDecorations.inquiryFormDecoration(
//                     hintText: "Enter address",
//                   ),
//                   style: InputDecorations.textstyle(),
//                 ),
//               ),
//             ),
//             SizedBox(height: 10),
//             Container(
//               margin: EdgeInsets.only(bottom: 5),
//               child: Text(
//                 AppLocalizations.of(context)!.become_seller_pin_code,
//                 style: titleStyle,
//               ),
//             ),
//             InkWell(
//               onTap: () async {
//                 LocationDetails locationDetails = await Navigator.push(context,
//                     CupertinoPageRoute(builder: (context) {
//                   return SearchPincodeView();
//                 })) as LocationDetails;
//
//                 if (locationDetails != null) {
//                   selectedLocationDetails = locationDetails;
//                   pinCodeController.text = locationDetails.pincode ?? '';
//                   setState(() {});
//                 }
//               },
//               child: Container(
//                 height: 36,
//                 child: TextField(
//                   controller: pinCodeController,
//                   enabled: false,
//                   autofocus: false,
//                   decoration: InputDecorations.inquiryFormDecoration(
//                     hintText: "Enter pin-code",
//                   ),
//                   style: InputDecorations.textstyle(),
//                 ),
//               ),
//             ),*/
//             SizedBox(height: 10),
//             TextButton(
//               style: TextButton.styleFrom(
//                   padding: EdgeInsets.zero,
//                   backgroundColor: MyTheme.amber,
//                   minimumSize:
//                       Size(MediaQuery.of(context).size.width - 16, 90.0),
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8.0),
//                       side: BorderSide(
//                           color: Colors.amber.shade600, width: 1.0))),
//               child: Column(
//                 children: [
//                   Text(
//                     "${AppLocalizations.of(context)!.common_no_address_added}",
//                     style: TextStyle(
//                         fontSize: 13,
//                         color: MyTheme.dark_font_grey,
//                         fontWeight: FontWeight.bold),
//                   ),
//                   Icon(
//                     Icons.add_sharp,
//                     color: MyTheme.accent_color,
//                     size: 30,
//                   ),
//                 ],
//               ),
//               onPressed: () {
//                 Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (context) => LocationInfo(
//                             businessName: shopNameController.text.trim())));
//               },
//             ),
//           ],
//         ),
//       ),
//       bottomNavigationBar: Padding(
//         padding: EdgeInsets.fromLTRB(
//           16,
//           5,
//           16,
//           MediaQuery.of(context).viewPadding.bottom + 120,
//         ),
//         child: Container(
//           height: 45,
//           decoration: BoxDecoration(
//             border: Border.all(color: MyTheme.textfield_grey, width: 1),
//             borderRadius: const BorderRadius.all(
//               Radius.circular(12.0),
//             ),
//           ),
//           child: ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: MyTheme.accent_color,
//               shape: RoundedRectangleBorder(
//                 borderRadius: const BorderRadius.all(
//                   Radius.circular(6.0),
//                 ),
//               ),
//             ),
//             child: Text(
//               AppLocalizations.of(context)!.send_inquiry_submit,
//               style: TextStyle(
//                 fontSize: 13,
//                 color: Colors.white,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             onPressed: () {
//               if (isValid()) {
//                 registerSeller();
//               }
//             },
//           ),
//         ),
//       ),
//     );
//   }
//
//   bool isValid() {
//     /* if (nameController.text.isEmpty) {
//       showRedToast("Please enter name", context);
//       return false;
//     } else if (emailController.text.isEmpty) {
//       showRedToast("Please enter email", context);
//       return false;
//     } else if (!isValidEmail(emailController.text.trim())) {
//       showRedToast("Please enter valid email address", context);
//       return false;
//     } else if (phoneController.text.isEmpty ||
//         phoneController.text.toString().replaceAll(" ", "").length != 10) {
//       showRedToast("Please enter valid phone number", context);
//       return false;
//     } else if (passwordController.text.isEmpty) {
//       showRedToast("Please enter password", context);
//       return false;
//     } else if (confirmPasswordController.text.isEmpty) {
//       showRedToast("Please enter confirm password", context);
//       return false;
//     } else if (passwordController.text.toString() !=
//         confirmPasswordController.text.toString()) {
//       showRedToast("Password does not match", context);
//       return false;
//     } else*/
//     if (shopNameController.text.isEmpty) {
//       showRedToast("Please enter shop name", context);
//       return false;
//     } else if (addressController.text.isEmpty) {
//       showRedToast("Please enter address", context);
//       return false;
//     } else if (pinCodeController.text.isEmpty) {
//       showRedToast("Please enter pincode", context);
//       return false;
//     }
//     /*else if (isAddGst) {
//       if (gstController.text.isEmpty) {
//         showRedToast("Please enter Gst Number", context);
//         return false;
//       } else if (!checkValidGstNumber(gstController.text.trim())) {
//         showRedToast("Please enter valid Gst Number", context);
//
//         return false;
//       } else if (companyController.text.isEmpty) {
//         showRedToast("Please enter company name", context);
//
//         return false;
//       } else {
//         return true;
//       }
//     }*/
//     else {
//       return true;
//     }
//   }
//
//   void searchPinCodes({required String search}) async {
//     pinCodeList.clear();
//     SearchLocationMaster? searchLocationMaster =
//         await ProductRepository().searchPincodes(pincode: search);
//     if (searchLocationMaster != null) {
//       pinCodeList.addAll(searchLocationMaster.data ?? []);
//     }
//     setState(() {});
//   }
//
//   String kGoogleApiKey = AppConfig.googleApiKey;
//   double? lattitude, longitude;
//
//   void searchAddress() async {
//     Prediction? p = await PlacesAutocomplete.show(
//         context: context,
//         apiKey: kGoogleApiKey,
//         mode: Mode.fullscreen,
//         types: [],
//         strictbounds: false,
//         language: "en",
//         onError: (PlacesAutocompleteResponse placesAutocompleteResponse) {
//           print("PlaceAuto ${placesAutocompleteResponse.errorMessage}");
//         },
//         components: []);
//
//     displayPrediction(p!);
//   }
//
//   Future<void> displayPrediction(Prediction p) async {
//     if (p != null) {
//       showProgressDialog();
//       GoogleMapsPlaces _places = GoogleMapsPlaces(
//         apiKey: kGoogleApiKey,
//         apiHeaders: await const GoogleApiHeaders().getHeaders(),
//       );
//       PlacesDetailsResponse detail =
//           await _places.getDetailsByPlaceId(p.placeId ?? '');
//       final lat = detail.result.geometry?.location.lat;
//       final lng = detail.result.geometry?.location.lng;
//       lattitude = lat;
//       longitude = lng;
//       hideProgressDialog();
//       addressController.text = detail.result.formattedAddress ?? '';
//       setState(() {});
//     }
//   }
//
//   void registerSeller() async {
//     showProgressDialog();
//     MessageMaster? messageMaster = await PaymentRepository().createSeller(
//         onFailed: () {
//           hideProgressDialog();
//         },
//         // name: nameController.text.trim(),
//         // email: emailController.text.trim(),
//         address: addressController.text.trim(),
//         latitude: lattitude.toString(),
//         longitude: longitude.toString(),
//         //  password: passwordController.text,
//         pincodeId: selectedLocationDetails?.id.toString() ?? '',
//         // gstNumber: gstController.text,
//         // phone: phoneController.text.toString().trim(),
//         // companyName: companyController.text,
//         shopName: shopNameController.text.trim());
//
//     hideProgressDialog();
//
//     if (messageMaster != null) {
//       if (messageMaster.success) {
//         showGreenToast(messageMaster.message, context);
//         await AuthHelper().fetch_and_set();
//         Navigator.pushAndRemoveUntil(context,
//             CupertinoPageRoute(builder: (context) {
//           return Main();
//         }), (route) => false);
//       } else {
//         showRedToast(messageMaster.message, context);
//       }
//     } else {
//       showRedToast("oops something went wrong", context);
//     }
//   }
//
//   Widget getTextField({
//     required TextEditingController controller,
//     required TextInputAction textInputAction,
//     required String hint,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           margin: EdgeInsets.only(bottom: 5),
//           child: Text(
//             hint,
//             style: TextStyle(
//               color: MyTheme.accent_color,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//         Container(
//           height: 36,
//           child: TextField(
//             controller: controller,
//             textInputAction: textInputAction,
//             autofocus: false,
//             decoration: InputDecorations.buildInputDecoration_1(
//                 hintText: hint, fillColor: Colors.grey.shade50),
//           ),
//         ),
//         SizedBox(
//           height: 20.0,
//         ),
//       ],
//     );
//   }
// }
import 'package:active_ecommerce_flutter/custom/input_decorations.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/screens/location_info.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BecomeSeller extends StatefulWidget {
  const BecomeSeller({Key? key}) : super(key: key);

  @override
  State<BecomeSeller> createState() => _BecomeSellerState();
}

class _BecomeSellerState extends State<BecomeSeller> {
  TextEditingController shopNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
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
            // Container(
            //   child: Text(
            //     'Business info',
            //     style: TextStyle(
            //       fontSize: 18,
            //       fontWeight: FontWeight.w600,
            //     ),
            //   ),
            // ),
            // Container(
            //   width: double.infinity,
            //   height: 1,
            //   color: MyTheme.dark_grey,
            //   margin: EdgeInsets.symmetric(
            //     vertical: 15,
            //   ),
            // ),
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
                autofocus: true,
                decoration: InputDecorations.buildInputDecoration_1(
                  hintText: "Enter Business name",
                ),
                style: InputDecorations.textstyle(),
              ),
            ),
            SizedBox(height: 10),
            TextButton(
              style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  backgroundColor: MyTheme.amber,
                  minimumSize:
                      Size(MediaQuery.of(context).size.width - 16, 90.0),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      side: BorderSide(
                          color: Colors.amber.shade600, width: 1.0))),
              child: Column(
                children: [
                  Text(
                    "Get your address",
                    style: TextStyle(
                        fontSize: 13,
                        color: MyTheme.dark_font_grey,
                        fontWeight: FontWeight.bold),
                  ),
                  Icon(
                    Icons.add_sharp,
                    color: MyTheme.accent_color,
                    size: 30,
                  ),
                ],
              ),
              onPressed: () {
                if (isValid()) {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => LocationInfo(
                              businessName: shopNameController.text.trim())));
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  bool isValid() {
    if (shopNameController.text.isEmpty) {
      showRedToast("Please enter business name", context);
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
