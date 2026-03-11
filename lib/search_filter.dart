// Widget buildHomeMenuRow1(BuildContext context) {
//   return Row(
//     children: [
//       Flexible(
//         flex: 1,
//         fit: FlexFit.tight,
//         child: GestureDetector(
//           onTap: () {
//             Navigator.push(context, MaterialPageRoute(builder: (context) {
//               return TodaysDealProducts();
//             }));
//           },
//           child: Container(
//             height: 90,
//             decoration: BoxDecorations.buildBoxDecoration_1(),
//             child: Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Container(
//                       height: 20,
//                       width: 20,
//                       child: Image.asset("assets/todays_deal.png")),
//                 ),
//                 Text(AppLocalizations.of(context)!.home_screen_todays_deal,
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                         color: Color.fromRGBO(132, 132, 132, 1),
//                         fontWeight: FontWeight.w300)),
//               ],
//             ),
//           ),
//         ),
//       ),
//       SizedBox(width: 14.0),
//       Flexible(
//         flex: 1,
//         fit: FlexFit.tight,
//         child: GestureDetector(
//           onTap: () {
//             Navigator.push(context, MaterialPageRoute(builder: (context) {
//               return FlashDealList();
//             }));
//           },
//           child: Container(
//             height: 90,
//             decoration: BoxDecorations.buildBoxDecoration_1(),
//             child: Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Container(
//                       height: 20,
//                       width: 20,
//                       child: Image.asset("assets/flash_deal.png")),
//                 ),
//                 Text(
//                   AppLocalizations.of(context)!.home_screen_flash_deal,
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                       color: Color.fromRGBO(132, 132, 132, 1),
//                       fontWeight: FontWeight.w300),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       )
//     ],
//   );
// }
//
// Widget buildHomeMenuRow2(BuildContext context) {
//   return Row(
//     children: [
//       Flexible(
//         flex: 1,
//         fit: FlexFit.tight,
//         child: GestureDetector(
//           onTap: () {
//             Navigator.push(context, MaterialPageRoute(builder: (context) {
//               return CategoryList(
//                 is_top_category: true,
//               );
//             }));
//           },
//           child: Container(
//             height: 90,
//             width: MediaQuery.of(context).size.width / 3 - 4,
//             decoration: BoxDecorations.buildBoxDecoration_1(),
//             child: Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Container(
//                       height: 20,
//                       width: 20,
//                       child: Image.asset("assets/top_categories.png")),
//                 ),
//                 Text(
//                   AppLocalizations.of(context)!.home_screen_top_categories,
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                       color: Color.fromRGBO(132, 132, 132, 1),
//                       fontWeight: FontWeight.w300),
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//       SizedBox(
//         width: 14.0,
//       ),
//       Flexible(
//         flex: 1,
//         fit: FlexFit.tight,
//         child: GestureDetector(
//           onTap: () {
//             Navigator.push(context, MaterialPageRoute(builder: (context) {
//               return Filter(
//                 selected_filter: "brands",
//               );
//             }));
//           },
//           child: Container(
//             height: 90,
//             width: MediaQuery.of(context).size.width / 3 - 4,
//             decoration: BoxDecorations.buildBoxDecoration_1(),
//             child: Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Container(
//                       height: 20,
//                       width: 20,
//                       child: Image.asset("assets/brands.png")),
//                 ),
//                 Text(AppLocalizations.of(context)!.home_screen_brands,
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                         color: Color.fromRGBO(132, 132, 132, 1),
//                         fontWeight: FontWeight.w300)),
//               ],
//             ),
//           ),
//         ),
//       ),
//       SizedBox(
//         width: 14.0,
//       ),
//       Flexible(
//         flex: 1,
//         fit: FlexFit.tight,
//         child: GestureDetector(
//           onTap: () {
//             Navigator.push(context, MaterialPageRoute(builder: (context) {
//               return TopSellingProducts();
//             }));
//           },
//           child: Container(
//             height: 90,
//             width: MediaQuery.of(context).size.width / 3 - 4,
//             decoration: BoxDecorations.buildBoxDecoration_1(),
//             child: Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Container(
//                       height: 20,
//                       width: 20,
//                       child: Image.asset("assets/top_sellers.png")),
//                 ),
//                 Text(AppLocalizations.of(context)!.home_screen_top_sellers,
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                         color: Color.fromRGBO(132, 132, 132, 1),
//                         fontWeight: FontWeight.w300)),
//               ],
//             ),
//           ),
//         ),
//       ),
//     ],
//   );
// }

// Container buildProductLoadingContainer() {
//   return Container(
//     height: _totalAllProductData != _allProductList.length ? 36 : 0,
//     width: double.infinity,
//     color: Colors.white,
//     child: Center(
//       child: Text(_totalAllProductData == _allProductList.length
//           ? AppLocalizations.of(context)!.common_no_more_products
//           : AppLocalizations.of(context)!.common_loading_more_products),
//     ),
//   );
// }

// class SendInquiryWidget extends StatefulWidget {
//   final String? pincode;
//   final String? cityName, address;
//
//   SendInquiryWidget({this.pincode, this.cityName, this.address});
//
//   @override
//   _SendInquiryWidgetState createState() => _SendInquiryWidgetState();
// }
//
// class _SendInquiryWidgetState extends State<SendInquiryWidget> {
//   bool isSearchApiLoading = false;
//   TextEditingController _searchProductController = TextEditingController();
//
//   TextEditingController _nameController = TextEditingController();
//   TextEditingController _contactController = TextEditingController();
//   TextEditingController _addressController = TextEditingController();
//
//   List<LocationDetails> pinCodeList = [];
//   late int selectedProdId = 0;
//   late String subCategoryId = "";
//   late int selectedLocationId = 0;
//   String selectedCategoryName = "";
//   late LocationDetails selectedLocationDetails;
//   double space = 10.0;
//   List<SearchInquirySuggestionResponse> searchedList = [];
//   late double inquiryLat, inquiryLong;
//
//   @override
//   void initState() {
//     super.initState();
//     if (widget.pincode != null &&
//         widget.cityName != null &&
//         widget.cityName!.isNotEmpty &&
//         widget.pincode!.isNotEmpty) {
//       _addressController.text =
//           "${widget.cityName ?? ""},${widget.pincode ?? ""}";
//       print("Its not null");
//     } else {
//       print("Its null");
//       _addressController.text = widget.address ?? '';
//     }
//
//     // Set default name and contact if user is logged in
//     if (is_logged_in.$) {
//       _nameController.text = user_name.$;
//       _contactController.text = user_phone.$;
//     }
//
//     // Event listeners for location and current location changes
//     eventBus.on<LocationChangeEvent>().listen((event) {
//       if (event.locationId != null) {
//         // selectedLocationId = int.parse(event.locationId);
//       } else {
//         if (event.pincode != null && event.pincode.isNotEmpty) {
//           searchPinCodes(search: event.pincode);
//         }
//       }
//       if (event.pincode != null &&
//           event.city != null &&
//           event.city.isNotEmpty &&
//           event.pincode.isNotEmpty) {
//         _addressController.text = "${event.city ?? ""},${event.pincode ?? ""}";
//       }
//     });
//
//     eventBus.on<OnGetCurrentLocation>().listen((event) {
//       if (event.inquiryLat != null && event.inquiryLong != null) {
//         inquiryLat = event.inquiryLat;
//         inquiryLong = event.inquiryLong;
//       }
//     });
//   }
//
//   Future<List<SearchInquirySuggestionResponse>> getProductByName(
//       String value) async {
//     setState(() {
//       isSearchApiLoading = true;
//     });
//     searchedList.clear();
//     List<SearchInquirySuggestionResponse> productResponse =
//         await SearchRepository().searchSubcategory(keyword: value);
//     setState(() {
//       searchedList.addAll(productResponse);
//       isSearchApiLoading = false;
//     });
//
//     return searchedList;
//   }
//
//   Future<List<LocationDetails>> searchPinCodes({required String search}) async {
//     String pincode = "";
//     try {
//       pincode = search.replaceAll(RegExp(r'[^0-9]'), '');
//       if (pincode.isNotEmpty && pincode.length > 2) {
//         print("Here " + pincode);
//         search = pincode;
//       }
//     } on Exception catch (e) {
//       // Handle exception if needed
//     }
//
//     SearchLocationMaster? searchLocationMaster =
//         await ProductRepository().searchPincodes(pincode: search);
//     if (searchLocationMaster != null) {
//       if (searchLocationMaster.data != null &&
//           (searchLocationMaster.data?.length ?? 0) > 0) {
//         selectedLocationId = searchLocationMaster.data?.first.id ?? 0;
//       }
//       return searchLocationMaster.data ?? [];
//     } else {
//       return [];
//     }
//   }
//
//   Future<void> displayPrediction(gmw.Prediction p) async {
//     showProgressDialog();
//     gmw.GoogleMapsPlaces _places = gmw.GoogleMapsPlaces(
//       apiKey: AppConfig.googleApiKey,
//       apiHeaders: await const GoogleApiHeaders().getHeaders(),
//     );
//     gmw.PlacesDetailsResponse detail =
//         await _places.getDetailsByPlaceId(p.placeId ?? '');
//     inquiryLat = detail.result.geometry!.location.lat;
//     inquiryLong = detail.result.geometry!.location.lng;
//     _addressController.text = detail.result.formattedAddress ?? '';
//     detail.result.addressComponents.forEach((element) {
//       if (element.types.first == "locality") {
//         userCity = element.longName;
//       }
//       if (element.types.first == "administrative_area_level_3") {
//         userDistrict = element.longName;
//       }
//       if (element.types.first == "administrative_area_level_1") {
//         userState = element.longName;
//       }
//       if (element.types.first == "postal_code") {
//         userPinCode = element.longName;
//       }
//     });
//
//     setState(() {});
//
//     hideProgressDialog();
//
//     setState(() {});
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(10.0),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10.0),
//         border: Border.all(width: 1.0, color: Colors.black54),
//       ),
//       margin: EdgeInsets.symmetric(horizontal: 15.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Text(
//                 "Hi  ",
//                 style: TextStyle(
//                   color: MyTheme.accent_color,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                 ),
//               ),
//               Text(
//                 "${_nameController.text}",
//                 style: TextStyle(
//                   color: Colors.black,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(
//             height: 10,
//           ),
//           Center(
//             child: Text(
//               AppLocalizations.of(context)!.tellUsWhatYouWant.toUpperCase(),
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 // decoration: TextDecoration.underline,
//                 color: MyTheme.accent_color,
//                 fontWeight: FontWeight.bold,
//                 fontSize: 20.0,
//               ),
//             ),
//           ),
//           Center(
//             child: Text(
//               "We'll provide the solution!",
//               style: TextStyle(
//                 color: Colors.black,
//                 fontWeight: FontWeight.w500,
//                 fontSize: 20,
//               ),
//             ),
//           ),
//           if (access_token.$ != "") ...[
//             // Row(
//             //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             //   children: [
//             //     // Text(
//             //     //   "Hi",
//             //     //   style: TextStyle(
//             //     //     color: MyTheme.accent_color,
//             //     //     fontWeight: FontWeight.bold,
//             //     //     fontSize: 20,
//             //     //   ),
//             //     // ),
//             //     // SizedBox(
//             //     //   width: 8,
//             //     // ),
//             //     // Text(
//             //     //   "${_nameController.text},",
//             //     //   style: TextStyle(
//             //     //     color: Colors.black,
//             //     //     fontWeight: FontWeight.bold,
//             //     //     fontSize: 20,
//             //     //   ),
//             //     // ),
//             //     // Spacer(),
//             //     // Text(
//             //     //   _contactController.text.length > 3
//             //     //       ? _contactController.text.substring(3)
//             //     //       : _contactController.text,
//             //     //   style: TextStyle(color: Colors.black, fontSize: 15),
//             //     // ),
//             //   ],
//             // ),
//             SizedBox(
//               height: 8.0,
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   "Select anything here",
//                   style: TextStyle(
//                     fontSize: 12,
//                     color: MyTheme.accent_color,
//                   ),
//                 ),
//                 Text(
//                   _contactController.text.length > 3
//                       ? _contactController.text.substring(3)
//                       : _contactController.text,
//                   style: TextStyle(color: Colors.black, fontSize: 15),
//                 ),
//               ],
//             ),
//
//             Container(
//               height: 36,
//               child: Stack(
//                 children: [
//                   Container(
//                     height: 36,
//                     child: TypeAheadField<SearchInquirySuggestionResponse>(
//                       suggestionsCallback: (pattern) async {
//                         if (pattern.isNotEmpty) {
//                           List<SearchInquirySuggestionResponse> suggestions =
//                               await getProductByName(pattern);
//                           return suggestions;
//                         } else {
//                           return []; // Return an empty list if pattern is empty
//                         }
//                       },
//                       builder: (context, TextEditingController controller,
//                           FocusNode focusNode) {
//                         _searchProductController = controller;
//                         return TextField(
//                           controller: _searchProductController,
//                           focusNode: focusNode,
//                           onTap: () {
//                             _searchProductController.selection = TextSelection(
//                               baseOffset: 0,
//                               extentOffset:
//                                   _searchProductController.text.length,
//                             );
//                           },
//                           decoration:
//                               InputDecorations.buildInputDecoration_border(
//                             hintText: "Search category here...",
//                           ),
//                         );
//                       },
//                       itemBuilder: (context,
//                           SearchInquirySuggestionResponse suggestion) {
//                         return Container(
//                           padding: EdgeInsets.symmetric(
//                               vertical: 5.0, horizontal: 10.0),
//                           child: Text(
//                             "${suggestion.query}",
//                             style: TextStyle(fontSize: 14.0),
//                           ),
//                         );
//                       },
//                       onSelected: (SearchInquirySuggestionResponse suggestion) {
//                         setState(() {
//                           subCategoryId = suggestion.id.toString();
//                           _searchProductController.text =
//                               suggestion.query ?? '';
//                           selectedCategoryName = suggestion.query ?? '';
//                         });
//                         print("Subcategory selected: $subCategoryId");
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             // Row(
//             //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             //   children: [
//             //     Spacer(),
//             //     Flexible(
//             //       child: Text(
//             //         "ahmedabad${_addressController.text}",
//             //         style: TextStyle(color: Colors.black, fontSize: 15),
//             //       ),
//             //     ),
//             //     InkWell(
//             //       onTap: () {
//             //
//             //         /// check....... The location
//             //
//             //
//             //         // searchAddress();
//             //       },
//             //       child: Icon(
//             //         Icons.mode_edit_outline_outlined,
//             //         color: MyTheme.accent_color,
//             //         size: 18,
//             //       ),
//             //     ),
//             //   ],
//             // ),
//             SizedBox(
//               height: 10.0,
//             ),
//           ],
//           if (access_token.$ == "") ...[
//             Container(
//               height: 36,
//               margin: EdgeInsets.only(bottom: space),
//               child: Stack(
//                 children: [
//                   Container(
//                     height: 36,
//                     child: TypeAheadField<SearchInquirySuggestionResponse>(
//                       suggestionsCallback: (pattern) async {
//                         if (pattern.isNotEmpty) {
//                           List<SearchInquirySuggestionResponse> suggestions =
//                               await getProductByName(pattern);
//                           return suggestions;
//                         } else {
//                           return []; // Return an empty list if pattern is empty
//                         }
//                       },
//                       builder: (context, TextEditingController controller,
//                           FocusNode focusNode) {
//                         _searchProductController = controller;
//                         return TextField(
//                           controller: _searchProductController,
//                           focusNode: focusNode,
//                           onTap: () {
//                             _searchProductController.selection = TextSelection(
//                               baseOffset: 0,
//                               extentOffset:
//                                   _searchProductController.text.length,
//                             );
//                           },
//                           decoration:
//                               InputDecorations.buildInputDecoration_border(
//                             hintText: "Search category here...",
//                           ),
//                         );
//                       },
//                       itemBuilder: (context,
//                           SearchInquirySuggestionResponse suggestion) {
//                         return Container(
//                           padding: EdgeInsets.symmetric(
//                               vertical: 5.0, horizontal: 10.0),
//                           child: Text(
//                             "${suggestion.query}",
//                             style: TextStyle(fontSize: 14.0),
//                           ),
//                         );
//                       },
//                       onSelected: (SearchInquirySuggestionResponse suggestion) {
//                         setState(() {
//                           subCategoryId = suggestion.id.toString();
//                           _searchProductController.text =
//                               suggestion.query ?? '';
//                           selectedCategoryName = suggestion.query ?? '';
//                         });
//                         print("Subcategory selected: $subCategoryId");
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             Padding(
//               padding: EdgeInsets.only(bottom: space),
//               child: Container(
//                 height: 36,
//                 child: TextField(
//                   controller: _nameController,
//                   autofocus: false,
//                   enabled: true,
//                   decoration: InputDecorations.buildInputDecoration_border(
//                       hintText: "User name", borderColor: MyTheme.accent_color),
//                   style: InputDecorations.textstyle(),
//                 ),
//               ),
//             ),
//             Padding(
//               padding: EdgeInsets.only(bottom: space),
//               child: Container(
//                 height: 36,
//                 child: TextField(
//                   controller: _contactController,
//                   autofocus: false,
//                   enabled: true,
//                   maxLength: 10,
//                   keyboardType: TextInputType.phone,
//                   decoration: InputDecorations.buildInputDecoration_border(
//                       hintText: "User contact number",
//                       borderColor: MyTheme.accent_color),
//                   style: InputDecorations.textstyle(),
//                 ),
//               ),
//             ),
//             Padding(
//               padding: EdgeInsets.only(bottom: space),
//               child: Container(
//                 height: 36,
//                 child: TextField(
//                   onTap: () {
//                     // searchAddress();
//                   },
//                   decoration: InputDecorations.buildInputDecoration_2border(
//                     hintText: "Address",
//                     borderColor: MyTheme.accent_color,
//                     icon: Icons.mode_edit_outline_outlined,
//                     iconColor: MyTheme.accent_color,
//                     onTap: () {
//                       //searchAddress();
//                     },
//                   ),
//                   textInputAction: TextInputAction.done,
//                   controller: _addressController,
//                   style: InputDecorations.textstyle(),
//                   showCursor: false,
//                 ),
//               ),
//             ),
//           ],
//           Container(
//             height: 45,
//             width: MediaQuery.of(context).size.width,
//             decoration: BoxDecoration(
//               border: Border.all(color: MyTheme.textfield_grey, width: 1),
//               borderRadius: const BorderRadius.all(Radius.circular(12.0)),
//             ),
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: MyTheme.accent_color,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: const BorderRadius.all(
//                     Radius.circular(6.0),
//                   ),
//                 ),
//               ),
//               child: Text(
//                 AppLocalizations.of(context)!.send_inquiry_screen_title,
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 13,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               onPressed: () {
//                 if (dataValid()) {
//                   sendInquiryApi();
//                 }
//               },
//             ),
//           ),
//           SizedBox(
//             height: 10.0,
//           ),
//         ],
//       ),
//     );
//   }
//
//   void sendInquiryApi() {
//     showProgressDialog();
//     InquiryRepository().sendInquiryApi(
//       buyerId: user_id.$.toString(),
//       contact: int.parse(_contactController.text.trim()),
//       userCity: userCity,
//       userDistrict: userDistrict,
//       fullAddress: fullAddress.$,
//       userState: userState,
//       lat: lat.$,
//       long: long.$,
//       name: _nameController.text.trim(),
//       email: user_email.$ != null ? user_email.$ : null,
//       prodId: selectedProdId,
//       subCategoryId: subCategoryId,
//       productName: selectedCategoryName,
//       onFailed: () {
//         hideProgressDialog();
//       },
//       onSuccess: () {
//         hideProgressDialog();
//       },
//     );
//   }
//
//   bool dataValid() {
//     if (subCategoryId.isEmpty) {
//       print("Please select subcategory");
//       ToastComponent.showDialog("Please select subcategory");
//       return false;
//     } else if (_nameController.text.isEmpty) {
//       ToastComponent.showDialog(
//           AppLocalizations.of(context)!.send_inquiry_pl_enter_name);
//       return false;
//     } else if (_contactController.text.isEmpty) {
//       ToastComponent.showDialog(
//           AppLocalizations.of(context)!.send_inquiry_pl_enter_contact);
//       return false;
//     }
//     //  else if (_addressController.text.isEmpty) {
//     //   print("_addressController.text :---- ${_addressController.text}");
//     //   ToastComponent.showDialog(
//     //       AppLocalizations.of(context)!.send_inquiry_pl_select_location);
//     //   return false;
//     // }
//     else {
//       return true;
//     }
//   }
// }








// Center(
// child:
// SingleChildScrollView(
// scrollDirection:
// Axis.horizontal,
// child: Row(
// crossAxisAlignment:
// CrossAxisAlignment
//     .start,
// mainAxisAlignment:
// MainAxisAlignment
//     .spaceBetween,
// children: [
// Column(
// children: [
// GestureDetector(
// onTap:
// () {
// sendInquiryApi(
// subCategoryId: "1603",
// selectedCategoryName: "Event management");
// Navigator.push(context,
// MaterialPageRoute(builder: (context) {
// return Filter(searchText: "Event management");
// }));
// },
// child:
// Container(
// height:
// 75,
// width:
// 75,
// decoration: BoxDecoration(
// color: Colors.grey[200],
// border: Border.all(width: 1.0, color: MyTheme.medium_grey),
// borderRadius: BorderRadius.circular(20)),
// child:
// Padding(
// padding: const EdgeInsets.all(12.0),
// child: Image.asset(
// 'assets/Events.png',
// ),
// ),
// ),
// ),
// Padding(
// padding: const EdgeInsets
//     .only(
// top: 5),
// child:
// Container(
// width:
// 85,
// child: Text("Event management",
// overflow: TextOverflow.ellipsis,
// maxLines: 2,
// textAlign: TextAlign.center,
// style: TextStyle(fontWeight: FontWeight.w500, height: 1.2, fontSize: 12)),
// ),
// )
// ],
// ),
// SizedBox(
// width: 3,
// ),
// Column(
// children: [
// GestureDetector(
// onTap:
// () {
// sendInquiryApi(
// subCategoryId: "1952",
// selectedCategoryName: "Furniture");
// Navigator.push(context,
// MaterialPageRoute(builder: (context) {
// return Filter(searchText: "Furniture");
// }));
// },
// child:
// Container(
// height:
// 75,
// width:
// 75,
// decoration: BoxDecoration(
// color: Colors.grey[200],
// border: Border.all(width: 1.0, color: MyTheme.medium_grey),
// borderRadius: BorderRadius.circular(20)),
// child:
// Padding(
// padding: const EdgeInsets.all(12.0),
// child: Image.asset(
// 'assets/furniture.png',
// ),
// ),
// ),
// ),
// Padding(
// padding: const EdgeInsets
//     .only(
// top: 5),
// child:
// Container(
// width:
// 85,
// child: Text("Furniture",
// textAlign: TextAlign.center,
// overflow: TextOverflow.ellipsis,
// maxLines: 2,
// style: TextStyle(fontWeight: FontWeight.w500, height: 1.2, fontSize: 12)),
// ),
// )
// ],
// ),
// SizedBox(
// width: 3,
// ),
// Column(
// children: [
// GestureDetector(
// onTap:
// () {
// sendInquiryApi(
// subCategoryId: "5595",
// selectedCategoryName: "Fashions");
// Navigator.push(context,
// MaterialPageRoute(builder: (context) {
// return Filter(searchText: "Fashions");
// }));
// },
// child:
// Container(
// height:
// 75,
// width:
// 75,
// decoration: BoxDecoration(
// color: Colors.grey[200],
// border: Border.all(width: 1.0, color: MyTheme.medium_grey),
// borderRadius: BorderRadius.circular(20)),
// child:
// Padding(
// padding: const EdgeInsets.all(12.0),
// child: Image.asset(
// 'assets/fashions.png',
// ),
// ),
// ),
// ),
// Padding(
// padding: const EdgeInsets
//     .only(
// top: 5),
// child:
// Container(
// width:
// 85,
// child: Text("Fashions",
// textAlign: TextAlign.center,
// overflow: TextOverflow.ellipsis,
// maxLines: 2,
// style: TextStyle(fontWeight: FontWeight.w500, height: 1.2, fontSize: 12)),
// ),
// )
// ],
// ),
// SizedBox(
// width: 3,
// ),
// Column(
// children: [
// GestureDetector(
// onTap:
// () {
// sendInquiryApi(
// subCategoryId: "5596",
// selectedCategoryName: "Packers & Movers");
// Navigator.push(context,
// MaterialPageRoute(builder: (context) {
// return Filter(searchText: "Packers & Movers");
// }));
// },
// child:
// Container(
// height:
// 75,
// width:
// 75,
// decoration: BoxDecoration(
// color: Colors.grey[200],
// border: Border.all(width: 1.0, color: MyTheme.medium_grey),
// borderRadius: BorderRadius.circular(20)),
// child:
// Padding(
// padding: const EdgeInsets.all(12.0),
// child: Image.asset(
// 'assets/packers_movers.png',
// ),
// ),
// ),
// ),
// Padding(
// padding: const EdgeInsets
//     .only(
// top: 5),
// child:
// Container(
// width:
// 85,
// child: Text("Packers & Movers",
// textAlign: TextAlign.center,
// overflow: TextOverflow.ellipsis,
// maxLines: 2,
// style: TextStyle(fontWeight: FontWeight.w500, height: 1.2, fontSize: 12)),
// ),
// )
// ],
// ),
// ],
// ),
// ),
// ),
// SizedBox(
// height: 15,
// ),
// Center(
// child:
// SingleChildScrollView(
// scrollDirection:
// Axis.horizontal,
// child: Row(
// crossAxisAlignment:
// CrossAxisAlignment
//     .start,
// mainAxisAlignment:
// MainAxisAlignment
//     .spaceEvenly,
// children: [
// Column(
// children: [
// GestureDetector(
// onTap:
// () {
// sendInquiryApi(
// subCategoryId: "414",
// selectedCategoryName: "Beauty Parlor");
// Navigator.push(context,
// MaterialPageRoute(builder: (context) {
// return Filter(searchText: "Beauty Parlor");
// }));
// },
// child:
// Container(
// height:
// 75,
// width:
// 75,
// decoration: BoxDecoration(
// color: Colors.grey[200],
// border: Border.all(width: 1.0, color: MyTheme.medium_grey),
// borderRadius: BorderRadius.circular(20)),
// child:
// Padding(
// padding: const EdgeInsets.all(12.0),
// child: Image.asset(
// 'assets/Beauty.png',
// ),
// ),
// ),
// ),
// Padding(
// padding: const EdgeInsets
//     .only(
// top: 5),
// child:
// Container(
// width:
// 85,
// child: Text("Beauty Parlor",
// overflow: TextOverflow.ellipsis,
// maxLines: 2,
// textAlign: TextAlign.center,
// style: TextStyle(fontWeight: FontWeight.w500, height: 1.2, fontSize: 12)),
// ),
// )
// ],
// ),
// SizedBox(
// width: 3,
// ),
// Column(
// children: [
// GestureDetector(
// onTap:
// () {
// sendInquiryApi(
// subCategoryId: "956",
// selectedCategoryName: "Computers");
// Navigator.push(context,
// MaterialPageRoute(builder: (context) {
// return Filter(searchText: "Computers");
// }));
// },
// child:
// Container(
// height:
// 75,
// width:
// 75,
// decoration: BoxDecoration(
// color: Colors.grey[200],
// border: Border.all(width: 1.0, color: MyTheme.medium_grey),
// borderRadius: BorderRadius.circular(20)),
// child:
// Padding(
// padding: const EdgeInsets.all(12.0),
// child: Image.asset(
// 'assets/Computers.png',
// ),
// ),
// ),
// ),
// Padding(
// padding: const EdgeInsets
//     .only(
// top: 5),
// child:
// Container(
// width:
// 85,
// child: Text("Computers",
// overflow: TextOverflow.ellipsis,
// maxLines: 2,
// textAlign: TextAlign.center,
// style: TextStyle(fontWeight: FontWeight.w500, height: 1.2, fontSize: 12)),
// ),
// )
// ],
// ),
// SizedBox(
// width: 3,
// ),
// Column(
// children: [
// GestureDetector(
// onTap:
// () {
// sendInquiryApi(
// subCategoryId: "2369",
// selectedCategoryName: "Hospitals");
// Navigator.push(context,
// MaterialPageRoute(builder: (context) {
// return Filter(searchText: "Hospitals");
// }));
// },
// child:
// Container(
// height:
// 75,
// width:
// 75,
// decoration: BoxDecoration(
// color: Colors.grey[200],
// border: Border.all(width: 1.0, color: MyTheme.medium_grey),
// borderRadius: BorderRadius.circular(20)),
// child:
// Padding(
// padding: const EdgeInsets.all(12.0),
// child: Image.asset(
// 'assets/Hospitals.png',
// ),
// ),
// ),
// ),
// Padding(
// padding: const EdgeInsets
//     .only(
// top: 5),
// child:
// Container(
// width:
// 85,
// child: Text("Hospitals",
// overflow: TextOverflow.ellipsis,
// maxLines: 2,
// textAlign: TextAlign.center,
// style: TextStyle(fontWeight: FontWeight.w500, height: 1.2, fontSize: 12)),
// ),
// )
// ],
// ),
// SizedBox(
// width: 3,
// ),
// Column(
// children: [
// GestureDetector(
// onTap:
// () {
// sendInquiryApi(
// subCategoryId: "2777",
// selectedCategoryName: "Labs");
// Navigator.push(context,
// MaterialPageRoute(builder: (context) {
// return Filter(searchText: "Labs");
// }));
// },
// child:
// Container(
// height:
// 75,
// width:
// 75,
// decoration: BoxDecoration(
// color: Colors.grey[200],
// border: Border.all(width: 1.0, color: MyTheme.medium_grey),
// borderRadius: BorderRadius.circular(20)),
// child:
// Padding(
// padding: const EdgeInsets.all(12.0),
// child: Image.asset(
// 'assets/Labs.png',
// ),
// ),
// ),
// ),
// Padding(
// padding: const EdgeInsets
//     .only(
// top: 5),
// child:
// Container(
// width:
// 85,
// child: Text("Labs",
// overflow: TextOverflow.ellipsis,
// maxLines: 2,
// textAlign: TextAlign.center,
// style: TextStyle(fontWeight: FontWeight.w500, height: 1.2, fontSize: 12)),
// ),
// )
// ],
// ),
// ],
// ),
// ),
// ),
// SizedBox(
// height: 15,
// ),
// Center(
// child:
// SingleChildScrollView(
// scrollDirection:
// Axis.horizontal,
// child: Row(
// crossAxisAlignment:
// CrossAxisAlignment
//     .start,
// mainAxisAlignment:
// MainAxisAlignment
//     .spaceEvenly,
// children: [
// Column(
// children: [
// GestureDetector(
// onTap:
// () {
// sendInquiryApi(
// subCategoryId: "5146",
// selectedCategoryName: "Travels");
// Navigator.push(context,
// MaterialPageRoute(builder: (context) {
// return Filter(searchText: "Travels");
// }));
// },
// child:
// Container(
// height:
// 75,
// width:
// 75,
// decoration: BoxDecoration(
// color: Colors.grey[200],
// border: Border.all(width: 1.0, color: MyTheme.medium_grey),
// borderRadius: BorderRadius.circular(20)),
// child:
// Padding(
// padding: const EdgeInsets.all(12.0),
// child: Image.asset(
// 'assets/Travels.png',
// ),
// ),
// ),
// ),
// Padding(
// padding: const EdgeInsets
//     .only(
// top: 5),
// child:
// Container(
// width:
// 85,
// child: Text("Travels",
// overflow: TextOverflow.ellipsis,
// maxLines: 2,
// textAlign: TextAlign.center,
// style: TextStyle(fontWeight: FontWeight.w500, height: 1.2, fontSize: 12)),
// ),
// )
// ],
// ),
// SizedBox(
// width: 3,
// ),
// Column(
// children: [
// GestureDetector(
// onTap:
// () {
// sendInquiryApi(
// subCategoryId: "4510",
// selectedCategoryName: "Schools");
// Navigator.push(context,
// MaterialPageRoute(builder: (context) {
// return Filter(searchText: "Schools");
// }));
// },
// child:
// Container(
// height:
// 75,
// width:
// 75,
// decoration: BoxDecoration(
// color: Colors.grey[200],
// border: Border.all(width: 1.0, color: MyTheme.medium_grey),
// borderRadius: BorderRadius.circular(20)),
// child:
// Padding(
// padding: const EdgeInsets.all(12.0),
// child: Image.asset(
// 'assets/Schools.png',
// ),
// ),
// ),
// ),
// Padding(
// padding: const EdgeInsets
//     .only(
// top: 5),
// child:
// Container(
// width:
// 85,
// child: Text("Schools",
// overflow: TextOverflow.ellipsis,
// maxLines: 2,
// textAlign: TextAlign.center,
// style: TextStyle(fontWeight: FontWeight.w500, height: 1.2, fontSize: 12)),
// ),
// )
// ],
// ),
// SizedBox(
// width: 3,
// ),
// Column(
// children: [
// GestureDetector(
// onTap:
// () {
// sendInquiryApi(
// subCategoryId: "1067",
// selectedCategoryName: "Courier Service");
// Navigator.push(context,
// MaterialPageRoute(builder: (context) {
// return Filter(searchText: "Courier Service");
// }));
// },
// child:
// Container(
// height:
// 75,
// width:
// 75,
// decoration: BoxDecoration(
// color: Colors.grey[200],
// border: Border.all(width: 1.0, color: MyTheme.medium_grey),
// borderRadius: BorderRadius.circular(20)),
// child:
// Padding(
// padding: const EdgeInsets.all(12.0),
// child: Image.asset(
// 'assets/Courier.png',
// ),
// ),
// ),
// ),
// Padding(
// padding: const EdgeInsets
//     .only(
// top: 5),
// child:
// Container(
// width:
// 85,
// child: Text("Courier Service",
// overflow: TextOverflow.ellipsis,
// maxLines: 2,
// textAlign: TextAlign.center,
// style: TextStyle(fontWeight: FontWeight.w500, height: 1.2, fontSize: 12)),
// ),
// )
// ],
// ),
// SizedBox(
// width: 3,
// ),
// Column(
// children: [
// GestureDetector(
// onTap:
// () {
// sendInquiryApi(
// subCategoryId: "2384",
// selectedCategoryName: "PG/Hostels");
// Navigator.push(context,
// MaterialPageRoute(builder: (context) {
// return Filter(searchText: "PG/Hostels");
// }));
// },
// child:
// Container(
// height:
// 75,
// width:
// 75,
// decoration: BoxDecoration(
// color: Colors.grey[200],
// border: Border.all(width: 1.0, color: MyTheme.medium_grey),
// borderRadius: BorderRadius.circular(20)),
// child:
// Padding(
// padding: const EdgeInsets.all(12.0),
// child: Image.asset(
// 'assets/Hostels.png',
// ),
// ),
// ),
// ),
// Padding(
// padding: const EdgeInsets
//     .only(
// top: 5),
// child:
// Container(
// width:
// 85,
// child:
// Text("PG/Hostels", style: TextStyle(fontWeight: FontWeight.w500, height: 1.2, fontSize: 12)),
// ),
// )
// ],
// ),
// ],
// ),
// ),
// ),











// Center(
//   child: SingleChildScrollView(
//     scrollDirection:
//         Axis.horizontal,
//     child: Row(
//       crossAxisAlignment:
//           CrossAxisAlignment
//               .start,
//       mainAxisAlignment:
//           MainAxisAlignment
//               .spaceBetween,
//       children: [
//         Column(
//           children: [GestureDetector(
//             onTap: () {
//               sendInquiryApi(
//                   subCategoryId: "1481",
//                   selectedCategoryName:
//                   "Electrician");
//               Navigator.push(context,
//                   MaterialPageRoute(
//                       builder:
//                           (context) {
//                         return Filter(
//                             searchText:
//                             "Electrician");
//                       }));
//             },
//               child: Container(
//                 height: 85,
//                 width: 85,
//                 decoration:
//                     BoxDecoration(
//                   shape: BoxShape
//                       .circle,
//                   color: Colors
//                       .grey[200],
//                   // border: Border.all(
//                   //     width: 1.0,
//                   //     color: MyTheme
//                   //         .medium_grey),
//                 ),
//                 child: Image.asset(
//                   'assets/Electrician.png',
//                 ),
//               ),
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets
//                       .only(
//                       top: 3),
//               child: Container(
//                 width: 85,
//                 child: Text(
//                     "Electrician",
//                     textAlign:
//                         TextAlign
//                             .center,
//                     overflow:
//                         TextOverflow
//                             .ellipsis,
//                     maxLines: 2,
//                     style: TextStyle(
//                         fontWeight:
//                             FontWeight
//                                 .w500,
//                         height:
//                             1.2,
//                         fontSize:
//                             12)),
//               ),
//             )
//           ],
//         ),
//         SizedBox(
//           width: 5,
//         ),
//         Column(
//           children: [
//             GestureDetector(
//               onTap: () {
//                 sendInquiryApi(
//                     subCategoryId: "4000",
//                     selectedCategoryName:
//                     "Plumber");
//                 Navigator.push(context,
//                     MaterialPageRoute(
//                         builder:
//                             (context) {
//                           return Filter(
//                               searchText:
//                               "Plumber");
//                         }));
//               },
//               child: Container(
//                 height: 85,
//                 width: 85,
//                 decoration:
//                     BoxDecoration(
//                   shape: BoxShape
//                       .circle,
//                   color: Colors
//                       .grey[200],
//                   // border: Border.all(
//                   //     width: 1.0,
//                   //     color: MyTheme
//                   //         .medium_grey),
//                 ),
//                 child: Image.asset(
//                   'assets/Plumber.png',
//                 ),
//               ),
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets
//                       .only(
//                       top: 3),
//               child: Container(
//                 width: 85,
//                 child: Text(
//                     "Plumber",
//                     textAlign:
//                         TextAlign
//                             .center,
//                     overflow:
//                         TextOverflow
//                             .ellipsis,
//                     maxLines: 2,
//                     style: TextStyle(
//                         fontWeight:
//                             FontWeight
//                                 .w500,
//                         height:
//                             1.2,
//                         fontSize:
//                             12)),
//               ),
//             )
//           ],
//         ),
//         SizedBox(
//           width: 5,
//         ),
//         Column(
//           children: [
//             GestureDetector(
//               onTap: () {
//                 sendInquiryApi(
//                     subCategoryId: "695",
//                     selectedCategoryName:
//                     "Carpenter");
//                 Navigator.push(context,
//                     MaterialPageRoute(
//                         builder:
//                             (context) {
//                           return Filter(
//                               searchText:
//                               "Carpenter");
//                         }));
//               },
//               child: Container(
//                 height: 85,
//                 width: 85,
//                 decoration:
//                     BoxDecoration(
//                   shape: BoxShape
//                       .circle,
//                   color: Colors
//                       .grey[200],
//                   // border: Border.all(
//                   //     width: 1.0,
//                   //     color: MyTheme
//                   //         .medium_grey),
//                 ),
//                 child: Image.asset(
//                   'assets/Carpenter.png',
//                 ),
//               ),
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets
//                       .only(
//                       top: 3),
//               child: Container(
//                 width: 85,
//                 child: Text(
//                     "Carpenter",
//                     textAlign:
//                         TextAlign
//                             .center,
//                     overflow:
//                         TextOverflow
//                             .ellipsis,
//                     maxLines: 2,
//                     style: TextStyle(
//                         fontWeight:
//                             FontWeight
//                                 .w500,
//                         height:
//                             1.2,
//                         fontSize:
//                             12)),
//               ),
//             )
//           ],
//         ),
//         SizedBox(
//           width: 5,
//         ),
//         Column(
//           children: [
//             Container(
//               height: 85,
//               width: 85,
//               decoration:
//                   BoxDecoration(
//                 shape: BoxShape
//                     .circle,
//                 color: Colors
//                     .grey[200],
//                 // border: Border.all(
//                 //     width: 1.0,
//                 //     color: MyTheme
//                 //         .medium_grey),
//               ),
//               child: Image.asset(
//                 'assets/Painters.png',
//               ),
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets
//                       .only(
//                       top: 3),
//               child: Container(
//                 width: 85,
//                 child: Text(
//                     "Painter",
//                     textAlign:
//                         TextAlign
//                             .center,
//                     overflow:
//                         TextOverflow
//                             .ellipsis,
//                     maxLines: 2,
//                     style: TextStyle(
//                         fontWeight:
//                             FontWeight
//                                 .w500,
//                         height:
//                             1.2,
//                         fontSize:
//                             12)),
//               ),
//             )
//           ],
//         ),
//       ],
//     ),
//   ),
// ),
// SizedBox(
//   height: 12,
// ),
// Center(
//   child: SingleChildScrollView(
//     scrollDirection:
//         Axis.horizontal,
//     child: Row(
//       crossAxisAlignment:
//           CrossAxisAlignment
//               .start,
//       mainAxisAlignment:
//           MainAxisAlignment
//               .spaceBetween,
//       children: [
//         Column(
//           children: [
//             GestureDetector(
//               onTap: () {
//                 sendInquiryApi(
//                     subCategoryId: "3876",
//                     selectedCategoryName:
//                     "Photographer");
//                 Navigator.push(context,
//                     MaterialPageRoute(
//                         builder:
//                             (context) {
//                           return Filter(
//                               searchText:
//                               "Photographer");
//                         }));
//               },
//               child: Container(
//                 height: 85,
//                 width: 85,
//                 decoration:
//                     BoxDecoration(
//                   shape: BoxShape
//                       .circle,
//                   color: Colors
//                       .grey[200],
//                   // border: Border.all(
//                   //     width: 1.0,
//                   //     color: MyTheme
//                   //         .medium_grey),
//                 ),
//                 child: Image.asset(
//                   'assets/Photographer.png',
//                 ),
//               ),
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets
//                       .only(
//                       top: 3),
//               child: GestureDetector(
//                   onTap: () {
//                   sendInquiryApi(
//                       subCategoryId: "3876",
//                       selectedCategoryName:
//                       "Photographer");
//                   Navigator.push(context,
//                       MaterialPageRoute(
//                           builder:
//                               (context) {
//                             return Filter(
//                                 searchText:
//                                 "Photographer");
//                           }));
//                 },
//                 child: Container(
//                   width: 85,
//                   child: Text(
//                       "Photographer",
//                       textAlign:
//                           TextAlign
//                               .center,
//                       overflow:
//                           TextOverflow
//                               .ellipsis,
//                       maxLines: 2,
//                       style: TextStyle(
//                           fontWeight:
//                               FontWeight
//                                   .w500,
//                           height:
//                               1.2,
//                           fontSize:
//                               12)),
//                 ),
//               ),
//             )
//           ],
//         ),
//         SizedBox(
//           width: 5,
//         ),
//         Column(
//           children: [
//             GestureDetector(
//               onTap: () {
//                 sendInquiryApi(
//                     subCategoryId: "5597",
//                     selectedCategoryName:
//                     "Driver");
//                 Navigator.push(context,
//                     MaterialPageRoute(
//                         builder:
//                             (context) {
//                           return Filter(
//                               searchText:
//                               "Driver");
//                         }));
//               },
//               child: Container(
//                 height: 85,
//                 width: 85,
//                 decoration:
//                     BoxDecoration(
//                   shape: BoxShape
//                       .circle,
//                   color: Colors
//                       .grey[200],
//                   // border: Border.all(
//                   //     width: 1.0,
//                   //     color: MyTheme
//                   //         .medium_grey),
//                 ),
//                 child: Image.asset(
//                   'assets/Driver.png',
//                 ),
//               ),
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets
//                       .only(
//                       top: 3),
//               child: Container(
//                 width: 85,
//                 child: Text(
//                     "Driver",
//                     textAlign:
//                         TextAlign
//                             .center,
//                     overflow:
//                         TextOverflow
//                             .ellipsis,
//                     maxLines: 2,
//                     style: TextStyle(
//                         fontWeight:
//                             FontWeight
//                                 .w500,
//                         height:
//                             1.2,
//                         fontSize:
//                             12)),
//               ),
//             )
//           ],
//         ),
//         SizedBox(
//           width: 5,
//         ),
//         Column(
//           children: [
//             GestureDetector(
//               onTap: () {
//                 sendInquiryApi(
//                     subCategoryId: "5598",
//                     selectedCategoryName:
//                     "AC Technician");
//                 Navigator.push(context,
//                     MaterialPageRoute(
//                         builder:
//                             (context) {
//                           return Filter(
//                               searchText:
//                               "AC Technician");
//                         }));
//               },
//               child: Container(
//                 height: 85,
//                 width: 85,
//                 decoration:
//                     BoxDecoration(
//                   shape: BoxShape
//                       .circle,
//                   color: Colors
//                       .grey[200],
//                   // border: Border.all(
//                   //     width: 1.0,
//                   //     color: MyTheme
//                   //         .medium_grey),
//                 ),
//                 child: Image.asset(
//                   'assets/AC_Service.png',
//                 ),
//               ),
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets
//                       .only(
//                       top: 3),
//               child: Container(
//                 width: 85,
//                 child: Text(
//                     "AC Technician",
//                     textAlign:
//                         TextAlign
//                             .center,
//                     overflow:
//                         TextOverflow
//                             .ellipsis,
//                     maxLines: 2,
//                     style: TextStyle(
//                         fontWeight:
//                             FontWeight
//                                 .w500,
//                         height:
//                             1.2,
//                         fontSize:
//                             12)),
//               ),
//             )
//           ],
//         ),
//         SizedBox(
//           width: 5,
//         ),
//         Column(
//           children: [
//             GestureDetector(
//               onTap: () {
//                 sendInquiryApi(
//                     subCategoryId: "5599",
//                     selectedCategoryName:
//                     "Freelancer");
//                 Navigator.push(context,
//                     MaterialPageRoute(
//                         builder:
//                             (context) {
//                           return Filter(
//                               searchText:
//                               "Freelancer");
//                         }));
//               },
//               child: Container(
//                 height: 85,
//                 width: 85,
//                 decoration:
//                     BoxDecoration(
//                   shape: BoxShape
//                       .circle,
//                   color: Colors
//                       .grey[200],
//                   // border: Border.all(
//                   //     width: 1.0,
//                   //     color: MyTheme
//                   //         .medium_grey),
//                 ),
//                 child: Image.asset(
//                   'assets/Freelancer.png',
//                 ),
//               ),
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets
//                       .only(
//                       top: 3),
//               child: Container(
//                 width: 85,
//                 child: Text(
//                     "Freelancer",
//                     textAlign:
//                         TextAlign
//                             .center,
//                     overflow:
//                         TextOverflow
//                             .ellipsis,
//                     maxLines: 2,
//                     style: TextStyle(
//                         fontWeight:
//                             FontWeight
//                                 .w500,
//                         height:
//                             1.2,
//                         fontSize:
//                             12)),
//               ),
//             )
//           ],
//         ),
//       ],
//     ),
//   ),
// ),
// SizedBox(
//   height: 12,
// ),
// Center(
//   child: SingleChildScrollView(
//     scrollDirection:
//         Axis.horizontal,
//     child: Row(
//       crossAxisAlignment:
//           CrossAxisAlignment
//               .start,
//       mainAxisAlignment:
//           MainAxisAlignment
//               .spaceBetween,
//       children: [
//         Column(
//           children: [
//             GestureDetector(
//               onTap: () {
//                 sendInquiryApi(
//                     subCategoryId: "5601",
//                     selectedCategoryName:
//                     "Construction Labor");
//                 Navigator.push(context,
//                     MaterialPageRoute(
//                         builder:
//                             (context) {
//                           return Filter(
//                               searchText:
//                               "Construction Labor");
//                         }));
//               },
//               child: Container(
//                 height: 85,
//                 width: 85,
//                 decoration:
//                     BoxDecoration(
//                   shape: BoxShape
//                       .circle,
//                   color: Colors
//                       .grey[200],
//                   // border: Border.all(
//                   //     width: 1.0,
//                   //     color: MyTheme
//                   //         .medium_grey),
//                 ),
//                 child: Image.asset(
//                   'assets/Construction_Labour.png',
//                 ),
//               ),
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets
//                       .only(
//                       top: 3),
//               child: Container(
//                 width: 85,
//                 child: Text(
//                     "Construction Labor",
//                     textAlign:
//                         TextAlign
//                             .center,
//                     overflow:
//                         TextOverflow
//                             .ellipsis,
//                     maxLines: 2,
//                     style: TextStyle(
//                         fontWeight:
//                             FontWeight
//                                 .w500,
//                         height:
//                             1.2,
//                         fontSize:
//                             12)),
//               ),
//             )
//           ],
//         ),
//         SizedBox(
//           width: 5,
//         ),
//         Column(
//           children: [
//             GestureDetector(
//               onTap: () {
//                 sendInquiryApi(
//                     subCategoryId: "1293",
//                     selectedCategoryName:
//                     "Doctor");
//                 Navigator.push(context,
//                     MaterialPageRoute(
//                         builder:
//                             (context) {
//                           return Filter(
//                               searchText:
//                               "Doctor");
//                         }));
//               },
//               child: Container(
//                 height: 85,
//                 width: 85,
//                 decoration:
//                     BoxDecoration(
//                   shape: BoxShape
//                       .circle,
//                   color: Colors
//                       .grey[200],
//                   // border: Border.all(
//                   //     width: 1.0,
//                   //     color: MyTheme
//                   //         .medium_grey),
//                 ),
//                 child: Image.asset(
//                   'assets/Doctors.png',
//                 ),
//               ),
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets
//                       .only(
//                       top: 3),
//               child: Container(
//                 width: 85,
//                 child: Text(
//                     "Doctor",
//                     textAlign:
//                         TextAlign
//                             .center,
//                     overflow:
//                         TextOverflow
//                             .ellipsis,
//                     maxLines: 2,
//                     style: TextStyle(
//                         fontWeight:
//                             FontWeight
//                                 .w500,
//                         height:
//                             1.2,
//                         fontSize:
//                             12)),
//               ),
//             )
//           ],
//         ),
//         SizedBox(
//           width: 5,
//         ),
//         Column(
//           children: [
//             GestureDetector(
//               onTap: () {
//                 sendInquiryApi(
//                     subCategoryId: "5600",
//                     selectedCategoryName:
//                     "Delivery Boy");
//                 Navigator.push(context,
//                     MaterialPageRoute(
//                         builder:
//                             (context) {
//                           return Filter(
//                               searchText:
//                               "Delivery Boy");
//                         }));
//               },
//               child: Container(
//                 height: 85,
//                 width: 85,
//                 decoration:
//                     BoxDecoration(
//                   shape: BoxShape
//                       .circle,
//                   color: Colors
//                       .grey[200],
//                   // border: Border.all(
//                   //     width: 1.0,
//                   //     color: MyTheme
//                   //         .medium_grey),
//                 ),
//                 child: Image.asset(
//                   'assets/Delivery_Boys.png',
//                 ),
//               ),
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets
//                       .only(
//                       top: 3),
//               child: Container(
//                 width: 85,
//                 child: Text(
//                     "Delivery Boy",
//                     textAlign:
//                         TextAlign
//                             .center,
//                     overflow:
//                         TextOverflow
//                             .ellipsis,
//                     maxLines: 2,
//                     style: TextStyle(
//                         fontWeight:
//                             FontWeight
//                                 .w500,
//                         height:
//                             1.2,
//                         fontSize:
//                             12)),
//               ),
//             )
//           ],
//         ),
//         SizedBox(
//           width: 5,
//         ),
//         Column(
//           children: [
//             GestureDetector(
//               onTap: () {
//                 sendInquiryApi(
//                     subCategoryId: "4293",
//                     selectedCategoryName:
//                     "Real Estate Agent");
//                 Navigator.push(context,
//                     MaterialPageRoute(
//                         builder:
//                             (context) {
//                           return Filter(
//                               searchText:
//                               "Real Estate Agent");
//                         }));
//               },
//               child: Container(
//                 height: 85,
//                 width: 85,
//                 decoration:
//                     BoxDecoration(
//                   shape: BoxShape
//                       .circle,
//                   color: Colors
//                       .grey[200],
//                   // border: Border.all(
//                   //     width: 1.0,
//                   //     color: MyTheme
//                   //         .medium_grey),
//                 ),
//                 child: Image.asset(
//                   'assets/Real_Estate_Agent.png',
//                 ),
//               ),
//             ),
//             Padding(
//               padding:
//                   const EdgeInsets
//                       .only(
//                       top: 3),
//               child: Container(
//                 width: 85,
//                 child: Text(
//                     "Real Estate Agent",
//                     textAlign:
//                         TextAlign
//                             .center,
//                     overflow:
//                         TextOverflow
//                             .ellipsis,
//                     maxLines: 2,
//                     style: TextStyle(
//                         fontWeight:
//                             FontWeight
//                                 .w500,
//                         height:
//                             1.2,
//                         fontSize:
//                             12)),
//               ),
//             )
//           ],
//         ),
//       ],
//     ),
//   ),
// ),















// Expanded(
//   child: Container(
//     child: Padding(
//       padding: MediaQuery.of(context).viewPadding.top > 30
//           ? const EdgeInsets.symmetric(
//               vertical: 36.0, horizontal: 0.0)
//           : const EdgeInsets.symmetric(
//               vertical: 14.0, horizontal: 0.0),
//       child: TypeAheadField<dynamic>(
//         suggestionsCallback: (pattern) async {
//           if (pattern.isEmpty || pattern.length < 1) {
//             return []; // Return an empty list if the input is empty or less than the minimum characters required.
//           }
//           return await SearchRepository()
//               .getSearchSuggestionListResponse(
//             query_key: pattern,
//             type: option_key,
//           );
//         },
//         loadingBuilder: (context) {
//           return Container(
//             height: 50,
//             child: Center(
//               child:
//                   CircularProgressIndicator(), // Display a progress indicator while loading
//             ),
//           );
//         },
//         itemBuilder: (context, suggestion) {
//           if (suggestion is Shop) {
//             return buildShopItem(
//               logo: suggestion.logo ?? '',
//               name: suggestion.query ?? '',
//               address: suggestion.address ?? '',
//             );
//           } else if (suggestion is Category) {
//             return buildCategorySuggestionItem(
//               text: suggestion.query ?? '',
//             );
//           } else if (suggestion is ProductSearch) {
//             return buildProductItem(
//               image: suggestion.image ?? '',
//               name: suggestion.query ?? '',
//               price: suggestion.price ?? '',
//             );
//           } else if (suggestion is PopularSuggestion) {
//             return buildPopularSuggestionItem(
//               suggestion.query ?? '',
//             );
//           } else {
//             return SizedBox(); // or a placeholder if needed
//           }
//         },
//         emptyBuilder: (context) {
//           return Container(
//             height: 50,
//             child: Center(
//               child: Text(
//                 AppLocalizations.of(context)!
//                     .filter_screen_no_suggestion_available,
//                 style: TextStyle(color: MyTheme.medium_grey),
//               ),
//             ),
//           );
//         },
//         onSelected: (suggestion) async {
//           try {
//             if (suggestion is Shop) {
//               log("Selected suggestion is a Shop");
//
//               final shopDetails =
//                   await ProductRepository().getSearchDetails(
//                 type: "Shop",
//                 shopId: suggestion.id,
//               ) as GetShopSearchDetails;
//
//               setState(() {
//                 _selectedShop = shopDetails.shop?.first;
//                 _selectedProduct = null;
//               });
//
//               sendInquiryApi(
//                 sellerId: suggestion.sellerId,
//                 subCategoryIdList: suggestion.subCategoryIdList,
//               );
//             } else if (suggestion is Category) {
//               log("Selected suggestion is a Category");
//
//               final shopDetails =
//                   await ProductRepository().getSearchDetails(
//                 type: "Shop",
//                 shopId: suggestion.id,
//               ) as GetShopSearchDetails;
//
//               setState(() {
//                 _selectedShop = shopDetails.shop?.first;
//                 _selectedProduct = null;
//               });
//
//               _searchController.text = suggestion.query ?? '';
//               _selectedCategories.clear();
//               _selectedCategories.add(suggestion.id);
//
//               sendInquiryApi(
//                 subCategoryIdList: suggestion.id != null
//                     ? [suggestion.id.toString()]
//                     : [],
//                 query: suggestion.query ?? '',
//               );
//             } else if (suggestion is ProductSearch) {
//               log("Selected suggestion is a ProductSearch");
//
//               final productDetails =
//                   await ProductRepository().getSearchDetails(
//                 type: "Product",
//                 productId: suggestion.productId,
//               ) as GetProductSearchDetails;
//
//               setState(() {
//                 _selectedShop = null;
//                 _selectedProduct = productDetails.product?.first;
//               });
//
//               _searchController.text = suggestion.query ?? '';
//
//               sendInquiryApi(
//                 sellerId: suggestion.sellerId ?? 0,
//                 subCategoryIdList: suggestion.subCategoryId != null
//                     ? [suggestion.subCategoryId.toString()]
//                     : [],
//                 product_id: suggestion.productId,
//                 query: suggestion.query ?? '',
//               );
//             } else if (suggestion is PopularSuggestion) {
//               log("Selected suggestion is a PopularSuggestion");
//
//               _searchController.text = suggestion.query ?? '';
//             } else {
//               log("Selected suggestion is of unknown type");
//               return;
//             }
//
//             setState(() {
//               _searchController.text = suggestion.query ?? '';
//               _selectedProduct = suggestion;
//               _searchKey = _searchController.text.toString();
//               _onSearchSubmit();
//             });
//           } catch (e) {
//             log("Error fetching details: $e");
//             // Optionally, show an error message to the user
//           }
//         },
//         builder: (context, TextEditingController controller,
//             FocusNode focusNode) {
//           _searchController = controller;
//           if (widget.searchText != '') {
//             _searchController.text = widget.searchText;
//           }
//           return TextField(
//             controller: _searchController,
//             focusNode: focusNode,
//             decoration: InputDecoration(
//               hintText: AppLocalizations.of(context)!
//                   .filter_screen_search_here,
//               hintStyle: TextStyle(
//                   fontSize: 12.0, color: MyTheme.textfield_grey),
//               enabledBorder: OutlineInputBorder(
//                 borderSide:
//                     BorderSide(color: MyTheme.white, width: 0.0),
//               ),
//               focusedBorder: OutlineInputBorder(
//                 borderSide:
//                     BorderSide(color: MyTheme.white, width: 0.0),
//               ),
//               contentPadding: EdgeInsets.all(0.0),
//               suffixIcon: IconButton(
//                 icon: Icon(Icons.search, color: MyTheme.dark_grey),
//                 onPressed: () {
//                   _searchKey = _searchController.text.toString();
//                   _selectedProduct = _searchKey;
//                   setState(() {});
//                   _onSearchSubmit();
//                 },
//               ),
//             ),
//             textInputAction: TextInputAction.done,
//           );
//         },
//         retainOnLoading: false,
//         // Remove old suggestions while loading new ones
//         hideOnLoading: true,
//         // Hide suggestions box while loading
//         hideOnEmpty: true,
//         // Hide suggestions box when there are no suggestions
//         hideOnError: true,
//         // Hide suggestions box when there is an error
//         hideOnSelect: true,
//         // Hide suggestions box when a suggestion is selected
//         hideOnUnfocus: true,
//         // Hide suggestions box when the TextField loses focus
//         hideWithKeyboard:
//             true, // Hide suggestions box when the keyboard is hidden
//       ),
//     ),
//   ),
// ),










// import 'dart:developer';
// import 'package:active_ecommerce_flutter/custom/toast_component.dart';
// import 'package:active_ecommerce_flutter/custom/useful_elements.dart';
// import 'package:active_ecommerce_flutter/data_model/product_mini_response.dart';
// import 'package:active_ecommerce_flutter/data_model/search_suggestion_response.dart';
// import 'package:active_ecommerce_flutter/helpers/reg_ex_inpur_formatter.dart';
// import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
// import 'package:active_ecommerce_flutter/helpers/shimmer_helper.dart';
// import 'package:active_ecommerce_flutter/my_theme.dart';
// import 'package:active_ecommerce_flutter/repositories/product_repository.dart';
// import 'package:active_ecommerce_flutter/repositories/search_repository.dart';
// import 'package:active_ecommerce_flutter/screens/seller_card.dart';
// import 'package:active_ecommerce_flutter/screens/seller_details.dart';
// import 'package:active_ecommerce_flutter/ui_elements/product_card.dart';
// import 'package:flutter/material.dart';
// import '../../l10n/app_localizations.dart';// import 'package:flutter_rating_bar/flutter_rating_bar.dart';
// import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
// import 'package:flutter_typeahead/flutter_typeahead.dart';
// import 'package:one_context/one_context.dart';
// import 'package:toast/toast.dart';
// import 'package:url_launcher/url_launcher.dart';
// import '../custom/box_decorations.dart';
// import '../data_model/get_search_details.dart';
// import '../helpers/common_utils.dart';
// import '../repositories/brand_repository.dart';
// import '../repositories/category_repository.dart';
// import '../repositories/inquiry_repository.dart';
// import '../repositories/shop_repository.dart';
// import '../ui_elements/brand_square_card.dart';
// import '../ui_elements/shop_square_card.dart';
//
// class WhichFilter {
//   String option_key;
//   String name;
//
//   WhichFilter(this.option_key, this.name);
//
//   static List<WhichFilter> getWhichFilterList() {
//     return <WhichFilter>[
//       WhichFilter('product',
//           AppLocalizations.of(OneContext().context!)!.filter_screen_product),
//       WhichFilter('sellers',
//           AppLocalizations.of(OneContext().context!)!.filter_screen_sellers),
//       WhichFilter('brands',
//           AppLocalizations.of(OneContext().context!)!.filter_screen_brands),
//     ];
//   }
// }
//
// class Filter extends StatefulWidget {
//   Filter({
//     Key? key,
//     this.selected_filter = "product",
//     this.searchText = '',
//   }) : super(key: key);
//
//   final String selected_filter;
//   final String searchText;
//
//   @override
//   _FilterState createState() => _FilterState();
// }
//
// class _FilterState extends State<Filter> {
//   // Add this line
//   dynamic _selectedProduct;
//
//   final _amountValidator = RegExInputFormatter.withRegex(
//       '^\$|^(0|([1-9][0-9]{0,}))(\\.[0-9]{0,})?\$');
//
//   ScrollController _productScrollController = ScrollController();
//   ScrollController _brandScrollController = ScrollController();
//   ScrollController _shopScrollController = ScrollController();
//
//   final GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
//
//   ScrollController? _scrollController;
//   late WhichFilter _selectedFilter;
//   String? _givenSelectedFilterOptionKey; // may be it can come from another page
//   var _selectedSort = "";
//
//   List<WhichFilter> _which_filter_list = WhichFilter.getWhichFilterList();
//   late List<DropdownMenuItem<WhichFilter>> _dropdownWhichFilterItems;
//   List<dynamic> _selectedCategories = [];
//   List<dynamic> _selectedBrands = [];
//
//   late TextEditingController _searchController = TextEditingController();
//   late TextEditingController _minPriceController = TextEditingController();
//   late TextEditingController _maxPriceController = TextEditingController();
//
//   // //--------------------
//   // List<dynamic> _filterBrandList = List();
//   // bool _filteredBrandsCalled = false;
//   // List<dynamic> _filterCategoryList = List();
//   // bool _filteredCategoriesCalled = false;
//   //
//   // List<dynamic> _searchSuggestionList = List();
//
//   //--------------------
//   List<dynamic> _filterBrandList = [];
//   bool _filteredBrandsCalled = false;
//   List<dynamic> _filterCategoryList = [];
//   bool _filteredCategoriesCalled = false;
//
//   List<dynamic> _searchSuggestionList = [];
//
//   //----------------------------------------
//   String _searchKey = "";
//
//   List<Product> _productList = [];
//   bool _isProductInitial = true;
//   int _productPage = 1;
//   int _totalProductData = 0;
//   bool _showProductLoadingContainer = false;
//
//   List<dynamic> _brandList = [];
//   bool _isBrandInitial = true;
//   int _brandPage = 1;
//   int _totalBrandData = 0;
//   bool _showBrandLoadingContainer = false;
//
//   List<dynamic> _shopList = [];
//   bool _isShopInitial = true;
//   int _shopPage = 1;
//   int _totalShopData = 0;
//   bool _showShopLoadingContainer = false;
//
//   GetShop? _selectedShop;
//   GetProduct? _selectedProductData;
//
//   //----------------------------------------
//
//   fetchFilteredBrands() async {
//     var filteredBrandResponse = await BrandRepository().getFilterPageBrands();
//     _filterBrandList.addAll(filteredBrandResponse.brands);
//     _filteredBrandsCalled = true;
//     setState(() {});
//   }
//
//   fetchFilteredCategories() async {
//     var filteredCategoriesResponse =
//         await CategoryRepository().getFilterPageCategories();
//     _filterCategoryList.addAll(filteredCategoriesResponse.categories);
//     _filteredCategoriesCalled = true;
//     setState(() {});
//   }
//
//   @override
//   void initState() {
//     init();
//     super.initState();
//   }
//
//   @override
//   void dispose() {
//     _productScrollController.dispose();
//     _brandScrollController.dispose();
//     _scrollController?.dispose();
//     _shopScrollController.dispose();
//     super.dispose();
//   }
//
//   init() {
//     _givenSelectedFilterOptionKey = widget.selected_filter;
//     _dropdownWhichFilterItems =
//         buildDropdownWhichFilterItems(_which_filter_list);
//     _selectedFilter = _dropdownWhichFilterItems[0].value!;
//
//     for (int x = 0; x < _dropdownWhichFilterItems.length; x++) {
//       if (_dropdownWhichFilterItems[x].value?.option_key ==
//           _givenSelectedFilterOptionKey) {
//         _selectedFilter = _dropdownWhichFilterItems[x].value!;
//       }
//     }
//
//     fetchFilteredCategories();
//     fetchFilteredBrands();
//
//     if (_selectedFilter.option_key == "sellers") {
//       fetchShopData();
//     } else if (_selectedFilter.option_key == "brands") {
//       fetchBrandData();
//     } else if (widget.searchText == '') {
//       fetchProductData();
//     }
//
//     //set scroll listeners
//
//     _productScrollController.addListener(() {
//       if (_productScrollController.position.pixels ==
//           _productScrollController.position.maxScrollExtent) {
//         setState(() {
//           _productPage++;
//         });
//         _showProductLoadingContainer = true;
//         fetchProductData();
//       }
//     });
//
//     _brandScrollController.addListener(() {
//       if (_brandScrollController.position.pixels ==
//           _brandScrollController.position.maxScrollExtent) {
//         setState(() {
//           _brandPage++;
//         });
//         _showBrandLoadingContainer = true;
//         fetchBrandData();
//       }
//     });
//
//     _shopScrollController.addListener(() {
//       if (_shopScrollController.position.pixels ==
//           _shopScrollController.position.maxScrollExtent) {
//         setState(() {
//           _shopPage++;
//         });
//         _showShopLoadingContainer = true;
//         fetchShopData();
//       }
//     });
//   }
//
//   fetchProductData() async {
//     //print("sc:"+_selectedCategories.join(",").toString());
//     //print("sb:"+_selectedBrands.join(",").toString());
//     var productResponse = await ProductRepository().getFilteredProducts(
//         page: _productPage,
//         name: _searchKey,
//         sort_key: _selectedSort,
//         brands: _selectedBrands.join(",").toString(),
//         categories: _selectedCategories.join(",").toString(),
//         max: _maxPriceController.text.toString(),
//         min: _minPriceController.text.toString());
//
//     _productList.addAll(productResponse.products);
//     _isProductInitial = false;
//     _totalProductData = productResponse.meta?.total ?? 0;
//     _showProductLoadingContainer = false;
//     setState(() {});
//   }
//
//   resetProductList() {
//     _productList.clear();
//     _isProductInitial = true;
//     _totalProductData = 0;
//     _productPage = 1;
//     _showProductLoadingContainer = false;
//     setState(() {});
//   }
//
//   fetchBrandData() async {
//     var brandResponse =
//         await BrandRepository().getBrands(page: _brandPage, name: _searchKey);
//     _brandList.addAll(brandResponse.brands);
//     _isBrandInitial = false;
//     _totalBrandData = brandResponse.meta?.total ?? 0;
//     _showBrandLoadingContainer = false;
//     setState(() {});
//   }
//
//   resetBrandList() {
//     _brandList.clear();
//     _isBrandInitial = true;
//     _totalBrandData = 0;
//     _brandPage = 1;
//     _showBrandLoadingContainer = false;
//     setState(() {});
//   }
//
//   fetchShopData() async {
//     var shopResponse =
//         await ShopRepository().getShops(page: _shopPage, name: _searchKey);
//     _shopList.addAll(shopResponse.shops);
//     _isShopInitial = false;
//     _totalShopData = shopResponse.meta.total;
//     _showShopLoadingContainer = false;
//     //print("_shopPage:" + _shopPage.toString());
//     //print("_totalShopData:" + _totalShopData.toString());
//     setState(() {});
//   }
//
//   reset() {
//     _searchSuggestionList.clear();
//     setState(() {});
//   }
//
//   resetShopList() {
//     _shopList.clear();
//     _isShopInitial = true;
//     _totalShopData = 0;
//     _shopPage = 1;
//     _showShopLoadingContainer = false;
//     setState(() {});
//   }
//
//   Future<void> _onProductListRefresh() async {
//     reset();
//     resetProductList();
//     fetchProductData();
//   }
//
//   Future<void> _onBrandListRefresh() async {
//     reset();
//     resetBrandList();
//     fetchBrandData();
//   }
//
//   Future<void> _onShopListRefresh() async {
//     reset();
//     resetShopList();
//     fetchShopData();
//   }
//
//   _applyProductFilter() {
//     reset();
//     resetProductList();
//     fetchProductData();
//   }
//
//   _onSearchSubmit() {
//     reset();
//
//     // if (_selectedFilter.option_key.isNotEmpty) {
//     //   resetShopList();
//     //   fetchShopData();
//     //
//     //   resetBrandList();
//     //   fetchBrandData();
//     //
//     //   resetProductList();
//     //   fetchProductData();
//     // }
//
//     if (_selectedFilter.option_key == "sellers") {
//       resetShopList();
//       fetchShopData();
//     } else if (_selectedFilter.option_key == "brands") {
//       resetBrandList();
//       fetchBrandData();
//     } else {
//       resetProductList();
//       fetchProductData();
//     }
//   }
//
//   _onSortChange() {
//     reset();
//     resetProductList();
//     fetchProductData();
//   }
//
//   _onWhichFilterChange() {
//     if (_selectedFilter.option_key == "sellers") {
//       resetShopList();
//       fetchShopData();
//     } else if (_selectedFilter.option_key == "brands") {
//       resetBrandList();
//       fetchBrandData();
//     } else {
//       resetProductList();
//       fetchProductData();
//     }
//   }
//
//   List<DropdownMenuItem<WhichFilter>> buildDropdownWhichFilterItems(
//       List<WhichFilter> which_filter_list) {
//     List<DropdownMenuItem<WhichFilter>> items = [];
//     for (WhichFilter which_filter_item in which_filter_list) {
//       items.add(
//         DropdownMenuItem(
//           value: which_filter_item,
//           child: Text(which_filter_item.name),
//         ),
//       );
//     }
//     return items;
//   }
//
//   Container buildProductLoadingContainer() {
//     return Container(
//       height: _showProductLoadingContainer ? 36 : 0,
//       width: double.infinity,
//       color: Colors.white,
//       child: Center(
//         child: Text(_totalProductData == _productList.length
//             ? AppLocalizations.of(context)!.common_no_more_products
//             : AppLocalizations.of(context)!.common_loading_more_products),
//       ),
//     );
//   }
//
//   Container buildBrandLoadingContainer() {
//     return Container(
//       height: _showBrandLoadingContainer ? 36 : 0,
//       width: double.infinity,
//       color: Colors.white,
//       child: Center(
//         child: Text(_totalBrandData == _brandList.length
//             ? AppLocalizations.of(context)!.common_no_more_brands
//             : AppLocalizations.of(context)!.common_loading_more_brands),
//       ),
//     );
//   }
//
//   Container buildShopLoadingContainer() {
//     return Container(
//       height: _showShopLoadingContainer ? 36 : 0,
//       width: double.infinity,
//       color: Colors.white,
//       child: Center(
//         child: Text(_totalShopData == _shopList.length
//             ? AppLocalizations.of(context)!.common_no_more_shops
//             : AppLocalizations.of(context)!.common_loading_more_shops),
//       ),
//     );
//   }
//
//   //--------------------
//
//   @override
//   Widget build(BuildContext context) {
//     return Directionality(
//       textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         endDrawer: buildFilterDrawer(),
//         key: _scaffoldKey,
//         backgroundColor: Colors.white,
//         body: Stack(fit: StackFit.loose, children: [
//           _selectedProduct != null
//               ? buildBestSellersList()
//               : buildProductList(),
//
//           // //buildBrandList(),
//           // // buildShopList(),
//
//           // _selectedFilter.option_key == 'product'
//           //     ? buildProductList()
//           //     : (_selectedFilter.option_key == 'brands'
//           //         ? buildBrandList()
//           //         : buildShopList()),
//           Positioned(
//             top: 0.0,
//             left: 0.0,
//             right: 0.0,
//             child: buildAppBar(context),
//           ),
//           // Align(
//           //     alignment: Alignment.bottomCenter,
//           //     child: _selectedFilter.option_key == 'product'
//           //         ? buildProductLoadingContainer()
//           //         : (_selectedFilter.option_key == 'brands'
//           //             ? buildBrandLoadingContainer()
//           //             : buildShopLoadingContainer()))
//         ]),
//       ),
//     );
//   }
//
//   AppBar buildAppBar(BuildContext context) {
//     return AppBar(
//         backgroundColor: Colors.white.withOpacity(0.95),
//         automaticallyImplyLeading: false,
//         actions: [
//           new Container(),
//         ],
//         centerTitle: false,
//         flexibleSpace: Padding(
//           padding: const EdgeInsets.fromLTRB(0.0, 16.0, 0.0, 0.0),
//           child: Column(
//             children: [buildTopAppbar(context), buildBottomAppBar(context)],
//           ),
//         ));
//   }
//
//   Row buildBottomAppBar(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceAround,
//       children: [
//         // Container(
//         //   decoration: BoxDecoration(
//         //       color: Colors.white,
//         //       border: Border.symmetric(
//         //           vertical: BorderSide(color: MyTheme.light_grey, width: .5),
//         //           horizontal: BorderSide(color: MyTheme.light_grey, width: 1))),
//         //   padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//         //   height: 36,
//         //   width: MediaQuery.of(context).size.width * .33,
//         //   child: new DropdownButton<WhichFilter>(
//         //     icon: Padding(
//         //       padding: app_language_rtl.$
//         //           ? const EdgeInsets.only(right: 18.0)
//         //           : const EdgeInsets.only(left: 18.0),
//         //       child: Icon(Icons.expand_more, color: Colors.black54),
//         //     ),
//         //     hint: Text(
//         //       AppLocalizations.of(context)!.filter_screen_products,
//         //       style: TextStyle(
//         //         color: Colors.black,
//         //         fontSize: 13,
//         //       ),
//         //     ),
//         //     style: TextStyle(color: Colors.black, fontSize: 13),
//         //     iconSize: 13,
//         //     underline: SizedBox(),
//         //     value: _selectedFilter,
//         //     items: _dropdownWhichFilterItems,
//         //     onChanged: (WhichFilter? selectedFilter) {
//         //       setState(() {
//         //         _selectedFilter = selectedFilter!;
//         //       });
//         //
//         //       _onWhichFilterChange();
//         //     },
//         //   ),
//         // ),
//         GestureDetector(
//           onTap: () {
//             _selectedFilter.option_key == "product"
//                 ? _scaffoldKey.currentState?.openEndDrawer()
//                 : ToastComponent.showDialog(
//                     AppLocalizations.of(context)!.filter_screen_sort_warning,
//                     gravity: Toast.center,
//                     duration: Toast.lengthLong);
//             ;
//           },
//           child: Container(
//             decoration: BoxDecoration(
//                 color: Colors.white,
//                 border: Border.symmetric(
//                     vertical: BorderSide(color: MyTheme.light_grey, width: .5),
//                     horizontal:
//                         BorderSide(color: MyTheme.light_grey, width: 1))),
//             height: 36,
//             width: MediaQuery.of(context).size.width * .33,
//             child: Center(
//                 child: Container(
//               width: 50,
//               child: Row(
//                 children: [
//                   Icon(
//                     Icons.filter_alt_outlined,
//                     size: 13,
//                   ),
//                   SizedBox(width: 2),
//                   Text(
//                     AppLocalizations.of(context)!.filter_screen_filter,
//                     style: TextStyle(
//                       color: Colors.black,
//                       fontSize: 13,
//                     ),
//                   ),
//                 ],
//               ),
//             )),
//           ),
//         ),
//         GestureDetector(
//           onTap: () {
//             _selectedFilter.option_key == "product"
//                 ? showDialog(
//                     context: context,
//                     builder: (_) => Directionality(
//                           textDirection: app_language_rtl.$
//                               ? TextDirection.rtl
//                               : TextDirection.ltr,
//                           child: AlertDialog(
//                             contentPadding: EdgeInsets.only(
//                                 top: 16.0, left: 2.0, right: 2.0, bottom: 2.0),
//                             content: StatefulBuilder(builder:
//                                 (BuildContext context, StateSetter setState) {
//                               return Column(
//                                 mainAxisSize: MainAxisSize.min,
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Padding(
//                                       padding: const EdgeInsets.symmetric(
//                                           horizontal: 24.0),
//                                       child: Text(
//                                         AppLocalizations.of(context)!
//                                             .filter_screen_sort_products_by,
//                                       )),
//                                   RadioListTile(
//                                     dense: true,
//                                     value: "",
//                                     groupValue: _selectedSort,
//                                     activeColor: MyTheme.font_grey,
//                                     controlAffinity:
//                                         ListTileControlAffinity.leading,
//                                     title: Text(AppLocalizations.of(context)!
//                                         .filter_screen_default),
//                                     onChanged: (value) {
//                                       setState(() {
//                                         _selectedSort = value!;
//                                       });
//                                       _onSortChange();
//                                       Navigator.pop(context);
//                                     },
//                                   ),
//                                   RadioListTile(
//                                     dense: true,
//                                     value: "price_high_to_low",
//                                     groupValue: _selectedSort,
//                                     activeColor: MyTheme.font_grey,
//                                     controlAffinity:
//                                         ListTileControlAffinity.leading,
//                                     title: Text(AppLocalizations.of(context)!
//                                         .filter_screen_price_high_to_low),
//                                     onChanged: (value) {
//                                       setState(() {
//                                         _selectedSort = value!;
//                                       });
//                                       _onSortChange();
//                                       Navigator.pop(context);
//                                     },
//                                   ),
//                                   RadioListTile(
//                                     dense: true,
//                                     value: "price_low_to_high",
//                                     groupValue: _selectedSort,
//                                     activeColor: MyTheme.font_grey,
//                                     controlAffinity:
//                                         ListTileControlAffinity.leading,
//                                     title: Text(AppLocalizations.of(context)!
//                                         .filter_screen_price_low_to_high),
//                                     onChanged: (value) {
//                                       setState(() {
//                                         _selectedSort = value!;
//                                       });
//                                       _onSortChange();
//                                       Navigator.pop(context);
//                                     },
//                                   ),
//                                   RadioListTile(
//                                     dense: true,
//                                     value: "new_arrival",
//                                     groupValue: _selectedSort,
//                                     activeColor: MyTheme.font_grey,
//                                     controlAffinity:
//                                         ListTileControlAffinity.leading,
//                                     title: Text(AppLocalizations.of(context)!
//                                         .filter_screen_price_new_arrival),
//                                     onChanged: (value) {
//                                       setState(() {
//                                         _selectedSort = value!;
//                                       });
//                                       _onSortChange();
//                                       Navigator.pop(context);
//                                     },
//                                   ),
//                                   RadioListTile(
//                                     dense: true,
//                                     value: "popularity",
//                                     groupValue: _selectedSort,
//                                     activeColor: MyTheme.font_grey,
//                                     controlAffinity:
//                                         ListTileControlAffinity.leading,
//                                     title: Text(AppLocalizations.of(context)!
//                                         .filter_screen_popularity),
//                                     onChanged: (value) {
//                                       setState(() {
//                                         _selectedSort = value!;
//                                       });
//                                       _onSortChange();
//                                       Navigator.pop(context);
//                                     },
//                                   ),
//                                   RadioListTile(
//                                     dense: true,
//                                     value: "top_rated",
//                                     groupValue: _selectedSort,
//                                     activeColor: MyTheme.font_grey,
//                                     controlAffinity:
//                                         ListTileControlAffinity.leading,
//                                     title: Text(AppLocalizations.of(context)!
//                                         .filter_screen_top_rated),
//                                     onChanged: (value) {
//                                       setState(() {
//                                         _selectedSort = value!;
//                                       });
//                                       _onSortChange();
//                                       Navigator.pop(context);
//                                     },
//                                   ),
//                                 ],
//                               );
//                             }),
//                             actions: [
//                               TextButton(
//                                 child: Text(
//                                   AppLocalizations.of(context)!
//                                       .common_close_in_all_capital,
//                                   style: TextStyle(color: MyTheme.medium_grey),
//                                 ),
//                                 onPressed: () {
//                                   Navigator.of(context, rootNavigator: true)
//                                       .pop();
//                                 },
//                               ),
//                             ],
//                           ),
//                         ))
//                 : ToastComponent.showDialog(
//                     AppLocalizations.of(context)!.filter_screen_filter_warning,
//                     gravity: Toast.center,
//                     duration: Toast.lengthLong);
//           },
//           child: Container(
//             decoration: BoxDecoration(
//                 color: Colors.white,
//                 border: Border.symmetric(
//                     vertical: BorderSide(color: MyTheme.light_grey, width: .5),
//                     horizontal:
//                         BorderSide(color: MyTheme.light_grey, width: 1))),
//             height: 36,
//             // width: double.infinity,
//             width: MediaQuery.of(context).size.width * .33,
//             child: Center(
//                 child: Container(
//               width: 50,
//               child: Row(
//                 children: [
//                   Icon(
//                     Icons.swap_vert,
//                     size: 13,
//                   ),
//                   SizedBox(width: 2),
//                   Text(
//                     "Sort",
//                     style: TextStyle(
//                       color: Colors.black,
//                       fontSize: 13,
//                     ),
//                   ),
//                 ],
//               ),
//             )),
//           ),
//         )
//       ],
//     );
//   }
//
//   buildTopAppbar(BuildContext context) {
//     return Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: <Widget>[
//           IconButton(
//             padding: EdgeInsets.zero,
//             icon: UsefulElements.backButton(context),
//             onPressed: () => Navigator.of(context).pop(),
//           ),
//           Expanded(
//             child: Container(
//               child: Padding(
//                 padding: MediaQuery.of(context).viewPadding.top > 30
//                     ? const EdgeInsets.symmetric(
//                         vertical: 36.0, horizontal: 0.0)
//                     : const EdgeInsets.symmetric(
//                         vertical: 14.0, horizontal: 0.0),
//                 child: TypeAheadField<dynamic>(
//                   suggestionsCallback: (pattern) async {
//                     if (pattern.isEmpty || pattern.length < 1) {
//                       return []; // Return an empty list if the input is empty or less than the minimum characters required.
//                     }
//                     return await SearchRepository()
//                         .getSearchSuggestionListResponse(
//                       query_key: pattern,
//                       type: _selectedFilter.option_key,
//                     );
//                   },
//                   loadingBuilder: (context) {
//                     return Container(
//                       height: 50,
//                       child: Center(
//                         child: Text(
//                           AppLocalizations.of(context)!
//                               .filter_screen_loading_suggestions,
//                           style: TextStyle(color: MyTheme.medium_grey),
//                         ),
//                       ),
//                     );
//                   },
//                   itemBuilder: (context, suggestion) {
//                     // Use the itemBuilder to display suggestions
//                     if (suggestion is Shop) {
//                       return buildShopItem(
//                         logo: suggestion.logo ?? '',
//                         name: suggestion.query ?? '',
//                         address: suggestion.address ?? '',
//                       );
//                     } else if (suggestion is Category) {
//                       return buildCategorySuggestionItem(
//                         text: suggestion.query ?? '',
//                       );
//                     } else if (suggestion is ProductSearch) {
//                       return buildProductItem(
//                         image: suggestion.image ?? '',
//                         name: suggestion.query ?? '',
//                         price: suggestion.price ?? '',
//                       );
//                     } else if (suggestion is PopularSuggestion) {
//                       return buildPopularSuggestionItem(
//                         suggestion.query ?? '',
//                       );
//                     } else {
//                       return SizedBox(); // or a placeholder if needed
//                     }
//                   },
//                   emptyBuilder: (context) {
//                     return Container(
//                       height: 50,
//                       child: Center(
//                         child: Text(
//                           AppLocalizations.of(context)!
//                               .filter_screen_no_suggestion_available,
//                           style: TextStyle(color: MyTheme.medium_grey),
//                         ),
//                       ),
//                     );
//                   },
//                   onSelected: (suggestion) async {
//                     try {
//                       if (suggestion is Shop) {
//                         log("Selected suggestion is a Shop");
//
//                         final shopDetails =
//                             await ProductRepository().getSearchDetails(
//                           type: "Shop",
//                           shopId: suggestion.id,
//                         ) as GetShopSearchDetails;
//
//                         setState(() {
//                           _selectedShop = shopDetails.shop?.first;
//                           _selectedProduct = null;
//                         });
//
//                         sendInquiryApi(
//                           sellerId: suggestion.sellerId,
//                           subCategoryIdList: suggestion.subCategoryIdList,
//                         );
//                       } else if (suggestion is Category) {
//                         log("Selected suggestion is a Category");
//
//                         final shopDetails =
//                             await ProductRepository().getSearchDetails(
//                           type: "Shop",
//                           shopId: suggestion.id,
//                         ) as GetShopSearchDetails;
//
//                         setState(() {
//                           _selectedShop = shopDetails.shop?.first;
//                           _selectedProduct = null;
//                         });
//
//                         _searchController.text = suggestion.query ?? '';
//                         _selectedCategories.clear();
//                         _selectedCategories.add(suggestion.id);
//
//                         sendInquiryApi(
//                           subCategoryIdList: suggestion.id != null
//                               ? [suggestion.id.toString()]
//                               : [],
//                           query: suggestion.query ?? '',
//                         );
//                       } else if (suggestion is ProductSearch) {
//                         log("Selected suggestion is a ProductSearch");
//
//                         final productDetails =
//                             await ProductRepository().getSearchDetails(
//                           type: "Product",
//                           productId: suggestion.productId,
//                         ) as GetProductSearchDetails;
//
//                         setState(() {
//                           _selectedShop = null;
//                           _selectedProduct = productDetails.product?.first;
//                         });
//
//                         _searchController.text = suggestion.query ?? '';
//
//                         sendInquiryApi(
//                           sellerId: suggestion.sellerId ?? 0,
//                           subCategoryIdList: suggestion.subCategoryId != null
//                               ? [suggestion.subCategoryId.toString()]
//                               : [],
//                           product_id: suggestion.productId,
//                           query: suggestion.query ?? '',
//                         );
//                       } else if (suggestion is PopularSuggestion) {
//                         log("Selected suggestion is a PopularSuggestion");
//
//                         _searchController.text = suggestion.query ?? '';
//                       } else {
//                         log("Selected suggestion is of unknown type");
//                         return;
//                       }
//
//                       setState(() {
//                         _searchController.text = suggestion.query ?? '';
//                         _selectedProduct = suggestion;
//                         _searchKey = _searchController.text.toString();
//                         _onSearchSubmit();
//                       });
//                     } catch (e) {
//                       log("Error fetching details: $e");
//                       // Optionally, show an error message to the user
//                     }
//                   },
//                   builder: (context, TextEditingController controller,
//                       FocusNode focusNode) {
//                     _searchController = controller;
//                     if (widget.searchText != '') {
//                       _searchController.text = widget.searchText;
//                     }
//                     return TextField(
//                       controller: _searchController,
//                       focusNode: focusNode,
//                       decoration: InputDecoration(
//                         hintText: AppLocalizations.of(context)!
//                             .filter_screen_search_here,
//                         hintStyle: TextStyle(
//                             fontSize: 12.0, color: MyTheme.textfield_grey),
//                         enabledBorder: OutlineInputBorder(
//                           borderSide:
//                               BorderSide(color: MyTheme.white, width: 0.0),
//                         ),
//                         focusedBorder: OutlineInputBorder(
//                           borderSide:
//                               BorderSide(color: MyTheme.white, width: 0.0),
//                         ),
//                         contentPadding: EdgeInsets.all(0.0),
//                         suffixIcon: IconButton(
//                             icon: Icon(Icons.search, color: MyTheme.dark_grey),
//                             onPressed: () {
//                               _searchKey = _searchController.text.toString();
//                               _selectedProduct = _searchKey;
//                               setState(() {});
//                               _onSearchSubmit();
//                             }),
//                       ),
//                       textInputAction: TextInputAction.done,
//                     );
//                   },
//                 ),
//               ),
//             ),
//           ),
//           // IconButton(
//           //     icon: Icon(Icons.search, color: MyTheme.dark_grey),
//           //     onPressed: () {
//           //       _searchKey = _searchController.text.toString();
//           //       _selectedProduct = _searchKey;
//           //       _selectedProduct;
//           //       _selectedShop;
//           //       setState(() {});
//           //       _onSearchSubmit();
//           //     }),
//         ]);
//   }
//
//   Widget buildBestSellersList() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         SizedBox(height: MediaQuery.of(context).viewPadding.top > 40 ? 180 : 135
//             //MediaQuery.of(context).viewPadding.top is the statusbar height, with a notch phone it results almost 50, without a notch it shows 24.0.For safety we have checked if its greater than thirty
//             ),
//         _selectedProduct == null || _selectedProductData == null
//             ? Container(
//                 margin: EdgeInsets.only(top: 10, left: 15, right: 15),
//                 decoration: BoxDecorations.buildBoxDecoration_1(),
//                 child: Stack(
//                   children: [
//                     Row(
//                       children: [
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Container(
//                                 width: 100.0,
//                                 height: 80,
//                                 child: ClipRRect(
//                                     borderRadius: BorderRadius.vertical(
//                                         top: Radius.circular(16),
//                                         bottom: Radius.zero),
//                                     child: FadeInImage.assetNetwork(
//                                       placeholder: 'assets/placeholder.png',
//                                       image: _selectedShop == null
//                                           ? _selectedProductData?.image ??
//                                               'https://bestmart.in/public/uploads/all/0IGMOKZpYvDKZJ2rx6FcNJuoPK4ghNNOfIQ3Qc8s.jpg'
//                                           : _selectedShop?.logo ??
//                                               'https://bestmart.in/public/uploads/all/0IGMOKZpYvDKZJ2rx6FcNJuoPK4ghNNOfIQ3Qc8s.jpg',
//                                       fit: BoxFit.contain,
//                                     ))),
//                           ],
//                         ),
//                         Flexible(
//                           child: Container(
//                             margin: EdgeInsets.only(left: 5.0),
//                             padding: EdgeInsets.only(
//                                 left: 10.0, top: 5.0, bottom: 5.0),
//                             decoration: BoxDecoration(
//                                 border: Border(
//                                     left: BorderSide(
//                                         color: Colors.grey.shade200,
//                                         width: 1.0))),
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Flexible(
//                                         flex: 6,
//                                         child: Text(
//                                           _selectedShop == null
//                                               ? _selectedProductData?.query ??
//                                                   'tools'
//                                               : _selectedShop?.query ?? 'tools',
//                                           textAlign: TextAlign.left,
//                                           overflow: TextOverflow.ellipsis,
//                                           maxLines: 2,
//                                           style: TextStyle(
//                                               color: MyTheme.dark_font_grey,
//                                               fontSize: 13,
//                                               height: 1.6,
//                                               fontWeight: FontWeight.bold),
//                                         )),
//                                     Spacer(),
//                                     Row(
//                                       mainAxisSize: MainAxisSize.min,
//                                       children: [
//                                         Icon(
//                                           Icons.location_on_outlined,
//                                           size: 16.0,
//                                           color: MyTheme.grey_153,
//                                         ),
//                                         SizedBox(
//                                           width: 2.0,
//                                         ),
//                                         Text(
//                                           _selectedShop == null
//                                               ? _selectedProductData
//                                                       ?.distance ??
//                                                   '8.784 km'
//                                               : _selectedShop?.distance ??
//                                                   '8.784 km',
//                                           style: TextStyle(
//                                               color: MyTheme.grey_153),
//                                         ),
//                                         SizedBox(
//                                           width: 10.0,
//                                         )
//                                       ],
//                                     )
//                                   ],
//                                 ),
//                                 SizedBox(
//                                   height: 2.0,
//                                 ),
//                                 Text(
//                                   "${AppLocalizations.of(context)?.seller_colon} ${_selectedShop == null ? _selectedProductData?.query ?? 'sri sai techno engineers' : _selectedShop?.shopName ?? 'sri sai techno engineers'}",
//                                   style: TextStyle(
//                                       color: MyTheme.default_keyword_color,
//                                       fontWeight: FontWeight.w500),
//                                 ),
//                                 SizedBox(
//                                   height: 5.0,
//                                 ),
//                                 RatingBar(
//                                   ignoreGestures: true,
//                                   initialRating: double.parse(_selectedShop ==
//                                           null
//                                       ? "${_selectedProductData?.rating ?? 0}"
//                                       : "${_selectedShop?.shopRating ?? 0}"),
//                                   maxRating: 5,
//                                   direction: Axis.horizontal,
//                                   itemSize: 15.0,
//                                   itemCount: 5,
//                                   ratingWidget: RatingWidget(
//                                     full: Icon(
//                                       Icons.star,
//                                       color: Colors.amber,
//                                     ),
//                                     half: Icon(Icons.star_half),
//                                     empty: Icon(Icons.star,
//                                         color:
//                                             Color.fromRGBO(224, 224, 225, 1)),
//                                   ),
//                                   onRatingUpdate: (newValue) {},
//                                 ),
//                                 Text(
//                                   _selectedShop == null
//                                       ? _selectedProductData?.sellerAddress ??
//                                           'Hyderabad, Telangana 500042, India'
//                                       : _selectedShop?.address ??
//                                           'Hyderabad, Telangana 500042, India',
//                                   textAlign: TextAlign.left,
//                                   overflow: TextOverflow.ellipsis,
//                                   maxLines: 2,
//                                   style: TextStyle(
//                                       color: MyTheme.grey_153,
//                                       fontSize: 12,
//                                       height: 1.6,
//                                       fontWeight: FontWeight.normal),
//                                 ),
//                                 SizedBox(
//                                   height: 10.0,
//                                 ),
//                                 Row(
//                                   crossAxisAlignment: CrossAxisAlignment.end,
//                                   children: [
//                                     Expanded(
//                                       child: InkWell(
//                                         onTap: () {
//                                           // onPressSendInquiry(context,
//                                           //     product.name ?? '', product.id ?? 0);
//                                         },
//                                         child: Container(
//                                           margin: EdgeInsets.symmetric(
//                                               horizontal: 2.0),
//                                           padding: EdgeInsets.symmetric(
//                                               horizontal: 10.0),
//                                           decoration: BoxDecoration(
//                                             borderRadius:
//                                                 BorderRadius.circular(5.0),
//                                             color: MyTheme.accent_color,
//                                             boxShadow: [
//                                               BoxShadow(
//                                                 color:
//                                                     MyTheme.accent_color_shadow,
//                                                 blurRadius: 20,
//                                                 spreadRadius: 0.0,
//                                                 offset: Offset(0.0,
//                                                     10.0), // shadow direction: bottom right
//                                               )
//                                             ],
//                                           ),
//                                           height: 30.0,
//                                           child: Center(
//                                             child: Text(
//                                               AppLocalizations.of(context)!
//                                                   .product_details_screen_button_add_to_cart,
//                                               maxLines: 1,
//                                               overflow: TextOverflow.ellipsis,
//                                               style: TextStyle(
//                                                   color: Colors.white,
//                                                   fontSize: 10,
//                                                   fontWeight:
//                                                       FontWeight.normal),
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width: 3,
//                                     ),
//                                     Expanded(
//                                       child: InkWell(
//                                         onTap: () {
//                                           // fetchProductDetails(false);
//                                         },
//                                         child: Container(
//                                           height: 30.0,
//                                           margin: EdgeInsets.symmetric(
//                                               horizontal: 2.0),
//                                           padding: EdgeInsets.symmetric(
//                                               horizontal: 10.0),
//                                           decoration: BoxDecoration(
//                                             borderRadius:
//                                                 BorderRadius.circular(5.0),
//                                             color: MyTheme.golden,
//                                             boxShadow: [
//                                               BoxShadow(
//                                                 color: MyTheme.golden_shadow,
//                                                 blurRadius: 20,
//                                                 spreadRadius: 0.0,
//                                                 offset: Offset(0.0,
//                                                     10.0), // shadow direction: bottom right
//                                               )
//                                             ],
//                                           ),
//                                           child: Center(
//                                             child: Text(
//                                               AppLocalizations.of(context)!
//                                                   .product_details_screen_button_buy_now,
//                                               maxLines: 1,
//                                               overflow: TextOverflow.ellipsis,
//                                               style: TextStyle(
//                                                   color: Colors.white,
//                                                   fontSize: 10,
//                                                   fontWeight:
//                                                       FontWeight.normal),
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width: 3,
//                                     ),
//                                     Expanded(
//                                       child: InkWell(
//                                         onTap: () async {
//                                           final call = Uri.parse(
//                                               'tel:${_selectedShop == null ? _selectedProductData?.sellerPhone ?? '' : _selectedShop?.phone ?? ''}');
//                                           if (await canLaunchUrl(call)) {
//                                             launchUrl(call);
//                                           } else {
//                                             throw 'Could not launch $call';
//                                           }
//                                         },
//                                         child: Container(
//                                           height: 30.0,
//                                           margin: EdgeInsets.symmetric(
//                                               horizontal: 2.0),
//                                           padding: EdgeInsets.symmetric(
//                                               horizontal: 10.0),
//                                           decoration: BoxDecoration(
//                                             borderRadius:
//                                                 BorderRadius.circular(5.0),
//                                             color: Colors.green.shade900,
//                                           ),
//                                           child: Center(
//                                             child: Text(
//                                               AppLocalizations.of(context)!
//                                                   .call_now,
//                                               maxLines: 1,
//                                               overflow: TextOverflow.ellipsis,
//                                               style: TextStyle(
//                                                   color: Colors.white,
//                                                   fontSize: 10,
//                                                   fontWeight:
//                                                       FontWeight.normal),
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                     SizedBox(width: 6),
//                                   ],
//                                 ),
//                                 SizedBox(
//                                   height: 10.0,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         )
//                       ],
//                     )
//                   ],
//                 ),
//               )
//             : SizedBox(),
//         Container(
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(10),
//             color: Colors.white,
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(.08),
//                 blurRadius: 20,
//                 spreadRadius: 0.0,
//                 offset: Offset(0.0, 10.0), // shadow direction: bottom right
//               )
//             ],
//           ),
//           margin: EdgeInsets.only(top: 10, left: 15, right: 15),
//           width: double.infinity,
//           padding: EdgeInsets.only(top: 10, bottom: 10, left: 15, right: 15),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Related Details',
//                 style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//               Container(
//                 height: 1.5,
//                 color: Colors.black54,
//               )
//             ],
//           ),
//         ),
//         Expanded(
//           child: SingleChildScrollView(
//             child: _productList.length == 0
//                 ? ListView.separated(
//                     itemCount: _productList.length,
//                     padding: EdgeInsets.only(
//                         top: 20, bottom: 10, left: 18, right: 18),
//                     physics: NeverScrollableScrollPhysics(),
//                     shrinkWrap: true,
//                     separatorBuilder: (context, index) {
//                       return Container(
//                         height: 10.0,
//                       );
//                     },
//                     itemBuilder: (context, index) {
//                       return FitterSearchCard(
//                         product: _productList[index],
//                       );
//                     },
//                   )
//                 : Center(
//                   child: Text("Data not found"),
//                 ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   void sendInquiryApi(
//       {int? product_id,
//       String? query,
//       int? sellerId,
//       List<String>? subCategoryIdList}) {
//     showProgressDialog();
//
//     String subCategoryId =
//         subCategoryIdList != null && subCategoryIdList.isNotEmpty
//             ? subCategoryIdList.join(',')
//             : '';
//
//     InquiryRepository().sendInquiryApi(
//       buyerId: user_id.$.toString(),
//       contact: int.parse(user_phone.$),
//       email: user_email.$ != null ? user_email.$ : null,
//       userCity: userCity,
//       userDistrict: userDistrict,
//       fullAddress: fullAddress.$,
//       userState: userState,
//       lat: lat.$,
//       long: long.$,
//       name: user_name.$,
//       prodId: product_id ?? 0,
//       productName: query == "" ? null : query,
//       subCategoryId: subCategoryId,
//       sellerId: "${sellerId}",
//       onFailed: () {
//         hideProgressDialog();
//       },
//       onSuccess: () {
//         hideProgressDialog();
//         Future.delayed(Duration.zero, () {
//           //Navigator.pop(context);
//         });
//       },
//     );
//   }
//
//   Widget buildPopularSuggestionItem(String text) {
//     return ListTile(
//       title: Text(text),
//     );
//   }
//
//   Widget buildCategorySuggestionItem({required String text}) {
//     return ListTile(
//       title: Text(text),
//     );
//   }
//
//   Widget buildProductItem(
//       {required String image, required String name, required String price}) {
//     return ListTile(
//       leading: Image.network(
//         image,
//         width: 50,
//         height: 50,
//         fit: BoxFit.cover,
//       ),
//       title: Text(name),
//       subtitle: Text(price, style: TextStyle(color: Colors.red)),
//     );
//   }
//
//   Widget buildShopItem(
//       {required String logo, required String name, required String address}) {
//     return ListTile(
//       leading: Image.network(
//         logo,
//         width: 50,
//         height: 50,
//         fit: BoxFit.cover,
//       ),
//       title: Text(name),
//       subtitle: Text(address),
//     );
//   }
//
//   buildFilterDrawer() {
//     return Directionality(
//       textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
//       child: Drawer(
//         child: Container(
//           padding: EdgeInsets.only(top: 50),
//           child: Column(
//             children: [
//               Container(
//                 height: 100,
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.only(bottom: 8.0),
//                         child: Text(
//                           AppLocalizations.of(context)!
//                               .filter_screen_price_range,
//                           style: TextStyle(
//                               fontSize: 14, fontWeight: FontWeight.bold),
//                         ),
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.only(right: 8.0),
//                             child: Container(
//                               height: 30,
//                               width: 100,
//                               child: TextField(
//                                 controller: _minPriceController,
//                                 keyboardType: TextInputType.number,
//                                 inputFormatters: [_amountValidator],
//                                 decoration: InputDecoration(
//                                     hintText: AppLocalizations.of(context)!
//                                         .filter_screen_minimum,
//                                     hintStyle: TextStyle(
//                                         fontSize: 12.0,
//                                         color: MyTheme.textfield_grey),
//                                     enabledBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                           color: MyTheme.textfield_grey,
//                                           width: 1.0),
//                                       borderRadius: const BorderRadius.all(
//                                         const Radius.circular(4.0),
//                                       ),
//                                     ),
//                                     focusedBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                           color: MyTheme.textfield_grey,
//                                           width: 2.0),
//                                       borderRadius: const BorderRadius.all(
//                                         const Radius.circular(4.0),
//                                       ),
//                                     ),
//                                     contentPadding: EdgeInsets.all(4.0)),
//                               ),
//                             ),
//                           ),
//                           Text(" - "),
//                           Padding(
//                             padding: const EdgeInsets.only(left: 8.0),
//                             child: Container(
//                               height: 30,
//                               width: 100,
//                               child: TextField(
//                                 controller: _maxPriceController,
//                                 keyboardType: TextInputType.number,
//                                 inputFormatters: [_amountValidator],
//                                 decoration: InputDecoration(
//                                     hintText: AppLocalizations.of(context)!
//                                         .filter_screen_maximum,
//                                     hintStyle: TextStyle(
//                                         fontSize: 12.0,
//                                         color: MyTheme.textfield_grey),
//                                     enabledBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                           color: MyTheme.textfield_grey,
//                                           width: 1.0),
//                                       borderRadius: const BorderRadius.all(
//                                         const Radius.circular(4.0),
//                                       ),
//                                     ),
//                                     focusedBorder: OutlineInputBorder(
//                                       borderSide: BorderSide(
//                                           color: MyTheme.textfield_grey,
//                                           width: 2.0),
//                                       borderRadius: const BorderRadius.all(
//                                         const Radius.circular(4.0),
//                                       ),
//                                     ),
//                                     contentPadding: EdgeInsets.all(4.0)),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               Expanded(
//                 child: CustomScrollView(slivers: [
//                   SliverList(
//                     delegate: SliverChildListDelegate([
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                         child: Text(
//                           AppLocalizations.of(context)!
//                               .filter_screen_categories,
//                           style: TextStyle(
//                               fontSize: 14, fontWeight: FontWeight.bold),
//                         ),
//                       ),
//                       _filterCategoryList.length == 0
//                           ? Container(
//                               height: 100,
//                               child: Center(
//                                 child: Text(
//                                   AppLocalizations.of(context)!
//                                       .common_no_category_is_available,
//                                   style: TextStyle(color: MyTheme.font_grey),
//                                 ),
//                               ),
//                             )
//                           : SingleChildScrollView(
//                               child: buildFilterCategoryList(),
//                             ),
//                       Padding(
//                         padding: const EdgeInsets.only(left: 16.0),
//                         child: Text(
//                           AppLocalizations.of(context)!.filter_screen_brands,
//                           style: TextStyle(
//                               fontSize: 14, fontWeight: FontWeight.bold),
//                         ),
//                       ),
//                       _filterBrandList.length == 0
//                           ? Container(
//                               height: 100,
//                               child: Center(
//                                 child: Text(
//                                   AppLocalizations.of(context)!
//                                       .common_no_brand_is_available,
//                                   style: TextStyle(color: MyTheme.font_grey),
//                                 ),
//                               ),
//                             )
//                           : SingleChildScrollView(
//                               child: buildFilterBrandsList(),
//                             ),
//                     ]),
//                   )
//                 ]),
//               ),
//               Container(
//                 height: 70,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     TextButton(
//                       style: TextButton.styleFrom(
//                         backgroundColor: Color.fromRGBO(234, 67, 53, 1),
//                         shape: RoundedRectangleBorder(
//                           side: new BorderSide(
//                               color: MyTheme.light_grey, width: 2.0),
//                           borderRadius: BorderRadius.circular(4.0),
//                         ),
//                       ),
//                       child: Text(
//                         AppLocalizations.of(context)!
//                             .common_clear_in_all_capital,
//                         style: TextStyle(color: Colors.white),
//                       ),
//                       onPressed: () {
//                         _minPriceController.clear();
//                         _maxPriceController.clear();
//                         setState(() {
//                           _selectedCategories.clear();
//                           _selectedBrands.clear();
//                         });
//                       },
//                     ),
//                     TextButton(
//                       style: TextButton.styleFrom(
//                         backgroundColor: Color.fromRGBO(52, 168, 83, 1),
//                         shape: RoundedRectangleBorder(
//                           side: new BorderSide(
//                               color: MyTheme.light_grey, width: 2.0),
//                           borderRadius: BorderRadius.circular(4.0),
//                         ),
//                       ),
//
//                       child: Text(
//                         "APPLY",
//                         style: TextStyle(color: Colors.white),
//                       ),
//                       onPressed: () {
//                         var min = _minPriceController.text.toString();
//                         var max = _maxPriceController.text.toString();
//                         bool apply = true;
//                         if (min != "" && max != "") {
//                           if (max.compareTo(min) < 0) {
//                             ToastComponent.showDialog(
//                                 AppLocalizations.of(context)!
//                                     .filter_screen_min_max_warning,
//                                 gravity: Toast.center,
//                                 duration: Toast.lengthLong);
//                             apply = false;
//                           }
//                         }
//
//                         if (apply) {
//                           _applyProductFilter();
//                         }
//                       },
//                     )
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   ListView buildFilterBrandsList() {
//     return ListView(
//       padding: EdgeInsets.only(top: 16.0, bottom: 16.0),
//       physics: NeverScrollableScrollPhysics(),
//       shrinkWrap: true,
//       children: <Widget>[
//         ..._filterBrandList
//             .map(
//               (brand) => CheckboxListTile(
//                 controlAffinity: ListTileControlAffinity.leading,
//                 dense: true,
//                 title: Text(brand.name),
//                 value: _selectedBrands.contains(brand.id),
//                 onChanged: (bool? value) {
//                   if (value == true) {
//                     setState(() {
//                       _selectedBrands.add(brand.id);
//                     });
//                   } else {
//                     setState(() {
//                       _selectedBrands.remove(brand.id);
//                     });
//                   }
//                 },
//               ),
//             )
//             .toList()
//       ],
//     );
//   }
//
//   ListView buildFilterCategoryList() {
//     return ListView(
//       padding: EdgeInsets.only(top: 16.0, bottom: 16.0),
//       physics: NeverScrollableScrollPhysics(),
//       shrinkWrap: true,
//       children: <Widget>[
//         ..._filterCategoryList
//             .map(
//               (category) => CheckboxListTile(
//                 controlAffinity: ListTileControlAffinity.leading,
//                 dense: true,
//                 title: Text(category.name),
//                 value: _selectedCategories.contains(category.id),
//                 onChanged: (bool? value) {
//                   if (value == true) {
//                     setState(() {
//                       _selectedCategories.clear();
//                       _selectedCategories.add(category.id);
//                     });
//                   } else {
//                     setState(() {
//                       _selectedCategories.remove(category.id);
//                     });
//                   }
//                 },
//               ),
//             )
//             .toList()
//       ],
//     );
//   }
//
//   Container buildProductList() {
//     return Container(
//       child: Column(
//         children: [
//           Expanded(
//             child: buildProductScrollableList(),
//           )
//         ],
//       ),
//     );
//   }
//
//   buildProductScrollableList() {
//     print("buildProductScrollableList show............................");
//     if (_isProductInitial && _productList.length == 0) {
//       return SingleChildScrollView(
//           child: ShimmerHelper()
//               .buildProductGridShimmer(scontroller: _scrollController));
//     } else if (_productList.length > 0) {
//       return RefreshIndicator(
//         color: Colors.white,
//         backgroundColor: MyTheme.accent_color,
//         onRefresh: _onProductListRefresh,
//         child: SingleChildScrollView(
//           keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
//           controller: _productScrollController,
//           physics: const BouncingScrollPhysics(
//               parent: AlwaysScrollableScrollPhysics()),
//           child: Column(
//             children: [
//               SizedBox(
//                   height:
//                       MediaQuery.of(context).viewPadding.top > 40 ? 180 : 135
//                   //MediaQuery.of(context).viewPadding.top is the statusbar height, with a notch phone it results almost 50, without a notch it shows 24.0.For safety we have checked if its greater than thirty
//                   ),
//               MasonryGridView.count(
//                 // 2
//                 //addAutomaticKeepAlives: true,
//                 itemCount: _productList.length,
//                 controller: _scrollController,
//                 crossAxisCount: 2,
//                 mainAxisSpacing: 14,
//                 crossAxisSpacing: 14,
//                 padding:
//                     EdgeInsets.only(top: 10, bottom: 10, left: 18, right: 18),
//                 physics: NeverScrollableScrollPhysics(),
//                 shrinkWrap: true,
//                 itemBuilder: (context, index) {
//                   // 3
//                   return ProductCard(
//                     id: _productList[index].id!,
//                     image: _productList[index].thumbnail_image,
//                     name: _productList[index].name,
//                     main_price: _productList[index].main_price,
//                     stroked_price: _productList[index].stroked_price,
//                     has_discount: _productList[index].has_discount!,
//                     discount: _productList[index].discount,
//                     seller: _productList[index].sellerName,
//                     sellerAdd: _productList[index].sellerAdd,
//                     isAskPrice: _productList[index].isAskPrice,
//                     shopDistance: _productList[index].shopDistance,
//                   );
//                 },
//               )
//             ],
//           ),
//         ),
//       );
//     } else if (_totalProductData == 0) {
//       return Center(
//           child: Text(
//               AppLocalizations.of(context)!.common_no_product_is_available));
//     } else {
//       return Container(); // should never be happening
//     }
//   }
//
//   Container buildBrandList() {
//     return Container(
//       child: Column(
//         children: [
//           Expanded(
//             child: buildBrandScrollableList(),
//           )
//         ],
//       ),
//     );
//   }
//
//   buildBrandScrollableList() {
//     if (_isBrandInitial && _brandList.length == 0) {
//       return SingleChildScrollView(
//           child: ShimmerHelper()
//               .buildSquareGridShimmer(scontroller: _scrollController));
//     } else if (_brandList.length > 0) {
//       return RefreshIndicator(
//         color: Colors.white,
//         backgroundColor: MyTheme.accent_color,
//         onRefresh: _onBrandListRefresh,
//         child: SingleChildScrollView(
//           keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
//           controller: _brandScrollController,
//           physics: const BouncingScrollPhysics(
//               parent: AlwaysScrollableScrollPhysics()),
//           child: Column(
//             children: [
//               SizedBox(
//                   height:
//                       MediaQuery.of(context).viewPadding.top > 40 ? 180 : 135
//                   //MediaQuery.of(context).viewPadding.top is the statusbar height, with a notch phone it results almost 50, without a notch it shows 24.0.For safety we have checked if its greater than thirty
//                   ),
//               GridView.builder(
//                 // 2
//                 //addAutomaticKeepAlives: true,
//                 itemCount: _brandList.length,
//                 controller: _scrollController,
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     crossAxisSpacing: 14,
//                     mainAxisSpacing: 14,
//                     childAspectRatio: 1),
//                 padding:
//                     EdgeInsets.only(top: 20, bottom: 10, left: 18, right: 18),
//                 physics: NeverScrollableScrollPhysics(),
//                 shrinkWrap: true,
//                 itemBuilder: (context, index) {
//                   // 3
//                   return BrandSquareCard(
//                     id: _brandList[index].id,
//                     image: _brandList[index].logo,
//                     name: _brandList[index].name,
//                   );
//                 },
//               )
//             ],
//           ),
//         ),
//       );
//     } else if (_totalBrandData == 0) {
//       return Center(
//           child:
//               Text(AppLocalizations.of(context)!.common_no_brand_is_available));
//     } else {
//       return Container(); // should never be happening
//     }
//   }
//
//   Container buildShopList() {
//     return Container(
//       child: Column(
//         children: [
//           Expanded(
//             child: buildShopScrollableList(),
//           )
//         ],
//       ),
//     );
//   }
//
//   buildShopScrollableList() {
//     if (_isShopInitial && _shopList.length == 0) {
//       return SingleChildScrollView(
//           controller: _scrollController,
//           child: ShimmerHelper()
//               .buildSquareGridShimmer(scontroller: _scrollController));
//     } else if (_shopList.length > 0) {
//       return RefreshIndicator(
//         color: Colors.white,
//         backgroundColor: MyTheme.accent_color,
//         onRefresh: _onShopListRefresh,
//         child: SingleChildScrollView(
//           keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
//           controller: _shopScrollController,
//           physics: const BouncingScrollPhysics(
//               parent: AlwaysScrollableScrollPhysics()),
//           child: Column(
//             children: [
//               SizedBox(
//                   height:
//                       MediaQuery.of(context).viewPadding.top > 40 ? 180 : 135
//                   //MediaQuery.of(context).viewPadding.top is the statusbar height, with a notch phone it results almost 50, without a notch it shows 24.0.For safety we have checked if its greater than thirty
//                   ),
//               GridView.builder(
//                 // 2
//                 //addAutomaticKeepAlives: true,
//                 itemCount: _shopList.length,
//                 controller: _scrollController,
//                 gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                     crossAxisCount: 2,
//                     crossAxisSpacing: 14,
//                     mainAxisSpacing: 14,
//                     childAspectRatio: 0.7),
//                 padding:
//                     EdgeInsets.only(top: 20, bottom: 10, left: 18, right: 18),
//                 physics: NeverScrollableScrollPhysics(),
//                 shrinkWrap: true,
//                 itemBuilder: (context, index) {
//                   // 3
//                   return GestureDetector(
//                     onTap: () {
//                       Navigator.push(context,
//                           MaterialPageRoute(builder: (context) {
//                         return SellerDetails(
//                           id: 0,
//                         );
//                       }));
//                     },
//                     child: ShopSquareCard(
//                       id: _shopList[index].id,
//                       image: _shopList[index].logo,
//                       name: _shopList[index].name,
//                       stars: double.parse(_shopList[index].rating.toString()),
//                     ),
//                   );
//                 },
//               )
//             ],
//           ),
//         ),
//       );
//     } else if (_totalShopData == 0) {
//       return Center(
//           child:
//               Text(AppLocalizations.of(context)!.common_no_shop_is_available));
//     } else {
//       return Container(); // should never be happening
//     }
//   }
// }

