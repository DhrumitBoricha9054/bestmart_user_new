import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import '../data_model/search_location_master.dart';
import '../helpers/common_utils.dart';
import '../helpers/events.dart';
import '../helpers/shared_value_helper.dart';
import '../my_theme.dart';
import 'package:active_ecommerce_flutter/data_model/google_address_m.dart'
    as google_address;
import '../repositories/product_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  TextEditingController locationSearchController = TextEditingController();
  late Position _currentPosition;
  String? _currentAddress;
  String userCity = '';
  String userArea = '';
  List<LocationDetails> suggestions = [];

  @override
  void initState() {
    super.initState();
    _getCurrentPosition();
  }

  @override
  void dispose() {
    locationSearchController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentPosition() async {
    final hasPermission = await _handleLocationPermission();
    if (hasPermission != null && !hasPermission) return;
    await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high)
        .then((Position position) async {
      setState(() => _currentPosition = position);
      lat.$ = position.latitude.toString();
      lat.save();
      long.$ = position.longitude.toString();
      long.save();
      await _getAddressFromLatLng(_currentPosition);
    }).catchError((e) {
      print(e.toString());
    });
  }

  Future<bool?> _handleLocationPermission() async {
    try {
      bool serviceEnabled;
      LocationPermission permission;

      serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        await Geolocator.openLocationSettings();
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text(
                'Location services are disabled. Please enable the services')));
        return false;
      }

      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Location permissions are denied')));
          return false;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text(
                'Location permissions are permanently denied, we cannot request permissions.')));
        return false;
      }

      return true;
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<void> _getAddressFromLatLng(Position position) async {
    await placemarkFromCoordinates(position.latitude, position.longitude)
        .then((List<Placemark> placemarks) {
      Placemark place = placemarks[0];
      String fullAdd =
          '${place.thoroughfare} ${place.subLocality}, ${place.administrativeArea} - ${place.postalCode}';
      _currentAddress = fullAdd;
      // locationSearchController.text = fullAdd;
      userCity = place.subAdministrativeArea ?? '';
      userArea = place.subLocality ?? '';
      fullAddress.$ = fullAdd;
      fullAddress.save();
      setState(() {});
    }).catchError((e) {
      print(e.toString());
    });
  }

  void getUserCurrentAddress(
      {required double lattitude, required double longitude}) async {
    try {
      final response = await get(Uri.parse(
          "https://maps.googleapis.com/maps/api/geocode/json?latlng=${lattitude},${longitude}&key=AIzaSyDXb_Mq0lK0KfNT-1l4NxdUEHDNmIcPmFE"));

      if (response.statusCode == 200) {
        google_address.GoogleAddressM googleAddressM =
            google_address.GoogleAddressM.fromJson(jsonDecode(response.body));
        List<google_address.Results> resultList = googleAddressM.results;

        if (resultList.isNotEmpty) {
          google_address.Results firstAddressResult = resultList.first;

          for (var element in firstAddressResult.addressComponents) {
            if (element.types.contains("locality")) {
              userCity = element.longName;
            }
            if (element.types.contains("administrative_area_level_3")) {
              userDistrict = element.longName;
            }
            if (element.types.contains("administrative_area_level_1")) {
              userState = element.longName;
            }
            if (element.types.contains("postal_code")) {
              userPinCode = element.longName;
            }
          }

          eventBus.fire(LocationChangeEvent(userCity, userPinCode, ""));
          eventBus.fire(OnGetCurrentLocation(lattitude, longitude));
          setState(() {});
        } else {
          print("No results found for the given coordinates.");
        }
      } else {
        print("Failed to fetch address. Status code: ${response.statusCode}");
      }
    } catch (e) {
      print("Error occurred while fetching address: $e");
    }
  }

  Future<List<LocationDetails>> searchPinCodes({required String search}) async {
    String pincode = search.replaceAll(RegExp(r'[^0-9]'), '');
    if (pincode.isNotEmpty && pincode.length > 2) {
      search = pincode;
    }

    SearchLocationMaster? searchLocationMaster =
        await ProductRepository().searchPincodes(pincode: search);
    if (searchLocationMaster != null) {
      return searchLocationMaster.data ?? [];
    } else {
      return [];
    }
  }

  void _setLocationFromDetails(String address) {
    Navigator.pop(context,
        address); // Return the selected location data to the previous screen
  }

  @override
  Widget build(BuildContext context) {
    // Update the status bar text and icon color
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent, // Set to transparent if you don't want to change the background
        statusBarIconBrightness: Brightness.light, // Use Brightness.dark for dark icons/text
      ),
    );

    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(kToolbarHeight),
          child: buildCustomAppBar(),
        ),
        body: buildBody(),
      ),
    );
  }

  AppBar buildCustomAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      automaticallyImplyLeading: false,
      title: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            margin: EdgeInsets.only(right: 18),
            height: 30,
            child: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Icon(
                Icons.close,
                color: MyTheme.dark_font_grey,
                size: 25,
              ),
            ),
          ),
          SizedBox(width: 20),
          Text(
            "Location",
            style: TextStyle(
              color: MyTheme.dark_font_grey,
              fontSize: 20.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBody() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            height: 1,
            color: MyTheme.medium_grey.withOpacity(0.5),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15, right: 15, top: 10),
            child: Column(
              children: [
                TextField(
                  controller: locationSearchController,
                  decoration: InputDecoration(
                    hintText: "Search city, area or neighbourhood",
                    hintStyle: TextStyle(color: Colors.grey),
                    prefixIcon: Icon(Icons.search, color: Colors.grey),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                      borderSide: BorderSide(color: MyTheme.accent_color),
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {});
                  },
                ),
              ],
            ),
          ),
          SizedBox(
            height: 5,
          ),
          InkWell(
            onTap: () async {
              await _getCurrentPosition();
              if (_currentAddress != null) {
                _setLocationFromDetails(
                    _currentAddress ?? ''); // Handle location selection
              } else {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text('Current location is not available')));
              }
            },
            child: ListTile(
              leading: Icon(Icons.my_location, color: Colors.blue),
              title: Text(
                'Use current location',
                style: TextStyle(
                  color: Colors.blue,
                  fontSize: 16.0,
                ),
              ),
              subtitle: Text(
                _currentAddress ?? '',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16.0,
                ),
              ),
            ),
          ),
          Container(
            height: 1,
            color: MyTheme.medium_grey.withOpacity(0.5),
          ),
          SizedBox(height: 10),
          _buildSuggestionsList(),
        ],
      ),
    );
  }

  // Method to get latitude and longitude from an address
  Future<Position> _getLatLongFromAddress(String address) async {
    List<Location> locations = await locationFromAddress(address);
    if (locations.isNotEmpty) {
      return Position(
        latitude: locations.first.latitude,
        longitude: locations.first.longitude,
        timestamp: DateTime.now(),
        accuracy: 0.0,
        altitude: 0.0,
        heading: 0.0,
        speed: 0.0,
        speedAccuracy: 0.0,
        altitudeAccuracy: 0.0,
        // Set to default value
        headingAccuracy: 0.0, // Set to default value
      );
    } else {
      throw Exception('No coordinates found for the given address');
    }
  }

  // Widget _buildSuggestionsList() {
  //   return FutureBuilder<List<LocationDetails>>(
  //     future: searchPinCodes(search: locationSearchController.text),
  //     builder: (context, snapshot) {
  //       if (snapshot.connectionState == ConnectionState.waiting) {
  //         return Center(child: CircularProgressIndicator());
  //       }
  //
  //       if (snapshot.hasError) {
  //         return Center(child: Text('Error: ${snapshot.error}'));
  //       }
  //
  //       if (!snapshot.hasData || snapshot.data!.isEmpty) {
  //         return Center(child: Text('No results found'));
  //       }
  //
  //       final locations = snapshot.data!;
  //
  //       return ListView.builder(
  //         shrinkWrap: true,
  //         itemCount: locations.length,
  //         itemBuilder: (context, index) {
  //           final location = locations[index];
  //           final address =
  //               '${location.city ?? ''}, ${location.state ?? ''}, ${location.district ?? ''}, ${location.pincode ?? ''}';
  //           return ListTile(
  //             title: Text(location.city ?? ''),
  //             subtitle: Text(
  //                 '${location.state ?? ''}, ${location.district ?? ''} - ${location.pincode ?? ''}'),
  //             onTap: () async {
  //               try {
  //                 Position position = await _getLatLongFromAddress(address);
  //
  //                 String fullAdd =
  //                     '${place.thoroughfare} ${place.subLocality}, ${place.administrativeArea} - ${place.postalCode}';
  //
  //                 fullAddress.$ = location;
  //                 fullAddress.save();
  //
  //                 // Save latitude and longitude
  //                 lat.$ = position.latitude.toString();
  //                 lat.save();
  //                 long.$ = position.longitude.toString();
  //                 long.save();
  //
  //                 print("lat :------${lat.$}, long :----------${long.$}");
  //
  //                 // Handle location selection
  //                 _setLocationFromDetails(location);
  //               } catch (e) {
  //                 // Handle errors
  //                 print('Error: $e');
  //               }
  //             },
  //           );
  //         },
  //       );
  //     },
  //   );
  // }

  Widget _buildSuggestionsList() {
    return FutureBuilder<List<LocationDetails>>(
      future: searchPinCodes(search: locationSearchController.text),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(child: Text('No results found'));
        }

        final locations = snapshot.data!;

        return ListView.builder(
          shrinkWrap: true,
          itemCount: locations.length,
          itemBuilder: (context, index) {
            final location = locations[index];
            final address =
                '${location.city ?? ''}, ${location.state ?? ''}, ${location.district ?? ''}, ${location.pincode ?? ''}';

            return ListTile(
              title: Text(location.city ?? ''),
              subtitle: Text(
                  '${location.state ?? ''}, ${location.district ?? ''} - ${location.pincode ?? ''}'),
              onTap: () async {
                try {
                  Position position = await _getLatLongFromAddress(address);

                  // Construct the full address
                  List<Placemark> placemarks = await placemarkFromCoordinates(
                      position.latitude, position.longitude);
                  Placemark place = placemarks[0];
                  String fullAdd =
                      '${place.thoroughfare ?? ''} ${place.subLocality ?? ''}, ${place.administrativeArea ?? ''} - ${place.postalCode ?? ''}';

                  // Save the full address and coordinates
                  fullAddress.$ = fullAdd;
                  fullAddress.save();

                  // Save latitude and longitude
                  lat.$ = position.latitude.toString();
                  lat.save();
                  long.$ = position.longitude.toString();
                  long.save();

                  print("lat :------${lat.$}, long :----------${long.$}");

                  // Handle location selection
                  _setLocationFromDetails(fullAddress.$);
                } catch (e) {
                  // Handle errors
                  print('Error: $e');
                }
              },
            );
          },
        );
      },
    );
  }

// Widget _buildSuggestionsList() {
//   return FutureBuilder<List<LocationDetails>>(
//     future: searchPinCodes(search: locationSearchController.text),
//     builder: (context, snapshot) {
//       if (snapshot.connectionState == ConnectionState.waiting) {
//         return Center(child: CircularProgressIndicator());
//       }
//
//       if (snapshot.hasError) {
//         return Center(child: Text('Error: ${snapshot.error}'));
//       }
//
//       if (!snapshot.hasData || snapshot.data!.isEmpty) {
//         return Center(child: Text('No results found'));
//       }
//
//       final locations = snapshot.data!;
//
//       return ListView.builder(
//         shrinkWrap: true,
//         itemCount: locations.length,
//         itemBuilder: (context, index) {
//           final location = locations[index];
//           lat.$ = position.latitude.toString();
//           lat.save();
//           long.$ = position.longitude.toString();
//           long.save();
//           return ListTile(
//             title: Text(location.city ?? ''),
//
//             subtitle: Text(
//                 '${location.state ?? ''}, ${location.district ?? ''} - ${location.pincode ?? ''}'),
//             onTap: () {
//               _setLocationFromDetails(location); // Handle location selection
//             },
//           );
//         },
//       );
//     },
//   );
// }
}
