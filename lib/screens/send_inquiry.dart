import 'dart:developer';
import 'package:active_ecommerce_flutter/custom/text_styles.dart';
import 'package:active_ecommerce_flutter/custom/toast_component.dart';
import 'package:active_ecommerce_flutter/custom/useful_elements.dart';
import 'package:active_ecommerce_flutter/data_model/search_location_master.dart';
import 'package:active_ecommerce_flutter/data_model/search_product_and_pin.dart';
import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/repositories/inquiry_repository.dart';
import 'package:active_ecommerce_flutter/repositories/product_repository.dart';
import 'package:active_ecommerce_flutter/repositories/search_repository.dart';
import 'package:active_ecommerce_flutter/screens/search_pincodes_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';import '../app_config.dart';
import '../custom/input_decorations.dart';
import '../my_theme.dart';
import 'package:flutter_google_places/flutter_google_places.dart';
import 'package:google_api_headers/google_api_headers.dart';
import 'package:google_maps_webservice/places.dart' as gmw;

//http://192.168.1.73/activeecommerce/api/v2/products/search?search=men

class SendInquiry extends StatefulWidget {
  final bool isFromHome;
  final String? productName;
  final int? productId;
  final String? subcategoryId;
  final String? sellerId;

  SendInquiry({
    Key? key,
    this.isFromHome = false,
    this.productName,
    this.productId,
    this.subcategoryId,
    this.sellerId,
  }) : super(key: key);

  @override
  _SendInquiryState createState() => _SendInquiryState();
}

class _SendInquiryState extends State<SendInquiry> {
  GlobalKey<ScaffoldState> _scaffoldKey = new GlobalKey<ScaffoldState>();
  TextEditingController _searchProductController = TextEditingController();
  TextEditingController _nameController = TextEditingController();
  TextEditingController _contactController = TextEditingController();
  TextEditingController _addressController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  List<LocationDetails> pinCodeList = [];
  late int selectedProdId = 0;
  String selectedProductName = "";
  late String subCategoryId;

  late int selectedLocationId;
  late LocationDetails selectedLocationDetails;

  double space = 10.0;
  late double inquiryLat, inquiryLong;

  @override
  void initState() {
    super.initState();
    if (widget.productId != null) {
      selectedProdId = widget.productId ?? 0;
    }
    if (widget.subcategoryId != null) {
      subCategoryId = widget.subcategoryId.toString();
    }
    if (widget.productName != null) {
      _searchProductController.text = widget.productName ?? '';
      selectedProductName = widget.productName ?? '';
    }
    _addressController.text = fullAddress.$;
    if (is_logged_in.$) {
      _nameController.text = user_name.$;
      _contactController.text = user_phone.$;
    }
    // select all on focus
  }

  void searchAddress() async {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        gmw.Prediction? p = await PlacesAutocomplete.show(
          context: context,
          apiKey: AppConfig.googleApiKey,
          mode: Mode.fullscreen,
          types: [],
          strictbounds: false,
          language: "en",
          onError: (gmw.PlacesAutocompleteResponse placesAutocompleteResponse) {
            print("PlaceAuto ${placesAutocompleteResponse.errorMessage}");
          },
          components: [],
        );

        if (p != null) {
          displayPrediction(p);
        }
      } catch (e) {
        print("Error in searchAddress: $e");
      }
    });
  }

  Future<void> displayPrediction(gmw.Prediction p) async {
    showProgressDialog();
    gmw.GoogleMapsPlaces _places = gmw.GoogleMapsPlaces(
      apiKey: AppConfig.googleApiKey,
      apiHeaders: await const GoogleApiHeaders().getHeaders(),
    );
    gmw.PlacesDetailsResponse? detail =
        await _places.getDetailsByPlaceId(p.placeId!);

    if (detail != null) {
      inquiryLat = detail.result.geometry!.location.lat;
      inquiryLong = detail.result.geometry!.location.lng;
      _addressController.text = detail.result.formattedAddress!;

      detail.result.addressComponents.forEach((element) {
        if (element.types.first == "locality") {
          userCity = element.longName;
        }
        if (element.types.first == "administrative_area_level_3") {
          userDistrict = element.longName;
        }
        if (element.types.first == "administrative_area_level_1") {
          userState = element.longName;
        }
        if (element.types.first == "postal_code") {
          userPinCode = element.longName;
        }
      });
      setState(() {});
    }
    hideProgressDialog();
  }

  @override
  void dispose() {
    super.dispose();
  }

  List<SearchData> searchedList = [];
  bool isSearchApiLoading = false;

  // void getProductByName(String value) async {
  //   isSearchApiLoading = true;
  //   setState(() {});
  //   searchedList.clear();
  //   SearchProdPin productResponse =
  //       await SearchRepository().getSearchProductList(value);
  //   searchedList.addAll(productResponse.searchData);
  //   isSearchApiLoading = false;
  //   setState(() {});
  //   log("list length :: ${searchedList.length}");
  //   setState(() {});
  // }

  void getProductByName(String value) async {
    isSearchApiLoading = true;
    setState(() {});

    searchedList.clear();

    // Fetch the product response
    SearchProdPin? productResponse =
        await SearchRepository().getSearchProductList(value);

    // Check if the response is not null and contains data
    if (productResponse != null && productResponse.searchData != null) {
      // Convert the nullable list to a non-nullable list
      Iterable<SearchData> productList = productResponse.searchData!;

      // Add the products to the searchedList
      searchedList.addAll(productList);
    }

    isSearchApiLoading = false;
    setState(() {});
    log("list length :: ${searchedList.length}");
    setState(() {});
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
          padding: EdgeInsets.fromLTRB(16, 5, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(bottom: space),
                child: Text(
                  AppLocalizations.of(context)!.send_inquiry_product_name,
                  style: TextStyle(
                    color: MyTheme.accent_color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              widget.isFromHome
                  ? Container(
                      height: 36,
                      margin: EdgeInsets.only(bottom: space),
                      child: Stack(
                        children: [
                          Autocomplete<SearchData>(
                            fieldViewBuilder: (
                              BuildContext context,
                              TextEditingController _productController,
                              FocusNode focusNode,
                              VoidCallback onFieldSubmitted,
                            ) {
                              _searchProductController = _productController;
                              return TextField(
                                onTap: () {
                                  if (_searchProductController
                                      .text.isNotEmpty) {
                                    _searchProductController.selection =
                                        TextSelection(
                                      baseOffset: 0,
                                      extentOffset:
                                          _searchProductController.text.length,
                                    );
                                  }
                                },
                                decoration:
                                    InputDecorations.inquiryFormDecoration(
                                  hintText: "Search product here...",
                                ),
                                controller: _productController,
                                focusNode: focusNode,
                                onChanged: (value) {
                                  if (value.length > 2 && !isSearchApiLoading) {
                                    getProductByName(value);
                                  }
                                },
                                style: InputDecorations.textstyle(),
                                onSubmitted: (String value) {},
                              );
                            },
                            displayStringForOption: (SearchData option) =>
                                option.name ?? '',
                            optionsBuilder:
                                (TextEditingValue _productController) {
                              if (_productController.text == '') {
                                return Iterable<SearchData>.empty();
                              }
                              return searchedList.where((SearchData option) {
                                return option.name!.toLowerCase().contains(
                                      _productController.text.toLowerCase(),
                                    );
                              });
                            },
                            onSelected: (SearchData selection) {
                              debugPrint(
                                  'You just selected :: ${selection.name}');
                              log('product id :: ${selection.id}');
                              selectedProdId = selection.id ?? 0;
                              selectedProductName = selection.name ?? '';
                              subCategoryId = selection.subCategoryId ?? '';
                            },
                          ),
                          if (isSearchApiLoading)
                            Align(
                              alignment: Alignment.centerRight,
                              child: Container(
                                  height: 20.0,
                                  width: 20.0,
                                  margin: EdgeInsets.only(right: 10.0),
                                  child: CircularProgressIndicator(
                                    color: MyTheme.accent_color,
                                    strokeWidth: 2.0,
                                  )),
                            )
                        ],
                      ),
                    )
                  : Padding(
                      padding: EdgeInsets.only(bottom: space),
                      child: Container(
                        height: 36,
                        child: TextField(
                          controller: _searchProductController,
                          autofocus: false,
                          enabled: false,
                          decoration: InputDecorations.inquiryFormDecoration(),
                          style: InputDecorations.textstyle(),
                        ),
                      ),
                    ),
              Padding(
                padding: EdgeInsets.only(bottom: space),
                child: Text(
                  AppLocalizations.of(context)!.send_inquiry_name,
                  style: TextStyle(
                    color: MyTheme.accent_color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: space),
                child: Container(
                  height: 36.0,
                  child: TextField(
                    controller: _nameController,
                    autofocus: false,
                    enabled: widget.isFromHome,
                    decoration: InputDecorations.inquiryFormDecoration(
                      hintText: "User name",
                    ),
                    style: InputDecorations.textstyle(),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: space),
                child: Text(
                  AppLocalizations.of(context)!.send_inquiry_contact,
                  style: TextStyle(
                    color: MyTheme.accent_color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: space),
                child: Container(
                  height: 36,
                  child: TextField(
                    controller: _contactController,
                    autofocus: false,
                    enabled:
                        widget.isFromHome || _contactController.text.isEmpty,
                    decoration: InputDecorations.inquiryFormDecoration(
                      hintText: "User contact number",
                    ),
                    style: InputDecorations.textstyle(),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: space),
                child: Text(
                  AppLocalizations.of(context)!.send_inquiry_location,
                  style: TextStyle(
                    color: MyTheme.accent_color,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(bottom: space),
                child: Container(
                    height: 36,
                    child: TextField(
                      decoration: InputDecorations.inquiryFormDecoration_2(
                        hintText: "Address",
                        icon: Icons.mode_edit_outline_outlined,
                        iconColor: MyTheme.accent_color,
                        onTap: () async {
                          searchAddress();
                        },
                      ),
                      textInputAction: TextInputAction.none,
                      controller: _addressController,
                      style: InputDecorations.textstyle(),
                      showCursor: false,
                    )
                    // child: Autocomplete<LocationDetails>(
                    //   fieldViewBuilder: (
                    //     BuildContext context,
                    //     TextEditingController _addressController,
                    //     FocusNode focusNode,
                    //     VoidCallback onFieldSubmitted,
                    //   ) {
                    //     // _addressController.text = _locationSearchController.text;
                    //     // _locationSearchController = _addressController;
                    //     _addressController.text = fullAddress.$;
                    //     return TextField(
                    //       decoration: InputDecorations.buildInputDecoration_1(
                    //           hintText: "Search Pin-code or City here..."),
                    //       controller: _addressController,
                    //       focusNode: focusNode,
                    //       onChanged: (value) {
                    //         if (value.length > 2) {
                    //           searchPinCodes(search: value);
                    //         }
                    //       },
                    //       onSubmitted: (String value) {},
                    //     );
                    //   },
                    //   displayStringForOption: (LocationDetails option) {
                    //     return "${option.city}, ${option.district}, ${option.state} - ${option.pincode}";
                    //   },
                    //   optionsBuilder: (TextEditingValue _addressController) {
                    //     if (_addressController.text == '') {
                    //       return Iterable<LocationDetails>.empty();
                    //     }
                    //     if (isTypePincode(_addressController.text)) {
                    //       return pinCodeList.where((LocationDetails option) {
                    //         return option.pincode.toLowerCase().contains(
                    //               _addressController.text.toLowerCase(),
                    //             );
                    //       });
                    //     } else {
                    //       return pinCodeList.where((LocationDetails option) {
                    //         return option.city.toLowerCase().contains(
                    //               _addressController.text.toLowerCase(),
                    //             );
                    //       });
                    //     }
                    //   },
                    //   onSelected: (LocationDetails selection) {
                    //     log('You just selected :: ${selection.pincode}');
                    //     log('selected loc id :: ${selection.id}');
                    //     selectedLocationId = selection.id;
                    //     // getLatLongFromPinCode(selection.pincode);
                    //   },
                    // ),
                    ),
              ),
              // Padding(
              //   padding: const EdgeInsets.only(bottom: space),
              //   child: Container(
              //     height: 36,
              //     child: TextField(
              //       controller: _addressController,
              //       autofocus: false,
              //       decoration: InputDecorations.buildInputDecoration_1(
              //         hintText: "User Location",
              //       ),
              //     ),
              //   ),
              // ),
              Visibility(
                visible: widget.isFromHome,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: space),
                      child: Text(
                        AppLocalizations.of(context)!.send_inquiry_email,
                        style: TextStyle(
                          color: MyTheme.accent_color,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(bottom: space),
                      child: Container(
                        height: 36,
                        child: TextField(
                          controller: _emailController,
                          autofocus: false,
                          decoration: InputDecorations.inquiryFormDecoration(
                            hintText: "User E-mail",
                          ),
                          style: InputDecorations.textstyle(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.fromLTRB(
              16, 5, 16, MediaQuery.of(context).viewPadding.bottom + 10),
          child: Container(
            height: 45,
            decoration: BoxDecoration(
                border: Border.all(color: MyTheme.textfield_grey, width: 1),
                borderRadius: const BorderRadius.all(Radius.circular(12.0))),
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
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onPressed: () {
                if (dataValid()) {
                  sendInquiryApi();
                }
              },
            ),
          ),
        ),
      ),
    );
  }

  // void searchPinCodes({String? search}) async {
  //   SearchLocationMaster? searchLocationMaster =
  //       await ProductRepository().searchPincodes(pincode: search);
  //   if (searchLocationMaster != null) {
  //     pinCodeList.addAll(searchLocationMaster.data);
  //   }
  //   setState(() {});
  // }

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

      // Add the locations to the pinCodeList
      pinCodeList.addAll(locationList);
    }

    setState(() {});
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      leading: Builder(
        builder: (context) => UsefulElements.backButton(context),
      ),
      title: Text(
        AppLocalizations.of(context)!.send_inquiry_screen_title,
        style: TextStyles.buildAppBarTexStyle(),
      ),
      elevation: 0.0,
      titleSpacing: 0,
    );
  }

  bool dataValid() {
    if (selectedProdId == null && widget.sellerId == null) {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.send_inquiry_pl_select_product);
      return false;
    } else if (widget.sellerId != null && subCategoryId == null) {
      ToastComponent.showDialog("Sub Category required");
      return false;
    } else if (_nameController.text.isEmpty) {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.send_inquiry_pl_enter_name);
      return false;
    } else if (_contactController.text.isEmpty) {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.send_inquiry_pl_enter_contact);
      return false;
    } else if (fullAddress.$.isEmpty) {
      ToastComponent.showDialog(
          AppLocalizations.of(context)!.send_inquiry_pl_select_location);
      return false;
    } else {
      return true;
    }
  }

  void sendInquiryApi() {
    showProgressDialog();
    InquiryRepository().sendInquiryApi(
      buyerId: user_id.$.toString(),
      contact: int.parse(_contactController.text.trim()),
      email: user_email.$ != null ? user_email.$ : null,
      userCity: userCity,
      userDistrict: userDistrict,
      fullAddress: _addressController.text,
      userState: userState,
      lat: lat.$,
      long: long.$,
      name: _nameController.text.trim(),
      prodId: selectedProdId,
      productName: widget.sellerId == null ? selectedProductName : null,
      subCategoryId: subCategoryId,
      sellerId: widget.sellerId,
      onFailed: () {
        hideProgressDialog();
      },
      onSuccess: () {
        hideProgressDialog();
        Future.delayed(Duration.zero, () {
          Navigator.pop(context);
        });
      },
    );
  }
}
