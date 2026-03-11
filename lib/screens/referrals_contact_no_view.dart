import 'dart:async';

import 'package:active_ecommerce_flutter/data_model/referra_trans_list_master.dart';
import 'package:active_ecommerce_flutter/screens/all_transaction_list_view.dart';
import 'package:active_ecommerce_flutter/screens/contact_list_view.dart';
import 'package:active_ecommerce_flutter/screens/main.dart';
import 'package:active_ecommerce_flutter/screens/tansaction_sucssec_view.dart';
import 'package:active_ecommerce_flutter/utils/dynamic_link_view.dart';
import 'package:flutter/material.dart';
import 'package:contacts_service/contacts_service.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/referral_service.dart';
import 'package:toast/toast.dart';
import 'dart:convert';
import 'package:url_launcher/url_launcher.dart';
import '../custom/toast_component.dart';
import '../helpers/shared_value_helper.dart';
import '../my_theme.dart';
import '../repositories/referral_repositories.dart';
import '../repositories/transaction_repositories.dart';

class ContactsListScreen extends StatefulWidget {
  @override
  _ContactsListScreenState createState() => _ContactsListScreenState();
}

class _ContactsListScreenState extends State<ContactsListScreen> {
  List<Contact> mobileDeviceContactsList = [];

  List<Data> referralTransactionList = [];

  bool isLoading = false;

  bool isTransactionLoadingForMo = false;

  bool isTransactionLoadingForEmail = false;

  String errorMessageForMo = '';

  String successMessageForMo = '';

  String errorMessageForEmail = '';

  String successMessageForEmail = '';

  String userName = '';

  int totalReferralPoints = 0;

  final Map<String, Color> _initialColors = {
    'A': Colors.red,
    'B': Colors.green,
    'C': Colors.blue,
    'D': Colors.purple,
    'E': Colors.orange,
    'F': Colors.pink,
    'G': Colors.purple,
    'H': Colors.teal,
    'I': Colors.brown,
    'J': Colors.green[900]!,
    'K': Colors.indigo,
    'L': Colors.green[900]!,
    'M': Colors.amber,
    'N': Colors.deepOrange,
    'O': Colors.blueGrey,
    'P': Colors.lightGreen,
    'Q': Colors.redAccent,
    'R': Colors.lightBlue,
    'S': Colors.purple,
    'T': Colors.deepPurple,
    'U': Colors.green[900]!,
    'V': Colors.grey,
    'W': Colors.black54,
    'X': Colors.red[900]!,
    'Y': Colors.blue[900]!,
    'Z': Colors.green[900]!,
  };

  final Map<String, Color> _numberColors = {
    '0': Colors.grey,
    '1': Colors.blueAccent,
    '2': Colors.green[900]!,
    '3': Colors.orangeAccent,
    '4': Colors.pinkAccent,
    '5': Colors.purpleAccent,
    '6': Colors.redAccent,
    '7': Colors.deepPurple,
    '8': Colors.green[900]!,
    '9': Colors.purple,
  };

  TextEditingController edAmountController = TextEditingController();

  TextEditingController edSellerAmountController = TextEditingController();

  TextEditingController edEmailController = TextEditingController();

  TextEditingController edPhoneNumberController =
      TextEditingController(text: "");

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool isLoadingCircular = true;
  String noContactMsg = '';
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
    _loadContactsFromLocal();
    _requestPermissionAndLoadContacts();
    fetchReferralTransactionData();
    String phoneNumber = edPhoneNumberController.text;
    if (phoneNumber.startsWith('+91')) {
      phoneNumber = phoneNumber.replaceFirst('+91', '');
    }
    edPhoneNumberController.text = phoneNumber;
  }

  // * =======> Function to Fetch Referral Transaction Data <======= * //
  fetchReferralTransactionData() async {
    setState(
      () {
        isLoading = true;
        errorMessageForMo = '';
      },
    );
    try {
      var shopResponse = await ReferralRepository()
          .getReferralTransactionList(params: {"user_id": user_id.$.toInt()});
      if (shopResponse.data != null) {
        setState(
          () {
            referralTransactionList = shopResponse.data!;
            totalReferralPoints = shopResponse.totalReferralPoint ?? 0;
          },
        );
      }
    } catch (e) {
      setState(
        () {
          errorMessageForMo = e.toString();
        },
      );
    } finally {
      setState(
        () {
          isLoading = false;
        },
      );
    }
  }

  // * =======> Function to Transfer Reward Point <======= * //
  transactionRewardPoint(String rewardPoints, String phone) async {
    setState(
      () {
        isTransactionLoadingForMo = true;
        errorMessageForMo = '';
      },
    );
    try {
      var shopResponse =
          await TransactionRepository().transactionRewardPoint(params: {
        "user_id": user_id.$.toInt(),
        "reward_points": rewardPoints,
        "phone": phone,
      });
      print("User 000000000000: ${user_id.$.toInt()}");
      if (shopResponse.data != null) {
        Navigator.of(context, rootNavigator: true).pop();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TansactionSucssecView(),
          ),
        );
      }
    } catch (e) {
      setState(
        () {
          errorMessageForMo = e.toString();
        },
      );
    } finally {
      setState(
        () {
          isTransactionLoadingForMo = false;
        },
      );
    }
  }

  transactionRewardPointToSeller(String rewardPoints, String email) async {
    setState(
      () {
        isTransactionLoadingForEmail = true;
        errorMessageForEmail = '';
      },
    );
    try {
      var shopResponse =
          await TransactionRepository().transactionRewardPointToSeller(params: {
        "user_id": user_id.$.toInt(),
        "reward_points": rewardPoints,
        "email": email,
      });
      print("User ............: ${user_id.$.toInt()}");
      if (shopResponse.data != null) {
        Navigator.of(context, rootNavigator: true).pop();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TansactionSucssecView(),
          ),
        );
      }
    } catch (e) {
      setState(
        () {
          errorMessageForEmail = e.toString();
        },
      );
    } finally {
      setState(
        () {
          isTransactionLoadingForEmail = false;
        },
      );
    }
  }

  // * =======> Function to verify phone number <======= * //
  senderPhoneNoVerify(String phone) async {
    setState(() {
      errorMessageForMo = '';
      successMessageForMo = '';
    });
    if (phone.length != 10 || !RegExp(r'^[0-9]+$').hasMatch(phone)) {
      setState(() {
        errorMessageForMo = 'Please enter a valid 10-digit phone number.';
      });
      return;
    }
    try {
      var shopResponse =
          await TransactionRepository().senderPhoneNoVerify(params: {
        "phone": "+91${phone}",
      });
      if (shopResponse.data != null && shopResponse.result == true) {
        setState(() {
          userName = shopResponse.data?.name ?? 'No Name Found';
        });
      } else {
        setState(() {
          userName = '';
          errorMessageForMo = shopResponse.message ?? 'User not found.';
        });
      }
    } catch (e) {
      setState(() {
        errorMessageForMo = 'Error: ${e.toString()}';
      });
    } finally {}
  }

  senderEmailVerify(String email) async {
    setState(() {
      errorMessageForEmail = '';
      successMessageForEmail = '';
    });
    // if (email.length >= 10) {
    //   setState(() {
    //     errorMessageForEmail = 'Please enter a valid email.';
    //   });
    //   return;
    // }
    try {
      var shopResponse =
          await TransactionRepository().senderEmailVerify(params: {
        "email": email,
      });
      if (shopResponse.data != null && shopResponse.result == true) {
        setState(() {
          userName = shopResponse.data?.name ?? 'No Name Found';
        });
      } else {
        setState(() {
          userName = '';
          errorMessageForEmail = shopResponse.message ?? 'User not found.';
        });
      }
    } catch (e) {
      setState(() {
        errorMessageForEmail = 'Error: ${e.toString()}';
      });
    } finally {}
  }

  String formatDateTime(String dateTimeString) {
    try {
      DateTime dateTime = DateTime.parse(dateTimeString);
      String formattedDate = DateFormat('dd/MM/yyyy').format(dateTime);
      String formattedTime = DateFormat('HH:mm').format(dateTime);
      return '$formattedDate $formattedTime';
    } catch (e) {
      return 'Invalid date';
    }
  }

  Future<void> _requestPermissionAndLoadContacts() async {
    var status = await Permission.contacts.request();
    if (status.isGranted) {
      await _loadContacts();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Contacts permission denied')),
      );
    }
  }

  Future<void> _loadContacts() async {
    try {
      Iterable<Contact> contacts = await ContactsService.getContacts();
      Set<String> uniqueNumbers = {};
      List<Contact> uniqueContacts = [];
      for (var contact in contacts) {
        if (contact.phones != null && contact.phones!.isNotEmpty) {
          List<Item> uniquePhones = [];
          for (var phone in contact.phones!) {
            String cleanedPhone =
                phone.value?.replaceAll(RegExp(r'\D'), '') ?? '';
            if (cleanedPhone.isNotEmpty &&
                !uniqueNumbers.contains(cleanedPhone)) {
              uniqueNumbers.add(cleanedPhone);
              uniquePhones.add(phone);
            }
          }
          if (uniquePhones.isNotEmpty) {
            uniqueContacts.add(
              Contact(
                displayName: contact.displayName,
                phones: uniquePhones,
              ),
            );
          }
        }
      }
      setState(() {
        mobileDeviceContactsList = uniqueContacts;
      });
      await _saveContactsToLocal(mobileDeviceContactsList);
    } catch (e) {
      print('Error retrieving contacts: $e');
    }
  }

  Future<void> _saveContactsToLocal(List<Contact> contacts) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> contactsJson = contacts.map((c) {
      return jsonEncode({
        'displayName': c.displayName,
        'phones': c.phones?.map((phone) => phone.value).toList(),
      });
    }).toList();
    await prefs.setStringList('saved_contacts', contactsJson);
  }

  Future<void> _loadContactsFromLocal() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? contactsJson = prefs.getStringList('saved_contacts');
    if (contactsJson != null && contactsJson.isNotEmpty) {
      setState(() {
        mobileDeviceContactsList = contactsJson.map((c) {
          final Map<String, dynamic> data = jsonDecode(c);
          return Contact(
            displayName: data['displayName'],
            phones: (data['phones'] as List<dynamic>?)
                ?.map((phone) => Item(label: '', value: phone))
                .toList(),
          );
        }).toList();
        isLoadingCircular = false;
      });
      _timer?.cancel();
    }
  }

  void _startTimer() {
    _timer = Timer(Duration(seconds: 30), () {
      if (mobileDeviceContactsList.isEmpty && isLoadingCircular) {
        setState(() {
          isLoadingCircular = false;
          noContactMsg = 'No contacts available';
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Color _getInitialColor(String initial) {
    if (RegExp(r'^[0-9]').hasMatch(initial)) {
      return _numberColors[initial] ?? Colors.grey;
    }
    return _initialColors[initial] ?? Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 20, bottom: 20, right: 15),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Main(),
                            ),
                          );
                        },
                        child: Icon(Icons.arrow_back_outlined),
                      ),
                      SizedBox(width: 20),
                      Text(
                        "Invite Friends to Bestmart",
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      children: [
                        Text(
                          "Invite Friends to Bestmart and earn ",
                          style: TextStyle(
                            fontWeight: FontWeight.normal,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          "51 reward points",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          "for each successful signup. You get too!",
                          style: TextStyle(
                            fontWeight: FontWeight.normal,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          " 51 points",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          " too!",
                          style: TextStyle(
                            fontWeight: FontWeight.normal,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(top: 20),
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Color(0xFF483C32)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Reward Points",
                        style: TextStyle(
                          color: Colors.white,
                          //fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10) +
                            EdgeInsets.only(top: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/icon_diamond.png",
                              height: 20,
                            ),
                            SizedBox(width: 5),
                            Text(
                              "$totalReferralPoints",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 22,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              totalReferralPoints == 0
                                  ? ToastComponent.showDialog(
                                      "Total Referral Point 0",
                                      gravity: Toast.center,
                                      duration: Toast.lengthLong)
                                  : showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return StatefulBuilder(
                                          builder:
                                              (BuildContext context, setState) {
                                            return Dialog(
                                              backgroundColor: Colors.white,
                                              insetPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal: 15),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.all(20),
                                                child: Form(
                                                  key: _formKey,
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          SizedBox.shrink(),
                                                          Text(
                                                            "Reward Transfer",
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontSize: 16,
                                                            ),
                                                          ),
                                                          GestureDetector(
                                                            onTap: () {
                                                              Navigator.pop(
                                                                  context);
                                                            },
                                                            child: Container(
                                                              padding:
                                                                  EdgeInsets
                                                                      .all(2),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Colors
                                                                    .black,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            20),
                                                              ),
                                                              child: Icon(
                                                                Icons.close,
                                                                size: 20,
                                                                color: Colors
                                                                    .white,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      SizedBox(height: 16),
                                                      Text(
                                                        "Amount",
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontSize: 14,
                                                        ),
                                                      ),
                                                      SizedBox(height: 4),
                                                      TextFormField(
                                                        controller:
                                                            edSellerAmountController,
                                                        keyboardType:
                                                            TextInputType
                                                                .number,
                                                        decoration:
                                                            InputDecoration(
                                                          hintText:
                                                              "Enter Amount",
                                                          hintStyle: TextStyle(
                                                              color: Colors.grey
                                                                  .withOpacity(
                                                                      0.6)),
                                                          border:
                                                              OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                            borderSide:
                                                                BorderSide.none,
                                                          ),
                                                          enabledBorder:
                                                              OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                            borderSide: BorderSide(
                                                                color: Colors
                                                                    .grey
                                                                    .withAlpha(
                                                                        60),
                                                                width: 1),
                                                          ),
                                                          focusedBorder:
                                                              OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                            borderSide: BorderSide(
                                                                color: Colors
                                                                    .grey
                                                                    .withAlpha(
                                                                        60),
                                                                width: 1),
                                                          ),
                                                          errorBorder:
                                                              OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                            borderSide: BorderSide(
                                                                color: Colors
                                                                    .grey
                                                                    .withAlpha(
                                                                        60),
                                                                width: 1),
                                                          ),
                                                          focusedErrorBorder:
                                                              OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                            borderSide: BorderSide(
                                                                color: Colors
                                                                    .grey
                                                                    .withAlpha(
                                                                        60),
                                                                width: 1),
                                                          ),
                                                          fillColor:
                                                              Colors.white,
                                                          filled: true,
                                                        ),
                                                        validator: (value) {
                                                          double amount =
                                                              double.tryParse(
                                                                      value ??
                                                                          '') ??
                                                                  0;
                                                          if (amount <= 0) {
                                                            return 'Amount must be greater than 0.';
                                                          } else if (amount %
                                                                  100 !=
                                                              0) {
                                                            return 'Amount must be a multiple of 100.';
                                                          } else if (amount >
                                                              totalReferralPoints) {
                                                            return 'Amount exceeds available reward points.';
                                                          }
                                                          return null;
                                                        },
                                                        onChanged: (value) {
                                                          setState(() {});
                                                        },
                                                      ),
                                                      SizedBox(height: 16),
                                                      Text(
                                                        "Your Email",
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                          fontSize: 14,
                                                        ),
                                                      ),
                                                      SizedBox(height: 4),
                                                      TextFormField(
                                                        controller:
                                                            edEmailController,
                                                        readOnly: true,
                                                        decoration:
                                                            InputDecoration(
                                                          hintText:
                                                              user_email.$,
                                                          hintStyle: TextStyle(
                                                            color: Colors.black,
                                                          ),
                                                          border:
                                                              OutlineInputBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10),
                                                            borderSide:
                                                                BorderSide.none,
                                                          ),
                                                          fillColor: Colors.grey
                                                              .withOpacity(0.1),
                                                          filled: true,
                                                        ),
                                                        onChanged: (text) {
                                                          if (text.length >=
                                                              10) {
                                                            senderEmailVerify(
                                                                    text.trim())
                                                                .then((_) {
                                                              setState(() {});
                                                            });
                                                          }
                                                        },
                                                      ),
                                                      Text(
                                                        userName.isNotEmpty
                                                            ? successMessageForEmail
                                                                    .isNotEmpty
                                                                ? successMessageForEmail
                                                                : userName
                                                            : errorMessageForEmail,
                                                        style: TextStyle(
                                                          color: userName
                                                                  .isNotEmpty
                                                              ? Colors.green
                                                              : Colors.red,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: 14,
                                                        ),
                                                      ),
                                                      Container(
                                                        height: 45,
                                                        margin: EdgeInsets.only(
                                                            top: 20),
                                                        child: TextButton(
                                                          onPressed: () {
                                                            transactionRewardPointToSeller(
                                                                edSellerAmountController
                                                                    .text
                                                                    .trim(),
                                                                user_email.$);
                                                            // if (_formKey.currentState
                                                            //             ?.validate() ==
                                                            //         true &&
                                                            //     userName
                                                            //         .isNotEmpty &&
                                                            //     userName !=
                                                            //         '') {
                                                            //   transactionRewardPointToSeller(
                                                            //       edSellerAmountController
                                                            //           .text
                                                            //           .trim(),
                                                            //       user_email.$);
                                                            //   print(
                                                            //       "........ Reward point transferred to seller successfull .......");
                                                            // } else {
                                                            //   print(
                                                            //       "........ Reward point transferred to seller Failed! .......");
                                                            // }
                                                          },
                                                          style: TextButton
                                                              .styleFrom(
                                                            padding:
                                                                EdgeInsets.zero,
                                                            backgroundColor: (_formKey
                                                                            .currentState
                                                                            ?.validate() ==
                                                                        true &&
                                                                    user_email.$
                                                                        .isNotEmpty &&
                                                                    user_email
                                                                            .$ !=
                                                                        '')
                                                                ? Color
                                                                    .fromRGBO(
                                                                        230,
                                                                        46,
                                                                        4,
                                                                        1)
                                                                : MyTheme
                                                                    .grey_153,
                                                            disabledBackgroundColor:
                                                                MyTheme
                                                                    .grey_153,
                                                            minimumSize: Size(
                                                              MediaQuery.of(
                                                                      context)
                                                                  .size
                                                                  .width,
                                                              50.0,
                                                            ),
                                                            shape:
                                                                RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          6.0),
                                                              side: BorderSide(
                                                                color: Colors
                                                                    .transparent,
                                                                width: 0.0,
                                                              ),
                                                            ),
                                                          ),
                                                          child: Text(
                                                            "Click to Transfer",
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    );
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Image.asset(
                                  "assets/transfer.png",
                                  color: Colors.white,
                                  height: 16,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  "Transfer To Seller",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.normal,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Working Code  "Transfer Now",
                          // GestureDetector(
                          //   onTap: () {
                          //     totalReferralPoints == 0
                          //         ? ToastComponent.showDialog(
                          //             "Total Referral Point 0",
                          //             gravity: Toast.center,
                          //             duration: Toast.lengthLong)
                          //         : showDialog(
                          //             context: context,
                          //             builder: (BuildContext context) {
                          //               return StatefulBuilder(
                          //                 builder:
                          //                     (BuildContext context, setState) {
                          //                   return Dialog(
                          //                     backgroundColor: Colors.white,
                          //                     insetPadding:
                          //                         EdgeInsets.symmetric(
                          //                             horizontal: 15),
                          //                     shape: RoundedRectangleBorder(
                          //                       borderRadius:
                          //                           BorderRadius.circular(10),
                          //                     ),
                          //                     child: Padding(
                          //                       padding: EdgeInsets.all(20),
                          //                       child: Form(
                          //                         key: _formKey,
                          //                         child: Column(
                          //                           crossAxisAlignment:
                          //                               CrossAxisAlignment
                          //                                   .start,
                          //                           mainAxisSize:
                          //                               MainAxisSize.min,
                          //                           children: [
                          //                             Row(
                          //                               mainAxisAlignment:
                          //                                   MainAxisAlignment
                          //                                       .spaceBetween,
                          //                               children: [
                          //                                 SizedBox.shrink(),
                          //                                 Text(
                          //                                   "Reward Transfer",
                          //                                   style: TextStyle(
                          //                                     color:
                          //                                         Colors.black,
                          //                                     fontWeight:
                          //                                         FontWeight
                          //                                             .bold,
                          //                                     fontSize: 16,
                          //                                   ),
                          //                                 ),
                          //                                 GestureDetector(
                          //                                   onTap: () {
                          //                                     Navigator.pop(
                          //                                         context);
                          //                                   },
                          //                                   child: Container(
                          //                                     padding:
                          //                                         EdgeInsets
                          //                                             .all(2),
                          //                                     decoration:
                          //                                         BoxDecoration(
                          //                                       color: Colors
                          //                                           .black,
                          //                                       borderRadius:
                          //                                           BorderRadius
                          //                                               .circular(
                          //                                                   20),
                          //                                     ),
                          //                                     child: Icon(
                          //                                       Icons.close,
                          //                                       size: 20,
                          //                                       color: Colors
                          //                                           .white,
                          //                                     ),
                          //                                   ),
                          //                                 ),
                          //                               ],
                          //                             ),
                          //                             SizedBox(height: 16),
                          //                             Text(
                          //                               "Amount",
                          //                               style: TextStyle(
                          //                                 color: Colors.black,
                          //                                 fontWeight:
                          //                                     FontWeight.normal,
                          //                                 fontSize: 14,
                          //                               ),
                          //                             ),
                          //                             SizedBox(height: 4),
                          //                             TextFormField(
                          //                               controller:
                          //                                   edAmountController,
                          //                               keyboardType:
                          //                                   TextInputType
                          //                                       .number,
                          //                               decoration:
                          //                                   InputDecoration(
                          //                                 hintText:
                          //                                     "Enter Amount",
                          //                                 hintStyle: TextStyle(
                          //                                     color: Colors.grey
                          //                                         .withOpacity(
                          //                                             0.6)),
                          //                                 border:
                          //                                     OutlineInputBorder(
                          //                                   borderRadius:
                          //                                       BorderRadius
                          //                                           .circular(
                          //                                               10),
                          //                                   borderSide:
                          //                                       BorderSide.none,
                          //                                 ),
                          //                                 fillColor: Colors.grey
                          //                                     .withOpacity(0.1),
                          //                                 filled: true,
                          //                               ),
                          //                               validator: (value) {
                          //                                 double amount =
                          //                                     double.tryParse(
                          //                                             value ??
                          //                                                 '') ??
                          //                                         0;
                          //                                 if (amount <= 0) {
                          //                                   return 'Amount must be greater than 0.';
                          //                                 } else if (amount %
                          //                                         500 !=
                          //                                     0) {
                          //                                   return 'Amount must be a multiple of 500.';
                          //                                 } else if (amount >
                          //                                     totalReferralPoints) {
                          //                                   return 'Amount exceeds available reward points.';
                          //                                 }
                          //                                 return null;
                          //                               },
                          //                               onChanged: (value) {
                          //                                 setState(() {});
                          //                               },
                          //                             ),
                          //                             SizedBox(height: 16),
                          //                             Text(
                          //                               "Sender number",
                          //                               style: TextStyle(
                          //                                 color: Colors.black,
                          //                                 fontWeight:
                          //                                     FontWeight.normal,
                          //                                 fontSize: 14,
                          //                               ),
                          //                             ),
                          //                             SizedBox(height: 4),
                          //                             Row(
                          //                               children: [
                          //                                 Container(
                          //                                   height: 55,
                          //                                   width: 55,
                          //                                   decoration:
                          //                                       BoxDecoration(
                          //                                     borderRadius:
                          //                                         BorderRadius
                          //                                             .circular(
                          //                                                 10),
                          //                                     color: Colors.grey
                          //                                         .withOpacity(
                          //                                             0.1),
                          //                                   ),
                          //                                   child: Center(
                          //                                     child: Text(
                          //                                       "+91",
                          //                                       style:
                          //                                           TextStyle(
                          //                                         color: Colors
                          //                                             .black,
                          //                                         fontWeight:
                          //                                             FontWeight
                          //                                                 .normal,
                          //                                         fontSize: 16,
                          //                                       ),
                          //                                     ),
                          //                                   ),
                          //                                 ),
                          //                                 SizedBox(width: 10),
                          //                                 Expanded(
                          //                                   child:
                          //                                       TextFormField(
                          //                                     controller:
                          //                                         edPhoneNumberController,
                          //                                     keyboardType:
                          //                                         TextInputType
                          //                                             .phone,
                          //                                     inputFormatters: [
                          //                                       FilteringTextInputFormatter
                          //                                           .digitsOnly,
                          //                                       LengthLimitingTextInputFormatter(
                          //                                           10),
                          //                                     ],
                          //                                     onChanged:
                          //                                         (text) {
                          //                                       senderPhoneNoVerify(
                          //                                               text.trim())
                          //                                           .then((_) {
                          //                                         setState(
                          //                                             () {});
                          //                                       });
                          //                                     },
                          //                                     decoration:
                          //                                         InputDecoration(
                          //                                       hintText:
                          //                                           "Sender Phone Number",
                          //                                       hintStyle: TextStyle(
                          //                                           color: Colors
                          //                                               .grey
                          //                                               .withOpacity(
                          //                                                   0.6)),
                          //                                       border:
                          //                                           OutlineInputBorder(
                          //                                         borderRadius:
                          //                                             BorderRadius
                          //                                                 .circular(
                          //                                                     10),
                          //                                         borderSide:
                          //                                             BorderSide
                          //                                                 .none,
                          //                                       ),
                          //                                       fillColor: Colors
                          //                                           .grey
                          //                                           .withOpacity(
                          //                                               0.1),
                          //                                       filled: true,
                          //                                     ),
                          //                                   ),
                          //                                 ),
                          //                               ],
                          //                             ),
                          //                             Text(
                          //                               userName.isNotEmpty
                          //                                   ? successMessageForMo
                          //                                           .isNotEmpty
                          //                                       ? successMessageForMo
                          //                                       : userName
                          //                                   : errorMessageForMo,
                          //                               style: TextStyle(
                          //                                 color: userName
                          //                                         .isNotEmpty
                          //                                     ? Colors.green
                          //                                     : Colors.red,
                          //                                 fontWeight:
                          //                                     FontWeight.bold,
                          //                                 fontSize: 14,
                          //                               ),
                          //                             ),
                          //                             Container(
                          //                               height: 45,
                          //                               margin: EdgeInsets.only(
                          //                                   top: 20),
                          //                               child: TextButton(
                          //                                 onPressed: () {
                          //                                   print(
                          //                                       "User : ${user_id.$.toInt()}");
                          //                                   if (_formKey.currentState
                          //                                               ?.validate() ==
                          //                                           true &&
                          //                                       userName
                          //                                           .isNotEmpty &&
                          //                                       userName !=
                          //                                           'No Name Found') {
                          //                                     transactionRewardPoint(
                          //                                         edAmountController
                          //                                             .text
                          //                                             .trim(),
                          //                                         "+91${edPhoneNumberController.text.trim()}");
                          //                                   } else {
                          //                                     print(
                          //                                         "Form is invalid or user name is invalid");
                          //                                   }
                          //                                 },
                          //                                 style: TextButton
                          //                                     .styleFrom(
                          //                                   padding:
                          //                                       EdgeInsets.zero,
                          //                                   backgroundColor: (_formKey
                          //                                                   .currentState
                          //                                                   ?.validate() ==
                          //                                               true &&
                          //                                           userName
                          //                                               .isNotEmpty &&
                          //                                           userName !=
                          //                                               '')
                          //                                       ? Color
                          //                                           .fromRGBO(
                          //                                               230,
                          //                                               46,
                          //                                               4,
                          //                                               1)
                          //                                       : MyTheme
                          //                                           .grey_153,
                          //                                   disabledBackgroundColor:
                          //                                       MyTheme
                          //                                           .grey_153,
                          //                                   minimumSize: Size(
                          //                                     MediaQuery.of(
                          //                                             context)
                          //                                         .size
                          //                                         .width,
                          //                                     50.0,
                          //                                   ),
                          //                                   shape:
                          //                                       RoundedRectangleBorder(
                          //                                     borderRadius:
                          //                                         BorderRadius
                          //                                             .circular(
                          //                                                 6.0),
                          //                                     side: BorderSide(
                          //                                       color: Colors
                          //                                           .transparent,
                          //                                       width: 0.0,
                          //                                     ),
                          //                                   ),
                          //                                 ),
                          //                                 child: Text(
                          //                                   "Click to Transfer",
                          //                                   style: TextStyle(
                          //                                     color:
                          //                                         Colors.white,
                          //                                     fontSize: 14,
                          //                                     fontWeight:
                          //                                         FontWeight
                          //                                             .w600,
                          //                                   ),
                          //                                 ),
                          //                               ),
                          //                             ),
                          //                           ],
                          //                         ),
                          //                       ),
                          //                     ),
                          //                   );
                          //                 },
                          //               );
                          //             },
                          //           );
                          //   },
                          //   child: Row(
                          //     mainAxisAlignment: MainAxisAlignment.end,
                          //     children: [
                          //       Image.asset(
                          //         "assets/transfer.png",
                          //         color: Colors.white,
                          //         height: 16,
                          //       ),
                          //       SizedBox(width: 6),
                          //       Text(
                          //       GestureDetector(
                          //                           //   onTap: () {
                          //                           //     totalReferralPoints == 0
                          //                           //         ? ToastComponent.showDialog(
                          //                           //             "Total Referral Point 0",
                          //                           //             gravity: Toast.center,
                          //                           //             duration: Toast.lengthLong)
                          //                           //         : showDialog(
                          //                           //             context: context,
                          //                           //             builder: (BuildContext context) {
                          //                           //               return StatefulBuilder(
                          //                           //                 builder:
                          //                           //                     (BuildContext context, setState) {
                          //                           //                   return Dialog(
                          //                           //                     backgroundColor: Colors.white,
                          //                           //                     insetPadding:
                          //                           //                         EdgeInsets.symmetric(
                          //                           //                             horizontal: 15),
                          //                           //                     shape: RoundedRectangleBorder(
                          //                           //                       borderRadius:
                          //                           //                           BorderRadius.circular(10),
                          //                           //                     ),
                          //                           //                     child: Padding(
                          //                           //                       padding: EdgeInsets.all(20),
                          //                           //                       child: Form(
                          //                           //                         key: _formKey,
                          //                           //                         child: Column(
                          //                           //                           crossAxisAlignment:
                          //                           //                               CrossAxisAlignment
                          //                           //                                   .start,
                          //                           //                           mainAxisSize:
                          //                           //                               MainAxisSize.min,
                          //                           //                           children: [
                          //                           //                             Row(
                          //                           //                               mainAxisAlignment:
                          //                           //                                   MainAxisAlignment
                          //                           //                                       .spaceBetween,
                          //                           //                               children: [
                          //                           //                                 SizedBox.shrink(),
                          //                           //                                 Text(
                          //                           //                                   "Reward Transfer",
                          //                           //                                   style: TextStyle(
                          //                           //                                     color:
                          //                           //                                         Colors.black,
                          //                           //                                     fontWeight:
                          //                           //                                         FontWeight
                          //                           //                                             .bold,
                          //                           //                                     fontSize: 16,
                          //                           //                                   ),
                          //                           //                                 ),
                          //                           //                                 GestureDetector(
                          //                           //                                   onTap: () {
                          //                           //                                     Navigator.pop(
                          //                           //                                         context);
                          //                           //                                   },
                          //                           //                                   child: Container(
                          //                           //                                     padding:
                          //                           //                                         EdgeInsets
                          //                           //                                             .all(2),
                          //                           //                                     decoration:
                          //                           //                                         BoxDecoration(
                          //                           //                                       color: Colors
                          //                           //                                           .black,
                          //                           //                                       borderRadius:
                          //                           //                                           BorderRadius
                          //                           //                                               .circular(
                          //                           //                                                   20),
                          //                           //                                     ),
                          //                           //                                     child: Icon(
                          //                           //                                       Icons.close,
                          //                           //                                       size: 20,
                          //                           //                                       color: Colors
                          //                           //                                           .white,
                          //                           //                                     ),
                          //                           //                                   ),
                          //                           //                                 ),
                          //                           //                               ],
                          //                           //                             ),
                          //                           //                             SizedBox(height: 16),
                          //                           //                             Text(
                          //                           //                               "Amount",
                          //                           //                               style: TextStyle(
                          //                           //                                 color: Colors.black,
                          //                           //                                 fontWeight:
                          //                           //                                     FontWeight.normal,
                          //                           //                                 fontSize: 14,
                          //                           //                               ),
                          //                           //                             ),
                          //                           //                             SizedBox(height: 4),
                          //                           //                             TextFormField(
                          //                           //                               controller:
                          //                           //                                   edAmountController,
                          //                           //                               keyboardType:
                          //                           //                                   TextInputType
                          //                           //                                       .number,
                          //                           //                               decoration:
                          //                           //                                   InputDecoration(
                          //                           //                                 hintText:
                          //                           //                                     "Enter Amount",
                          //                           //                                 hintStyle: TextStyle(
                          //                           //                                     color: Colors.grey
                          //                           //                                         .withOpacity(
                          //                           //                                             0.6)),
                          //                           //                                 border:
                          //                           //                                     OutlineInputBorder(
                          //                           //                                   borderRadius:
                          //                           //                                       BorderRadius
                          //                           //                                           .circular(
                          //                           //                                               10),
                          //                           //                                   borderSide:
                          //                           //                                       BorderSide.none,
                          //                           //                                 ),
                          //                           //                                 fillColor: Colors.grey
                          //                           //                                     .withOpacity(0.1),
                          //                           //                                 filled: true,
                          //                           //                               ),
                          //                           //                               validator: (value) {
                          //                           //                                 double amount =
                          //                           //                                     double.tryParse(
                          //                           //                                             value ??
                          //                           //                                                 '') ??
                          //                           //                                         0;
                          //                           //                                 if (amount <= 0) {
                          //                           //                                   return 'Amount must be greater than 0.';
                          //                           //                                 } else if (amount %
                          //                           //                                         500 !=
                          //                           //                                     0) {
                          //                           //                                   return 'Amount must be a multiple of 500.';
                          //                           //                                 } else if (amount >
                          //                           //                                     totalReferralPoints) {
                          //                           //                                   return 'Amount exceeds available reward points.';
                          //                           //                                 }
                          //                           //                                 return null;
                          //                           //                               },
                          //                           //                               onChanged: (value) {
                          //                           //                                 setState(() {});
                          //                           //                               },
                          //                           //                             ),
                          //                           //                             SizedBox(height: 16),
                          //                           //                             Text(
                          //                           //                               "Sender number",
                          //                           //                               style: TextStyle(
                          //                           //                                 color: Colors.black,
                          //                           //                                 fontWeight:
                          //                           //                                     FontWeight.normal,
                          //                           //                                 fontSize: 14,
                          //                           //                               ),
                          //                           //                             ),
                          //                           //                             SizedBox(height: 4),
                          //                           //                             Row(
                          //                           //                               children: [
                          //                           //                                 Container(
                          //                           //                                   height: 55,
                          //                           //                                   width: 55,
                          //                           //                                   decoration:
                          //                           //                                       BoxDecoration(
                          //                           //                                     borderRadius:
                          //                           //                                         BorderRadius
                          //                           //                                             .circular(
                          //                           //                                                 10),
                          //                           //                                     color: Colors.grey
                          //                           //                                         .withOpacity(
                          //                           //                                             0.1),
                          //                           //                                   ),
                          //                           //                                   child: Center(
                          //                           //                                     child: Text(
                          //                           //                                       "+91",
                          //                           //                                       style:
                          //                           //                                           TextStyle(
                          //                           //                                         color: Colors
                          //                           //                                             .black,
                          //                           //                                         fontWeight:
                          //                           //                                             FontWeight
                          //                           //                                                 .normal,
                          //                           //                                         fontSize: 16,
                          //                           //                                       ),
                          //                           //                                     ),
                          //                           //                                   ),
                          //                           //                                 ),
                          //                           //                                 SizedBox(width: 10),
                          //                           //                                 Expanded(
                          //                           //                                   child:
                          //                           //                                       TextFormField(
                          //                           //                                     controller:
                          //                           //                                         edPhoneNumberController,
                          //                           //                                     keyboardType:
                          //                           //                                         TextInputType
                          //                           //                                             .phone,
                          //                           //                                     inputFormatters: [
                          //                           //                                       FilteringTextInputFormatter
                          //                           //                                           .digitsOnly,
                          //                           //                                       LengthLimitingTextInputFormatter(
                          //                           //                                           10),
                          //                           //                                     ],
                          //                           //                                     onChanged:
                          //                           //                                         (text) {
                          //                           //                                       senderPhoneNoVerify(
                          //                           //                                               text.trim())
                          //                           //                                           .then((_) {
                          //                           //                                         setState(
                          //                           //                                             () {});
                          //                           //                                       });
                          //                           //                                     },
                          //                           //                                     decoration:
                          //                           //                                         InputDecoration(
                          //                           //                                       hintText:
                          //                           //                                           "Sender Phone Number",
                          //                           //                                       hintStyle: TextStyle(
                          //                           //                                           color: Colors
                          //                           //                                               .grey
                          //                           //                                               .withOpacity(
                          //                           //                                                   0.6)),
                          //                           //                                       border:
                          //                           //                                           OutlineInputBorder(
                          //                           //                                         borderRadius:
                          //                           //                                             BorderRadius
                          //                           //                                                 .circular(
                          //                           //                                                     10),
                          //                           //                                         borderSide:
                          //                           //                                             BorderSide
                          //                           //                                                 .none,
                          //                           //                                       ),
                          //                           //                                       fillColor: Colors
                          //                           //                                           .grey
                          //                           //                                           .withOpacity(
                          //                           //                                               0.1),
                          //                           //                                       filled: true,
                          //                           //                                     ),
                          //                           //                                   ),
                          //                           //                                 ),
                          //                           //                               ],
                          //                           //                             ),
                          //                           //                             Text(
                          //                           //                               userName.isNotEmpty
                          //                           //                                   ? successMessageForMo
                          //                           //                                           .isNotEmpty
                          //                           //                                       ? successMessageForMo
                          //                           //                                       : userName
                          //                           //                                   : errorMessageForMo,
                          //                           //                               style: TextStyle(
                          //                           //                                 color: userName
                          //                           //                                         .isNotEmpty
                          //                           //                                     ? Colors.green
                          //                           //                                     : Colors.red,
                          //                           //                                 fontWeight:
                          //                           //                                     FontWeight.bold,
                          //                           //                                 fontSize: 14,
                          //                           //                               ),
                          //                           //                             ),
                          //                           //                             Container(
                          //                           //                               height: 45,
                          //                           //                               margin: EdgeInsets.only(
                          //                           //                                   top: 20),
                          //                           //                               child: TextButton(
                          //                           //                                 onPressed: () {
                          //                           //                                   print(
                          //                           //                                       "User : ${user_id.$.toInt()}");
                          //                           //                                   if (_formKey.currentState
                          //                           //                                               ?.validate() ==
                          //                           //                                           true &&
                          //                           //                                       userName
                          //                           //                                           .isNotEmpty &&
                          //                           //                                       userName !=
                          //                           //                                           'No Name Found') {
                          //                           //                                     transactionRewardPoint(
                          //                           //                                         edAmountController
                          //                           //                                             .text
                          //                           //                                             .trim(),
                          //                           //                                         "+91${edPhoneNumberController.text.trim()}");
                          //                           //                                   } else {
                          //                           //                                     print(
                          //                           //                                         "Form is invalid or user name is invalid");
                          //                           //                                   }
                          //                           //                                 },
                          //                           //                                 style: TextButton
                          //                           //                                     .styleFrom(
                          //                           //                                   padding:
                          //                           //                                       EdgeInsets.zero,
                          //                           //                                   backgroundColor: (_formKey
                          //                           //                                                   .currentState
                          //                           //                                                   ?.validate() ==
                          //                           //                                               true &&
                          //                           //                                           userName
                          //                           //                                               .isNotEmpty &&
                          //                           //                                           userName !=
                          //                           //                                               '')
                          //                           //                                       ? Color
                          //                           //                                           .fromRGBO(
                          //                           //                                               230,
                          //                           //                                               46,
                          //                           //                                               4,
                          //                           //                                               1)
                          //                           //                                       : MyTheme
                          //                           //                                           .grey_153,
                          //                           //                                   disabledBackgroundColor:
                          //                           //                                       MyTheme
                          //                           //                                           .grey_153,
                          //                           //                                   minimumSize: Size(
                          //                           //                                     MediaQuery.of(
                          //                           //                                             context)
                          //                           //                                         .size
                          //                           //                                         .width,
                          //                           //                                     50.0,
                          //                           //                                   ),
                          //                           //                                   shape:
                          //                           //                                       RoundedRectangleBorder(
                          //                           //                                     borderRadius:
                          //                           //                                         BorderRadius
                          //                           //                                             .circular(
                          //                           //                                                 6.0),
                          //                           //                                     side: BorderSide(
                          //                           //                                       color: Colors
                          //                           //                                           .transparent,
                          //                           //                                       width: 0.0,
                          //                           //                                     ),
                          //                           //                                   ),
                          //                           //                                 ),
                          //                           //                                 child: Text(
                          //                           //                                   "Click to Transfer",
                          //                           //                                   style: TextStyle(
                          //                           //                                     color:
                          //                           //                                         Colors.white,
                          //                           //                                     fontSize: 14,
                          //                           //                                     fontWeight:
                          //                           //                                         FontWeight
                          //                           //                                             .w600,
                          //                           //                                   ),
                          //                           //                                 ),
                          //                           //                               ),
                          //                           //                             ),
                          //                           //                           ],
                          //                           //                         ),
                          //                           //                       ),
                          //                           //                     ),
                          //                           //                   );
                          //                           //                 },
                          //                           //               );
                          //                           //             },
                          //                           //           );
                          //                           //   },
                          //                           //   child: Row(
                          //                           //     mainAxisAlignment: MainAxisAlignment.end,
                          //                           //     children: [
                          //                           //       Image.asset(
                          //                           //         "assets/transfer.png",
                          //                           //         color: Colors.white,
                          //                           //         height: 16,
                          //                           //       ),
                          //                           //       SizedBox(width: 6),
                          //                           //       Text(
                          //                           //         "Transfer Now",
                          //                           //         style: TextStyle(
                          //                           //           color: Colors.white,
                          //                           //           fontWeight: FontWeight.normal,
                          //                           //           fontSize: 14,
                          //                           //         ),
                          //                           //       ),
                          //                           //     ],
                          //                           //   ),
                          //                           // ),  "Transfer Now",
                          //         style: TextStyle(
                          //           color: Colors.white,
                          //           fontWeight: FontWeight.normal,
                          //           fontSize: 14,
                          //         ),
                          //       ),
                          //     ],
                          //   ),
                          // ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // referralTransactionList.isNotEmpty
          //     ? referralTransactionList.first.senderName == user_id.$
          //         ? Container(
          //             margin: EdgeInsets.only(top: 20),
          //             padding:
          //                 EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          //             decoration:
          //                 BoxDecoration(color: Colors.yellow.withOpacity(0.2)),
          //             child: Column(
          //               crossAxisAlignment: CrossAxisAlignment.start,
          //               children: [
          //                 Row(
          //                   crossAxisAlignment: CrossAxisAlignment.center,
          //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //                   children: [
          //                     Text(
          //                       "Transactions",
          //                       style: TextStyle(
          //                         color: Colors.black,
          //                         fontWeight: FontWeight.bold,
          //                         fontSize: 16,
          //                       ),
          //                     ),
          //                     Row(
          //                       children: [
          //                         Text(
          //                           "Details",
          //                           style: TextStyle(
          //                             color: Colors.black,
          //                             fontWeight: FontWeight.normal,
          //                             fontSize: 14,
          //                           ),
          //                         ),
          //                         Icon(
          //                           Icons.keyboard_arrow_down_rounded,
          //                           size: 28,
          //                         ),
          //                       ],
          //                     ),
          //                   ],
          //                 ),
          //                 SizedBox(height: 14),
          //                 Row(
          //                   children: [
          //                     Container(
          //                       height: 26,
          //                       width: 26,
          //                       margin: EdgeInsets.only(right: 16),
          //                       padding: EdgeInsets.all(5),
          //                       decoration: BoxDecoration(
          //                         borderRadius: BorderRadius.circular(30),
          //                         color: Color(0xFFFFBF00),
          //                       ),
          //                       child: Image.asset(
          //                         "assets/icon_profile.png",
          //                         color: Colors.white.withOpacity(0.8),
          //                       ),
          //                     ),
          //                     Column(
          //                       crossAxisAlignment: CrossAxisAlignment.start,
          //                       children: [
          //                         Text(
          //                           referralTransactionList.isNotEmpty
          //                               ? (referralTransactionList.first.name ??
          //                                   referralTransactionList
          //                                       .first.receiverName ??
          //                                   "No Name")
          //                               : "Referral Name",
          //                           style: TextStyle(
          //                             color: Colors.black,
          //                             fontWeight: FontWeight.bold,
          //                             fontSize: 13,
          //                           ),
          //                         ),
          //                         Text(
          //                           referralTransactionList.isNotEmpty
          //                               ? formatDateTime(referralTransactionList
          //                                       .first.dateAndTime ??
          //                                   "${referralTransactionList.first.createdAt}")
          //                               : "Date And Time",
          //                           style: TextStyle(
          //                             color: Colors.black,
          //                             fontSize: 11,
          //                             fontWeight: FontWeight.normal,
          //                           ),
          //                         ),
          //                       ],
          //                     ),
          //                     Spacer(),
          //                     Row(
          //                       children: [
          //                         Text(
          //                           (referralTransactionList
          //                                           .first.sharingRewardPoint !=
          //                                       null &&
          //                                   referralTransactionList
          //                                           .first.sharingRewardPoint! >
          //                                       0)
          //                               ? "-"
          //                               : "+",
          //                           style: TextStyle(
          //                             fontSize: 18,
          //                             color: (referralTransactionList.first
          //                                             .sharingRewardPoint !=
          //                                         null &&
          //                                     referralTransactionList.first
          //                                             .sharingRewardPoint! >
          //                                         0)
          //                                 ? Colors.red
          //                                 : Colors.green,
          //                             fontWeight: FontWeight.bold,
          //                           ),
          //                         ),
          //                         SizedBox(width: 4),
          //                         Text(
          //                           "${referralTransactionList.first.referralPoint ?? referralTransactionList.first.sharingRewardPoint ?? 0}",
          //                           style: TextStyle(
          //                             fontSize: 13,
          //                             color: (referralTransactionList.first
          //                                             .sharingRewardPoint !=
          //                                         null &&
          //                                     referralTransactionList.first
          //                                             .sharingRewardPoint! >
          //                                         0)
          //                                 ? Colors.red
          //                                 : Colors.green,
          //                             fontWeight: FontWeight.bold,
          //                           ),
          //                         ),
          //                       ],
          //                     ),
          //                   ],
          //                 ),
          //                 Align(
          //                   alignment: Alignment.bottomRight,
          //                   child: GestureDetector(
          //                     onTap: () {
          //                       Navigator.push(
          //                         context,
          //                         MaterialPageRoute(
          //                           builder: (context) => AllReferralListView(
          //                             referralTransactionList:
          //                                 referralTransactionList,
          //                             isLoading: isLoading,
          //                             totalReferralPoints: totalReferralPoints,
          //                             errorMessage: errorMessageForMo,
          //                           ),
          //                         ),
          //                       );
          //                     },
          //                     child: Text(
          //                       "Show All",
          //                       style: TextStyle(
          //                         color: Colors.blue,
          //                         decoration: TextDecoration.underline,
          //                         decorationColor: Colors.blue,
          //                         fontWeight: FontWeight.normal,
          //                         fontSize: 13,
          //                       ),
          //                     ),
          //                   ),
          //                 ),
          //               ],
          //             ),
          //           )
          //         : Container(
          //             margin: EdgeInsets.only(top: 20),
          //             padding:
          //                 EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          //             decoration:
          //                 BoxDecoration(color: Colors.yellow.withOpacity(0.2)),
          //             child: Column(
          //               crossAxisAlignment: CrossAxisAlignment.start,
          //               children: [
          //                 Row(
          //                   crossAxisAlignment: CrossAxisAlignment.center,
          //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //                   children: [
          //                     Text(
          //                       "Transactions",
          //                       style: TextStyle(
          //                         color: Colors.black,
          //                         fontWeight: FontWeight.bold,
          //                         fontSize: 16,
          //                       ),
          //                     ),
          //                     Row(
          //                       children: [
          //                         Text(
          //                           "Details",
          //                           style: TextStyle(
          //                             color: Colors.black,
          //                             fontWeight: FontWeight.normal,
          //                             fontSize: 14,
          //                           ),
          //                         ),
          //                         Icon(
          //                           Icons.keyboard_arrow_down_rounded,
          //                           size: 28,
          //                         ),
          //                       ],
          //                     ),
          //                   ],
          //                 ),
          //                 SizedBox(height: 14),
          //                 Row(
          //                   children: [
          //                     Container(
          //                       height: 26,
          //                       width: 26,
          //                       margin: EdgeInsets.only(right: 16),
          //                       padding: EdgeInsets.all(5),
          //                       decoration: BoxDecoration(
          //                         borderRadius: BorderRadius.circular(30),
          //                         color: Color(0xFFFFBF00),
          //                       ),
          //                       child: Image.asset(
          //                         "assets/icon_profile.png",
          //                         color: Colors.white.withOpacity(0.8),
          //                       ),
          //                     ),
          //                     Column(
          //                       crossAxisAlignment: CrossAxisAlignment.start,
          //                       children: [
          //                         Text(
          //                           referralTransactionList.isNotEmpty
          //                               ? (referralTransactionList
          //                                       .first.senderName ??
          //                                   "No Name")
          //                               : "Referral Name",
          //                           style: TextStyle(
          //                             color: Colors.black,
          //                             fontWeight: FontWeight.bold,
          //                             fontSize: 13,
          //                           ),
          //                         ),
          //                         Text(
          //                           referralTransactionList.isNotEmpty
          //                               ? formatDateTime(
          //                                   "${referralTransactionList.first.createdAt}")
          //                               : "Date And Time",
          //                           style: TextStyle(
          //                             color: Colors.black,
          //                             fontSize: 11,
          //                             fontWeight: FontWeight.normal,
          //                           ),
          //                         ),
          //                       ],
          //                     ),
          //                     Spacer(),
          //                     Row(
          //                       children: [
          //                         Text(
          //                           "+${referralTransactionList.first.sharingRewardPoint}",
          //                           style: TextStyle(
          //                             fontSize: 13,
          //                             color: Colors.green,
          //                             fontWeight: FontWeight.bold,
          //                           ),
          //                         ),
          //                       ],
          //                     ),
          //                   ],
          //                 ),
          //                 Align(
          //                   alignment: Alignment.bottomRight,
          //                   child: GestureDetector(
          //                     onTap: () {
          //                       Navigator.push(
          //                         context,
          //                         MaterialPageRoute(
          //                           builder: (context) => AllReferralListView(
          //                             referralTransactionList:
          //                                 referralTransactionList,
          //                             isLoading: isLoading,
          //                             totalReferralPoints: totalReferralPoints,
          //                             errorMessage: errorMessageForMo,
          //                           ),
          //                         ),
          //                       );
          //                     },
          //                     child: Text(
          //                       "Show All",
          //                       style: TextStyle(
          //                         color: Colors.blue,
          //                         decoration: TextDecoration.underline,
          //                         decorationColor: Colors.blue,
          //                         fontWeight: FontWeight.normal,
          //                         fontSize: 13,
          //                       ),
          //                     ),
          //                   ),
          //                 ),
          //               ],
          //             ),
          //           )
          //     : SizedBox.shrink(),

          referralTransactionList.isNotEmpty
              ? Container(
                  margin: EdgeInsets.only(top: 20),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration:
                      BoxDecoration(color: Colors.yellow.withOpacity(0.2)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Transactions",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                "Details",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.normal,
                                  fontSize: 14,
                                ),
                              ),
                              Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: 28,
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 14),
                      Row(
                        children: [
                          Container(
                            height: 26,
                            width: 26,
                            margin: EdgeInsets.only(right: 16),
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: Color(0xFFFFBF00),
                            ),
                            child: Image.asset(
                              "assets/icon_profile.png",
                              color: Colors.white.withOpacity(0.8),
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                referralTransactionList.isNotEmpty
                                    ? (referralTransactionList.first.name ??
                                        referralTransactionList
                                            .first.receiverName ??
                                        "No Name")
                                    : "Referral Name",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                referralTransactionList.isNotEmpty
                                    ? formatDateTime(referralTransactionList
                                            .first.dateAndTime ??
                                        "${referralTransactionList.first.createdAt}")
                                    : "Date And Time",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 11,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Row(
                            children: [
                              Text(
                                (referralTransactionList
                                                .first.sharingRewardPoint !=
                                            null &&
                                        referralTransactionList
                                                .first.sharingRewardPoint! >
                                            0)
                                    ? "-"
                                    : "+",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: (referralTransactionList
                                                  .first.sharingRewardPoint !=
                                              null &&
                                          referralTransactionList
                                                  .first.sharingRewardPoint! >
                                              0)
                                      ? Colors.red
                                      : Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 4),
                              Text(
                                "${referralTransactionList.first.referralPoint ?? referralTransactionList.first.sharingRewardPoint ?? 0}",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: (referralTransactionList
                                                  .first.sharingRewardPoint !=
                                              null &&
                                          referralTransactionList
                                                  .first.sharingRewardPoint! >
                                              0)
                                      ? Colors.red
                                      : Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AllReferralListView(
                                  referralTransactionList:
                                      referralTransactionList,
                                  isLoading: isLoading,
                                  totalReferralPoints: totalReferralPoints,
                                  // errorMessage: errorMessage,
                                ),
                              ),
                            );
                          },
                          child: Text(
                            "Show All",
                            style: TextStyle(
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                              decorationColor: Colors.blue,
                              fontWeight: FontWeight.normal,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : SizedBox.shrink(),
          Container(
            margin:
                EdgeInsets.only(top: 20) + EdgeInsets.symmetric(horizontal: 15),
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 15),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Color(0xFFFFBF00).withOpacity(0.6)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: 36,
                  width: 36,
                  margin: EdgeInsets.only(right: 16),
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(36),
                    color: Colors.white,
                  ),
                  child: Image.asset(
                    "assets/icon_share.png",
                    color: Colors.blue,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      user_name.$,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      referral_code.$,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.normal,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
                Spacer(),
                // GestureDetector(
                //   onTap: () async {
                //     try {
                //       String shortLink =
                //           await DynamicLinkProvider()
                //           //.createKink(referral_code.$);
                //           .createKink(referral_code.$);
                //       print(shortLink);
                //     } catch (e) {
                //       print("Error: $e");
                //     }
                //     // final String referralCode = referral_code.$;
                //     // final String linkToShare =
                //     //     'I'm inviting you to use BestMart, a platform that connects you with nearby sellers and businesses for all your needs. Here's my code ( *$referralCode* ) – just enter it when you sign up. For every successful referral, you will receive 51 Reward Points. Start exploring now! \nApp Link: https://bestmart.in/ \n📞 Contact: 99888 22888';
                //     // Share.share('Application link: $linkToShare');
                //   },
                //   child: Text(
                //     "Share",
                //     style: TextStyle(
                //       color: Colors.blue,
                //       fontWeight: FontWeight.w500,
                //       fontSize: 14,
                //     ),
                //   ),
                // ),
                GestureDetector(
                  onTap: () async {
                    // Build your referral message directly
                    final String referralCode = referral_code.$;

                    // Generate referral URL using the service
                    final String referralUrl =
                        ReferralService.generateShareableReferralUrl(
                            referralCode);

                    final String message = '''
I'm inviting you to use BestMart, a platform that connects you with nearby sellers and businesses for all your needs.
Here's my code: $referralCode – just enter it when you sign up.
For every successful referral, you will receive 51 Reward Points.

Install App: $referralUrl
''';

                    // Open system share sheet
                    await Share.share(message);
                  },
                  // onTap: () async {
                  //   try {
                  //     String shortLink = await DynamicLinkProvider()
                  //         .createLink(referral_code.$);
                  //     print(shortLink);
                  //     print("shortLink");
                  //     final String linkToShare =
                  //         'I’m inviting you to use BestMart, a platform that connects you with nearby sellers and businesses for all your needs. Here’s my code ( ${referral_code.$}) – just enter it when you sign up. For every successful referral, you will receive 51 Reward Points.';
                  //     Share.share(
                  //         '$linkToShare \nReferral Code Link: $shortLink');
                  //   } catch (e) {
                  //     print("Error: $e");
                  //   }
                  // },
                  child: Text(
                    "Share",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => ContactListScreen(
                    mobileDeviceContactsList: mobileDeviceContactsList,
                  ),
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15) +
                  EdgeInsets.only(top: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Send Invitation",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Icon(
                    Icons.search,
                    size: 32,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.only(bottom: 30, top: 14) +
                  EdgeInsets.symmetric(horizontal: 20),
              itemCount: mobileDeviceContactsList.length,
              itemBuilder: (context, index) {
                final contact = mobileDeviceContactsList[index];
                String displayName = contact.displayName?.trim() ?? 'Unknown';
                String initial = '';
                if (displayName.isNotEmpty &&
                    !RegExp(r'^[0-9+]').hasMatch(displayName)) {
                  initial = displayName[0].toUpperCase();
                } else if (displayName.isNotEmpty &&
                    RegExp(r'^[0-9]').hasMatch(displayName)) {
                  initial = displayName[0];
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          height: 36,
                          width: 36,
                          margin: EdgeInsets.only(right: 16),
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(36),
                            color: _getInitialColor(initial),
                          ),
                          child: initial.isNotEmpty
                              ? Center(
                                  child: Text(
                                    initial,
                                    style: TextStyle(color: Colors.white),
                                  ),
                                )
                              : Icon(
                                  Icons.person,
                                  color: Colors.white,
                                ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                displayName,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                contact.phones?.map((e) => e.value).join(' ') ??
                                    '',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.normal,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 2),
                        Spacer(),
                        GestureDetector(
                          onTap: () async {
                            // Build your referral message directly
                            final String referralCode = referral_code.$;

                            // Generate referral URL using the service
                            final String referralUrl =
                                ReferralService.generateShareableReferralUrl(
                                    referralCode);

                            final String message = '''
I'm inviting you to use BestMart, a platform that connects you with nearby sellers and businesses for all your needs.
Here's my code: $referralCode – just enter it when you sign up.
For every successful referral, you will receive 51 Reward Points.

Install App: $referralUrl
''';

                            // Open system share sheet
                            await Share.share(message);
                          },

                          // onTap: () async {
                          //   try {
                          //     String shortLink = await DynamicLinkProvider()
                          //         .createLink(referral_code.$);
                          //     print(shortLink);
                          //     _inviteContact(contact, shortLink);
                          //   } catch (e) {
                          //     print("Error: $e");
                          //   }
                          //   // // final phoneNumber = contact.phones
                          //   // //     ?.map((e) => e.value?.replaceAll(RegExp(r'\D'), ''))
                          //   // //     .join('') ??
                          //   // //     '';
                          //   // // _sendSMSInvite(phoneNumber);
                          //   // _inviteContact(contact);
                          // },
                          child: Text(
                            "Invite",
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        // GestureDetector(
                        //   onTap: () async {
                        //     try {
                        //       String shortLink =
                        //           await DynamicLinkProvider()
                        //               .createKink(referral_code.$);
                        //       print(shortLink);
                        //     } catch (e) {
                        //       print("Error: $e");
                        //     }
                        //   },
                        //   child: Text(
                        //     "Invite",
                        //     style: TextStyle(
                        //       color: Colors.blue,
                        //       fontWeight: FontWeight.w500,
                        //       fontSize: 14,
                        //     ),
                        //   ),
                        // ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Divider(),
                    ),
                  ],
                );
              },
            ),
          ),
          // Contact Loader Old code //
          // isLoadingCircular
          //     ? Center(
          //         child: Padding(
          //         padding: const EdgeInsets.only(top: 30),
          //         child: CircularProgressIndicator(),
          //       ))
          //     : mobileDeviceContactsList.isEmpty
          //         ? Center(
          //             child: Padding(
          //             padding: const EdgeInsets.only(top: 30),
          //             child: Text(
          //               noContactMsg,
          //               style: TextStyle(fontSize: 18, color: Colors.red),
          //             ),
          //           )) // If no contacts after 1 minute, show the message
          //         : Expanded(
          //             child: ListView.builder(
          //               padding: EdgeInsets.only(bottom: 30, top: 14) +
          //                   EdgeInsets.symmetric(horizontal: 20),
          //               itemCount: mobileDeviceContactsList.length,
          //               itemBuilder: (context, index) {
          //                 final contact = mobileDeviceContactsList[index];
          //                 String displayName =
          //                     contact.displayName?.trim() ?? 'Unknown';
          //                 String initial = '';
          //                 if (displayName.isNotEmpty &&
          //                     !RegExp(r'^[0-9+]').hasMatch(displayName)) {
          //                   initial = displayName[0].toUpperCase();
          //                 } else if (displayName.isNotEmpty &&
          //                     RegExp(r'^[0-9]').hasMatch(displayName)) {
          //                   initial = displayName[0];
          //                 }
          //                 return Column(
          //                   crossAxisAlignment: CrossAxisAlignment.start,
          //                   children: [
          //                     Row(
          //                       crossAxisAlignment: CrossAxisAlignment.center,
          //                       children: [
          //                         Container(
          //                           height: 36,
          //                           width: 36,
          //                           margin: EdgeInsets.only(right: 16),
          //                           padding: EdgeInsets.all(8),
          //                           decoration: BoxDecoration(
          //                             borderRadius: BorderRadius.circular(36),
          //                             color: _getInitialColor(initial),
          //                           ),
          //                           child: initial.isNotEmpty
          //                               ? Center(
          //                                   child: Text(
          //                                     initial,
          //                                     style: TextStyle(
          //                                         color: Colors.white),
          //                                   ),
          //                                 )
          //                               : Icon(
          //                                   Icons.person,
          //                                   color: Colors.white,
          //                                 ),
          //                         ),
          //                         Expanded(
          //                           child: Column(
          //                             crossAxisAlignment:
          //                                 CrossAxisAlignment.start,
          //                             mainAxisAlignment:
          //                                 MainAxisAlignment.center,
          //                             children: [
          //                               Text(
          //                                 displayName,
          //                                 style: TextStyle(
          //                                   color: Colors.black,
          //                                   fontWeight: FontWeight.bold,
          //                                   fontSize: 14,
          //                                 ),
          //                               ),
          //                               Text(
          //                                 contact.phones
          //                                         ?.map((e) => e.value)
          //                                         .join(' ') ??
          //                                     '',
          //                                 style: TextStyle(
          //                                   color: Colors.black,
          //                                   fontWeight: FontWeight.normal,
          //                                   fontSize: 13,
          //                                 ),
          //                               ),
          //                             ],
          //                           ),
          //                         ),
          //                         SizedBox(width: 2),
          //                         Spacer(),
          //                         GestureDetector(
          //                           onTap: () async {
          //                             try {
          //                               String shortLink =
          //                                   await DynamicLinkProvider()
          //                                       .createLink(referral_code.$);
          //                               print(shortLink);
          //                               _inviteContact(contact, shortLink);
          //                             } catch (e) {
          //                               print("Error: $e");
          //                             }
          //                             // // final phoneNumber = contact.phones
          //                             // //     ?.map((e) => e.value?.replaceAll(RegExp(r'\D'), ''))
          //                             // //     .join('') ??
          //                             // //     '';
          //                             // // _sendSMSInvite(phoneNumber);
          //                             // _inviteContact(contact);
          //                           },
          //                           child: Text(
          //                             "Invite",
          //                             style: TextStyle(
          //                               color: Colors.blue,
          //                               fontWeight: FontWeight.w500,
          //                               fontSize: 14,
          //                             ),
          //                           ),
          //                         ),
          //                         // GestureDetector(
          //                         //   onTap: () async {
          //                         //     try {
          //                         //       String shortLink =
          //                         //           await DynamicLinkProvider()
          //                         //               .createKink(referral_code.$);
          //                         //       print(shortLink);
          //                         //     } catch (e) {
          //                         //       print("Error: $e");
          //                         //     }
          //                         //   },
          //                         //   child: Text(
          //                         //     "Invite",
          //                         //     style: TextStyle(
          //                         //       color: Colors.blue,
          //                         //       fontWeight: FontWeight.w500,
          //                         //       fontSize: 14,
          //                         //     ),
          //                         //   ),
          //                         // ),
          //                       ],
          //                     ),
          //                     Padding(
          //                       padding:
          //                           const EdgeInsets.symmetric(vertical: 5),
          //                       child: Divider(),
          //                     ),
          //                   ],
          //                 );
          //               },
          //             ),
          //           ),
        ],
      ),
    ));
  }

  void _inviteContact(Contact contact, String shortLink) {
    final phoneNumber = contact.phones
            ?.map((e) => e.value?.replaceAll(RegExp(r'\D'), ''))
            .join('') ??
        '';

    if (phoneNumber.isNotEmpty) {
      _sendWhatsAppInvite(phoneNumber, shortLink);
    } else {
      _sendSMSInvite(phoneNumber, shortLink);
    }
  }

  void _sendWhatsAppInvite(String phoneNumber, String shortLink) async {
    final String referralCode = referral_code.$;
    final String message =
        "I’m inviting you to use BestMart, a platform that connects you with nearby sellers and businesses for all your needs. Here’s my code ($referralCode) – just enter it when you sign up. For every successful referral, you will receive 51 Reward Points.\nReferral Code Link: $shortLink";

    final url =
        'https://wa.me/${phoneNumber}?text=${Uri.encodeComponent(message)}';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      _sendSMSInvite(phoneNumber, shortLink);
    }
  }

  void _sendSMSInvite(String phoneNumber, String shortLink) async {
    final String referralCode = referral_code.$;
    final String message =
        "I’m inviting you to use BestMart, a platform that connects you with nearby sellers and businesses for all your needs. Here’s my code ($referralCode) – just enter it when you sign up. For every successful referral, you will receive 51 Reward Points.\nReferral Code Link: $shortLink";

    final url = 'sms:${phoneNumber}?body=${Uri.encodeComponent(message)}';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  // void _inviteContact(Contact contact) {
  //   final phoneNumber = contact.phones
  //           ?.map((e) => e.value?.replaceAll(RegExp(r'\D'), ''))
  //           .join('') ??
  //       '';
  //
  //   if (phoneNumber.isNotEmpty) {
  //     _sendWhatsAppInvite(phoneNumber);
  //   } else {
  //     _sendSMSInvite(phoneNumber);
  //   }
  // }

  // void _sendWhatsAppInvite(String phoneNumber) async {
  //   final String referralCode = referral_code.$;
  //   final String message =
  //       "I’m inviting you to use BestMart, a platform that connects you with nearby sellers and businesses for all your needs. Here’s my code ( *$referralCode* ) – just enter it when you sign up. For every successful referral, you will receive 51 Reward Points. Start exploring now! \nApp Link: https://play.google.com/store/apps/details?id=in.co.bestone \n📞 Contact: 99888 22888";
  //   final url =
  //       'https://wa.me/${phoneNumber}?text=${Uri.encodeComponent(message)}';
  //   if (await canLaunch(url)) {
  //     await launch(url);
  //   } else {
  //     _sendSMSInvite(phoneNumber);
  //   }
  // }
  //
  // void _sendSMSInvite(String phoneNumber) async {
  //   final String referralCode = referral_code.$;
  //   final String message =
  //       "I’m inviting you to use BestMart, a platform that connects you with nearby sellers and businesses for all your needs. Here’s my code ( *$referralCode* ) – just enter it when you sign up. For every successful referral, you will receive 51 Reward Points. Start exploring now! \nApp Link: https://play.google.com/store/apps/details?id=in.co.bestone \n📞 Contact: 99888 22888";
  //   final url = 'sms:${phoneNumber}?body=${Uri.encodeComponent(message)}';
  //   if (await canLaunch(url)) {
  //     await launch(url);
  //   } else {
  //     throw 'Could not launch $url';
  //   }
  // }

  void _showError(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}
