import 'dart:async';
import 'package:active_ecommerce_flutter/custom/input_decorations.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';import '../data_model/search_location_master.dart';
import '../repositories/product_repository.dart';

class SearchPincodeView extends StatefulWidget {
  const SearchPincodeView({Key? key}) : super(key: key);

  @override
  State<SearchPincodeView> createState() => _SearchPincodeViewState();
}

class _SearchPincodeViewState extends State<SearchPincodeView> {
  List<LocationDetails> pinCodeList = [];
  final _searchQueryController = TextEditingController();
  Timer? _debounce;
  String query = "";
  int _debouncetime = 500;

  @override
  void initState() {
    _searchQueryController.addListener(_onSearchChanged);
    super.initState();
  }

  @override
  void dispose() {
    _searchQueryController.removeListener(_onSearchChanged);
    _searchQueryController.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(Duration(milliseconds: _debouncetime), () {
      if (_searchQueryController.text != "" &&
          _searchQueryController.text.trim().length > 2) {
        searchPinCodes(search: _searchQueryController.text);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Colors.white,
        title: Text(
          AppLocalizations.of(context)!.pincodeSearch,
        ),
        iconTheme: IconThemeData(
          color: Colors.black,
        ),
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.black,
          fontSize: 18,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: TextField(
              controller: _searchQueryController,
              decoration: InputDecorations.buildInputDecoration_1(
                hintText: AppLocalizations.of(context)!.searchPincode,
                fillColor: MyTheme.medium_grey_50.withOpacity(0.1),
              ),
              autofocus: true,
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
              itemBuilder: (context, index) {
                LocationDetails locationDetails = pinCodeList[index];
                return InkWell(
                  onTap: () {
                    Navigator.pop(context, locationDetails);
                  },
                  child: Container(
                    height: 40.0,
                    alignment: AlignmentDirectional.centerStart,
                    padding: EdgeInsets.symmetric(vertical: 5.0,horizontal: 10.0),
                    child: Text(
                      "${locationDetails.city}, ${locationDetails.district?.capitalize()}, ${locationDetails.state?.capitalize()} - ${locationDetails.pincode}",
                      style: TextStyle(color: Colors.black54, fontSize: 13.0),
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return Container(
                  height: 0.5,
                  color: Colors.grey.shade200,
                  margin: EdgeInsets.symmetric(vertical: 5.0),
                );
              },
              itemCount: pinCodeList.length,
            ),
          ),
        ],
      ),
    );
  }

  void searchPinCodes({String? search}) async {
    // Ensure the argument `search` is not null
    String searchTerm = search ?? "";

    // Fetch the search result
    SearchLocationMaster? searchLocationMaster =
    await ProductRepository().searchPincodes(pincode: searchTerm);

    // Check if the result is not null and contains data
    if (searchLocationMaster != null && searchLocationMaster.data != null) {
      // Convert the nullable list to a non-nullable list
      Iterable<LocationDetails> locationList = searchLocationMaster.data!;

      // Clear previous search results and add the new locations to the pinCodeList
      setState(() {
        pinCodeList.clear();
        pinCodeList.addAll(locationList);
      });
    }
  }
}


// import 'dart:async';
//
// import 'package:active_ecommerce_flutter/custom/input_decorations.dart';
// import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
// import 'package:active_ecommerce_flutter/my_theme.dart';
// import 'package:flutter/material.dart';
// import '../../l10n/app_localizations.dart';//
// import '../data_model/search_location_master.dart';
// import '../repositories/product_repository.dart';
//
// class SearchPincodeView extends StatefulWidget {
//   const SearchPincodeView({Key? key}) : super(key: key);
//
//   @override
//   State<SearchPincodeView> createState() => _SearchPincodeViewState();
// }
//
// class _SearchPincodeViewState extends State<SearchPincodeView> {
//   List<LocationDetails> pinCodeList = [];
//   final _searchQueryController = new TextEditingController();
//   late Timer _debounce;
//   String query = "";
//   int _debouncetime = 500;
//
//   @override
//   void initState() {
//     _searchQueryController.addListener(_onSearchChanged);
//     super.initState();
//   }
//
//   @override
//   void dispose() {
//     _searchQueryController.removeListener(_onSearchChanged);
//     _searchQueryController.dispose();
//     super.dispose();
//   }
//
//   _onSearchChanged() {
//     if (_debounce.isActive ?? false) _debounce.cancel();
//     _debounce = Timer(Duration(milliseconds: _debouncetime), () {
//       if (_searchQueryController.text != "" &&
//           _searchQueryController.text.trim().length > 2) {
//         searchPinCodes(search: _searchQueryController.text);
//       }
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         elevation: 0.0,
//         backgroundColor: Colors.white,
//         // leading: InkWell(
//         //   onTap: () {
//         //     Navigator.pop(context);
//         //   },
//         //   child: Icon(
//         //     Icons.arrow_back_ios,
//         //     color: Colors.black,
//         //   ),
//         // ),
//         title: Text(
//           AppLocalizations.of(context)!.pincodeSearch,
//           // InputDecoration(
//           //     hintText: "search pincode....",
//           //     contentPadding: EdgeInsets.all(5.0),
//           //     enabledBorder: OutlineInputBorder(
//           //         borderSide: BorderSide(color: MyTheme.accent_color)),
//           //     border: OutlineInputBorder(
//           //         borderSide: BorderSide(color: MyTheme.accent_color)),
//           //     focusedBorder: OutlineInputBorder(
//           //         borderSide: BorderSide(color: MyTheme.accent_color))),
//         ),
//         iconTheme: IconThemeData(
//           color: Colors.black,
//         ),
//         centerTitle: true,
//         titleTextStyle: TextStyle(
//           color: Colors.black,
//           fontSize: 18,
//         ),
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(15),
//             child: TextField(
//               controller: _searchQueryController,
//               decoration: InputDecorations.buildInputDecoration_1(
//                 hintText: AppLocalizations.of(context)!.searchPincode,
//                 fillColor: MyTheme.medium_grey_50.withOpacity(0.1),
//               ),
//               autofocus: true,
//             ),
//           ),
//           Expanded(
//             child: ListView.separated(
//               padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
//               itemBuilder: (context, index) {
//                 LocationDetails locationDetails = pinCodeList[index];
//                 return InkWell(
//                   onTap: () {
//                     Navigator.pop(context, locationDetails);
//                   },
//                   child: Container(
//                     height: 40.0,
//                     alignment: AlignmentDirectional.centerStart,
//                     padding: EdgeInsets.symmetric(vertical: 5.0,horizontal: 10.0),
//                     child: Text(
//                       "${locationDetails.city}, ${locationDetails.district?.capitalize()}, ${locationDetails.state?.capitalize()} - ${locationDetails.pincode}",
//                       style: TextStyle(color: Colors.black54, fontSize: 13.0),
//                     ),
//                   ),
//                 );
//               },
//               separatorBuilder: (context, index) {
//                 return Container(
//                   height: 0.5,
//                   color: Colors.grey.shade200,
//                   margin: EdgeInsets.symmetric(vertical: 5.0),
//                 );
//               },
//               itemCount: pinCodeList.length,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void searchPinCodes({String? search}) async {
//     // Ensure the argument `search` is not null
//     String searchTerm = search ?? "";
//
//     // Fetch the search result
//     SearchLocationMaster? searchLocationMaster =
//     await ProductRepository().searchPincodes(pincode: searchTerm);
//
//     // Check if the result is not null and contains data
//     if (searchLocationMaster != null && searchLocationMaster.data != null) {
//       // Convert the nullable list to a non-nullable list
//       Iterable<LocationDetails> locationList = searchLocationMaster.data!;
//
//       // Add the locations to the pinCodeList
//       pinCodeList.addAll(locationList);
//     }
//
//     setState(() {});
//   }
//
//
// // void searchPinCodes({String search}) async {
//   //   // showProgressDialog();
//   //   pinCodeList.clear();
//   //   SearchLocationMaster searchLocationMaster =
//   //       await ProductRepository().searchPincodes(pincode: search);
//   //   if (searchLocationMaster != null) {
//   //     pinCodeList.addAll(searchLocationMaster.data);
//   //   }
//   //   setState(() {});
//   //   // hideProgressDialog();
//   // }
// }
