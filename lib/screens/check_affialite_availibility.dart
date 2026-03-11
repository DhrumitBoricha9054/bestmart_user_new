import 'package:active_ecommerce_flutter/custom/input_decorations.dart';
import 'package:active_ecommerce_flutter/custom/lang_text.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/screens/package/packages.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';import 'package:flutter_typeahead/flutter_typeahead.dart';
import '../custom/style.dart';
import '../custom/useful_elements.dart';
import '../data_model/search_location_master.dart';
import '../repositories/customer_package_repository.dart';
import '../repositories/product_repository.dart';

class CheckAffialiteAvailibility extends StatefulWidget {
  const CheckAffialiteAvailibility({Key? key}) : super(key: key);

  @override
  State<CheckAffialiteAvailibility> createState() =>
      _CheckAffialiteAvailibilityState();
}

class _CheckAffialiteAvailibilityState
    extends State<CheckAffialiteAvailibility> {
  TextEditingController pincodeController = TextEditingController();
  List<LocationDetails> pinCodeList = [];
  LocationDetails? selectedLocationDetails;
  String? selectedPincode;
  String? sendApiPincode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        elevation: 0,
        backgroundColor: MyTheme.white,
        title: Text(
          LangText(context).local!.checkAffialiteAvailibility,
          style: MyStyle.appBarStyle,
        ),
        leading: UsefulElements.backButton(context),
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: MediaQuery.of(context).size.width * 0.8,
                child: TypeAheadField<LocationDetails>(
                  suggestionsCallback: (pattern) {
                    if (pattern.isNotEmpty) {
                      print("called.........1");
                      return searchPinCodes(search: pattern);
                    } else {
                      print("called.........2");
                      return Future.value([]);
                    }
                  },
                  itemBuilder: (context, suggestion) {
                    return ListTile(
                      title: Text(
                        "${suggestion.city ?? ''}, ${suggestion.district ?? ''}, ${suggestion.state ?? ''} - ${suggestion.pincode ?? ''}",
                      ),
                    );
                  },
                  onSelected: (suggestion) {
                    debugPrint('You just selected :: ${suggestion.pincode}');
                    selectedPincode = "${suggestion.city} - ${suggestion.pincode}";
                    pincodeController.text = selectedPincode!;
                    selectedLocationDetails = suggestion;
                    sendApiPincode = suggestion.pincode;
                    setState(() {});
                  },
                  emptyBuilder: (context) => SizedBox(),
                  builder: (context, TextEditingController controller,
                      FocusNode focusNode) {
                    pincodeController = controller;
                    return TextField(
                      controller: pincodeController,
                      focusNode: focusNode,
                      autofocus: true,
                      onTap: () {
                        pincodeController.selection = TextSelection(
                          baseOffset: 0,
                          extentOffset: pincodeController.text.length,
                        );
                      },
                      decoration: InputDecorations.buildInputDecoration_1(
                        hintText: AppLocalizations.of(context)!.searchPincode,
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20.0),
              TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: pincodeController.text.isNotEmpty
                      ? MyTheme.accent_color
                      : MyTheme.grey_153,
                  minimumSize:
                      Size(MediaQuery.of(context).size.width * 0.8, 40.0),
                ),
                onPressed: () {
                  if (pincodeController.text.isNotEmpty) {
                    checkAvailibility();
                  }
                },
                child: Text(
                  LangText(context).local!.checkAvailibility,
                  style: TextStyle(color: Colors.white),
                ),
              ),
              SizedBox(height: 100.0),
            ],
          ),
        ),
      ),
    );
  }

  Future<List<LocationDetails>?> searchPinCodes(
      {required String search}) async {
    SearchLocationMaster? searchLocationMaster =
        await ProductRepository().searchPincodes(pincode: search);
    List<LocationDetails>? result = [];
    if (searchLocationMaster != null) {
      result = searchLocationMaster.data;
      print("Location pincode length.............${result?.length}");
    }
    setState(() {});
    return result;
  }

  Future<bool> checkAvailibility() async {
    if (selectedLocationDetails == null) {
      showRedToast("Please select a location", context);
      return false;
    }
    showProgressDialog();
    Map<String, dynamic> response = await CustomerPackageRepository()
        .checkAffialiteAvailibility(
            pincode: selectedLocationDetails!.pincode ?? '');
    hideProgressDialog();
    if (response != null) {
      if (response['availability'] && response['availability']) {
        showGreenToast(
            "Congratulations, this pincode is available for affiliate registration",
            context);
        Future.delayed(Duration(seconds: 1), () {
          Navigator.push(context, CupertinoPageRoute(builder: (context) {
            return UpdatePackage(pincode: selectedLocationDetails!.pincode);
          }));
        });
      } else {
        showRedToast("This pincode is already booked for affiliate", context);
      }
    } else {
      showRedToast("Oops, something went wrong", context);
    }
    return true;
  }
}

extension StringExtension on String {
  String capitalize() {
    if (this.isEmpty) {
      return '';
    }
    return this[0].toUpperCase() + this.substring(1);
  }
}

// import 'package:active_ecommerce_flutter/custom/input_decorations.dart';
// import 'package:active_ecommerce_flutter/custom/lang_text.dart';
// import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
// import 'package:active_ecommerce_flutter/my_theme.dart';
// import 'package:active_ecommerce_flutter/screens/package/packages.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import '../../l10n/app_localizations.dart';// import 'package:flutter_typeahead/flutter_typeahead.dart';
// import '../custom/style.dart';
// import '../custom/useful_elements.dart';
// import '../data_model/search_location_master.dart';
// import '../repositories/customer_package_repository.dart';
// import '../repositories/product_repository.dart';
//
// class CheckAffialiteAvailibility extends StatefulWidget {
//   const CheckAffialiteAvailibility({Key? key}) : super(key: key);
//
//   @override
//   State<CheckAffialiteAvailibility> createState() =>
//       _CheckAffialiteAvailibilityState();
// }
//
// class _CheckAffialiteAvailibilityState
//     extends State<CheckAffialiteAvailibility> {
//   TextEditingController pincodeController = TextEditingController();
//   List<LocationDetails> pinCodeList = [];
//   late LocationDetails selectedLocationDetails;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         titleSpacing: 0,
//         elevation: 0,
//         backgroundColor: MyTheme.white,
//         title: Text(
//           LangText(context).local!.checkAffialiteAvailibility,
//           style: MyStyle.appBarStyle,
//         ),
//         //leadingWidth: 20,
//         leading: UsefulElements.backButton(context),
//       ),
//       body: Center(
//         child: Container(
//           padding: EdgeInsets.all(20.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Container(
//                 width: MediaQuery.of(context).size.width * 0.8,
//                 child: TypeAheadField(
//                   textFieldConfiguration: TextFieldConfiguration(
//                     controller: this.pincodeController,
//                     onTap: () {
//                       this.pincodeController.selection = TextSelection(
//                         baseOffset: 0,
//                         extentOffset: this.pincodeController.text.length,
//                       );
//                     },
//                     decoration: InputDecorations.buildInputDecoration_1(
//                       hintText: AppLocalizations.of(context)!.searchPincode,
//                     ),
//                   ),
//                   suggestionsCallback: (pattern) {
//                     if (pattern != null && pattern.isNotEmpty) {
//                       return searchPinCodes(search: pattern);
//                     } else {
//                       return [];
//                     }
//                   },
//                   itemBuilder: (context, suggestion) {
//                     return ListTile(
//                       title: Text(
//                           "${suggestion.city}, ${suggestion.district.toString().capitalize()}, ${suggestion.state.toString().capitalize()} - ${suggestion.pincode}"),
//                     );
//                   },
//                   // hideOnEmpty: true,
//
//                   // noItemsFoundBuilder: (context) => SizedBox(),
//                   transitionBuilder: (context, suggestionsBox, controller) {
//                     return suggestionsBox;
//                   },
//                   onSuggestionSelected: (suggestion) {
//                     debugPrint('You just selected :: ${suggestion.pincode}');
//                     selectedPincode =
//                         "${suggestion.city} - ${suggestion.pincode}";
//                     this.pincodeController.text = selectedPincode;
//                     selectedLocationDetails = suggestion;
//                     sendApiPincode = suggestion.pincode.toString();
//                     setState(() {});
//                   },
//                   validator: (value) {
//                     if (value.isEmpty) {
//                       return 'Please select a city';
//                     }
//                   },
//                   onSaved: (value) => {}, onSelected: (Object? value) {  },
//                 ),
//               ),
//               SizedBox(
//                 height: 20.0,
//               ),
//               TextButton(
//                   style: TextButton.styleFrom(
//                       backgroundColor: pincodeController.text.isNotEmpty
//                           ? MyTheme.accent_color
//                           : MyTheme.grey_153,
//                       minimumSize:
//                           Size(MediaQuery.of(context).size.width * 0.8, 40.0)),
//                   onPressed: () {
//                     if (pincodeController.text.isNotEmpty) {
//                       checkAvailibility();
//                     }
//                   },
//                   child: Text(
//                     LangText(context).local!.checkAvailibility,
//                     style: TextStyle(color: Colors.white),
//                   )),
//               SizedBox(
//                 height: 100.0,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   // Future<List<LocationDetails>> searchPinCodes({required String search}) async {
//   //   SearchLocationMaster? searchLocationMaster =
//   //       await ProductRepository().searchPincodes(pincode: search);
//   //   if (searchLocationMaster != null) {
//   //     return searchLocationMaster.data;
//   //   }
//   //   setState(() {});
//   // }
//
//   /// upper code old code
//
//   Future<List<LocationDetails>?> searchPinCodes({required String search}) async {
//     SearchLocationMaster? searchLocationMaster =
//         await ProductRepository().searchPincodes(pincode: search);
//     List<LocationDetails>? result = [];
//     if (searchLocationMaster != null) {
//       result = searchLocationMaster.data;
//     }
//     setState(() {});
//     return result;
//   }
//
//   Future<bool> checkAvailibility() async {
//     showProgressDialog();
//     Map<String, dynamic> response = await CustomerPackageRepository()
//         .checkAffialiteAvailibility(pincode: selectedLocationDetails.pincode ?? '');
//     hideProgressDialog();
//     if (response != null) {
//       if (response['availability'] && response['availability']) {
//         showGreenToast(
//             "Congratulations,this pincode is available for affiliate registration",
//             context);
//         Future.delayed(Duration(seconds: 1), () {
//           Navigator.push(context, CupertinoPageRoute(builder: (context) {
//             //selectedLocationDetails.pincode
//             return UpdatePackage(pincode: selectedLocationDetails.pincode);
//           }));
//         });
//       } else {
//         showRedToast("This pincode is already booked for affiliate", context);
//       }
//     } else {
//       showRedToast("oops something went wrong", context);
//     }
//     return true;
//   }
// }
