// import 'package:active_ecommerce_flutter/data_model/referra_trans_list_master.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
//
// import '../helpers/shared_value_helper.dart';
//
// class AllReferralListView extends StatefulWidget {
//   final List<Data>? referralTransactionList;
//   final String? errorMessage;
//   final int? totalReferralPoints;
//   final bool? isLoading;
//   const AllReferralListView(
//       {this.isLoading,
//       this.referralTransactionList,
//       this.errorMessage,
//       this.totalReferralPoints,
//       Key? key})
//       : super(key: key);
//
//   @override
//   State<AllReferralListView> createState() => _AllReferralListViewState();
// }
//
// class _AllReferralListViewState extends State<AllReferralListView> {
//   String formatDateTime(String dateTimeString) {
//     try {
//       DateTime dateTime = DateTime.parse(dateTimeString);
//       String formattedDate = DateFormat('dd/MM/yyyy').format(dateTime);
//       String formattedTime = DateFormat('HH:mm').format(dateTime);
//       return '$formattedDate $formattedTime';
//     } catch (e) {
//       return 'Invalid date';
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//         child: Scaffold(
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: EdgeInsets.only(top: 20, bottom: 20, left: 15, right: 15),
//             child: Row(
//               children: [
//                 GestureDetector(
//                   onTap: () => Navigator.pop(context),
//                   child: Icon(Icons.arrow_back_outlined),
//                 ),
//                 SizedBox(width: 20),
//                 Text(
//                   "All Transactions",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             width: double.infinity,
//             color: Color(0xFF483C32),
//             padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
//             child: Row(
//               children: [
//                 Text(
//                   "Total Reward Points",
//                   style: TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 16),
//                 ),
//                 Spacer(),
//                 Image.asset("assets/icon_diamond.png", height: 20),
//                 SizedBox(width: 10),
//                 Text(
//                   "${widget.totalReferralPoints}",
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 22,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           widget.isLoading == true
//               ? Padding(
//                   padding: const EdgeInsets.only(top: 30),
//                   child: Center(child: CircularProgressIndicator()),
//                 )
//               : widget.referralTransactionList?.first.senderName == user_name.$
//                   ? Expanded(
//                       child: ListView.builder(
//                         padding: EdgeInsets.symmetric(horizontal: 15) +
//                             EdgeInsets.only(top: 10),
//                         itemCount: widget.referralTransactionList?.length,
//                         itemBuilder: (context, index) {
//                           var dataAllTransaction =
//                               widget.referralTransactionList?[index];
//                           String firstCharacter = "👤";
//                           if (dataAllTransaction != null) {
//                             String? name = dataAllTransaction.name;
//                             String? receiverName =
//                                 dataAllTransaction.receiverName;
//                             if (name?.isNotEmpty == true) {
//                               firstCharacter = name![0].toUpperCase();
//                             } else if (receiverName?.isNotEmpty == true) {
//                               firstCharacter = receiverName![0].toUpperCase();
//                             }
//                           }
//                           String initial = '';
//                           if (firstCharacter.isNotEmpty) {
//                             if (!RegExp(r'^[0-9+]').hasMatch(firstCharacter)) {
//                               initial = firstCharacter[0].toUpperCase();
//                             } else {
//                               initial = firstCharacter[0];
//                             }
//                           }
//
//                           return Padding(
//                             padding: const EdgeInsets.symmetric(vertical: 8),
//                             child: Row(
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 CircleAvatar(
//                                   backgroundColor: _getInitialColor(initial),
//                                   child: Text(firstCharacter,
//                                       style: TextStyle(
//                                           fontSize: 16,
//                                           fontWeight: FontWeight.bold,
//                                           color: Colors.white)),
//                                 ),
//                                 SizedBox(width: 14),
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         "${dataAllTransaction?.name ?? dataAllTransaction?.receiverName}",
//                                         maxLines: 2,
//                                         style: TextStyle(
//                                             color: Colors.black,
//                                             fontSize: 13,
//                                             fontWeight: FontWeight.bold),
//                                       ),
//                                       Text(
//                                         formatDateTime(dataAllTransaction
//                                                 ?.dateAndTime ??
//                                             "${dataAllTransaction?.createdAt}"),
//                                         style: TextStyle(
//                                             color: Colors.black, fontSize: 11),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 Spacer(),
//                                 Row(
//                                   children: [
//                                     Text(
//                                       (dataAllTransaction?.sharingRewardPoint !=
//                                                   null &&
//                                               dataAllTransaction!
//                                                       .sharingRewardPoint! >
//                                                   0)
//                                           ? "-"
//                                           : "+",
//                                       style: TextStyle(
//                                         fontSize: 18,
//                                         color: (dataAllTransaction
//                                                         ?.sharingRewardPoint !=
//                                                     null &&
//                                                 dataAllTransaction!
//                                                         .sharingRewardPoint! >
//                                                     0)
//                                             ? Colors.red
//                                             : Colors.green,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                     SizedBox(width: 4),
//                                     Text(
//                                       "${dataAllTransaction?.referralPoint ?? dataAllTransaction?.sharingRewardPoint ?? 0}",
//                                       style: TextStyle(
//                                         fontSize: 13,
//                                         color: (dataAllTransaction
//                                                         ?.sharingRewardPoint !=
//                                                     null &&
//                                                 dataAllTransaction!
//                                                         .sharingRewardPoint! >
//                                                     0)
//                                             ? Colors.red
//                                             : Colors.green,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           );
//                         },
//                       ),
//                     )
//                   : Expanded(
//                       child: ListView.builder(
//                         padding: EdgeInsets.symmetric(horizontal: 15) +
//                             EdgeInsets.only(top: 10),
//                         itemCount: widget.referralTransactionList?.length,
//                         itemBuilder: (context, index) {
//                           var dataAllTransaction =
//                               widget.referralTransactionList?[index];
//                           String firstCharacter = "👤";
//                           if (dataAllTransaction != null) {
//                             String? name = dataAllTransaction.senderName;
//                             String? receiverName =
//                                 dataAllTransaction.senderName;
//                             if (name?.isNotEmpty == true) {
//                               firstCharacter = name![0].toUpperCase();
//                             } else if (receiverName?.isNotEmpty == true) {
//                               firstCharacter = receiverName![0].toUpperCase();
//                             }
//                           }
//                           String initial = '';
//                           if (firstCharacter.isNotEmpty) {
//                             if (!RegExp(r'^[0-9+]').hasMatch(firstCharacter)) {
//                               initial = firstCharacter[0].toUpperCase();
//                             } else {
//                               initial = firstCharacter[0];
//                             }
//                           }
//
//                           return Padding(
//                             padding: const EdgeInsets.symmetric(vertical: 8),
//                             child: Row(
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 CircleAvatar(
//                                   backgroundColor: _getInitialColor(initial),
//                                   child: Text(firstCharacter,
//                                       style: TextStyle(
//                                           fontSize: 16,
//                                           fontWeight: FontWeight.bold,
//                                           color: Colors.white)),
//                                 ),
//                                 SizedBox(width: 14),
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         "${dataAllTransaction?.senderName}",
//                                         maxLines: 2,
//                                         style: TextStyle(
//                                             color: Colors.black,
//                                             fontSize: 13,
//                                             fontWeight: FontWeight.bold),
//                                       ),
//                                       Text(
//                                         formatDateTime(dataAllTransaction
//                                                 ?.dateAndTime ??
//                                             "${dataAllTransaction?.createdAt}"),
//                                         style: TextStyle(
//                                             color: Colors.black, fontSize: 11),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 Spacer(),
//                                 Row(
//                                   children: [
//                                     Text(
//                                       "+${dataAllTransaction?.sharingRewardPoint}",
//                                       style: TextStyle(
//                                         fontSize: 13,
//                                         color: Colors.green,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//           SizedBox(height: 30),
//         ],
//       ),
//     ));
//   }
//
//   Color _getInitialColor(String initial) {
//     if (RegExp(r'^[0-9]').hasMatch(initial)) {
//       return _numberColors[initial] ?? Colors.grey;
//     }
//     return _initialColors[initial] ?? Colors.grey;
//   }
//
//   final Map<String, Color> _initialColors = {
//     'A': Colors.red,
//     'B': Colors.green,
//     'C': Colors.blue,
//     'D': Colors.purple,
//     'E': Colors.orange,
//     'F': Colors.pink,
//     'G': Colors.purple,
//     'H': Colors.teal,
//     'I': Colors.brown,
//     'J': Colors.green[900]!,
//     'K': Colors.indigo,
//     'L': Colors.green[900]!,
//     'M': Colors.amber,
//     'N': Colors.deepOrange,
//     'O': Colors.blueGrey,
//     'P': Colors.lightGreen,
//     'Q': Colors.redAccent,
//     'R': Colors.lightBlue,
//     'S': Colors.purple,
//     'T': Colors.deepPurple,
//     'U': Colors.green[900]!,
//     'V': Colors.grey,
//     'W': Colors.black54,
//     'X': Colors.red[900]!,
//     'Y': Colors.blue[900]!,
//     'Z': Colors.green[900]!,
//   };
//
//   final Map<String, Color> _numberColors = {
//     '0': Colors.grey,
//     '1': Colors.blueAccent,
//     '2': Colors.green[900]!,
//     '3': Colors.orangeAccent,
//     '4': Colors.pinkAccent,
//     '5': Colors.purpleAccent,
//     '6': Colors.redAccent,
//     '7': Colors.deepPurple,
//     '8': Colors.green[900]!,
//     '9': Colors.purple,
//   };
// }
//
// import 'package:active_ecommerce_flutter/data_model/referra_trans_list_master.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import '../helpers/shared_value_helper.dart';
//
// class AllReferralListView extends StatefulWidget {
//   final List<Data>? referralTransactionList;
//   final String? errorMessage;
//   final int? totalReferralPoints;
//   final bool? isLoading;
//
//   const AllReferralListView(
//       {this.isLoading,
//       this.referralTransactionList,
//       this.errorMessage,
//       this.totalReferralPoints,
//       Key? key})
//       : super(key: key);
//
//   @override
//   State<AllReferralListView> createState() => _AllReferralListViewState();
// }
//
// class _AllReferralListViewState extends State<AllReferralListView> {
//   String formatDateTime(String dateTimeString) {
//     try {
//       DateTime dateTime = DateTime.parse(dateTimeString);
//       String formattedDate = DateFormat('dd/MM/yyyy').format(dateTime);
//       String formattedTime = DateFormat('HH:mm').format(dateTime);
//       return '$formattedDate $formattedTime';
//     } catch (e) {
//       return 'Invalid date';
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         body: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Padding(
//               padding:
//                   EdgeInsets.only(top: 20, bottom: 20, left: 15, right: 15),
//               child: Row(
//                 children: [
//                   GestureDetector(
//                     onTap: () => Navigator.pop(context),
//                     child: Icon(Icons.arrow_back_outlined),
//                   ),
//                   SizedBox(width: 20),
//                   Text(
//                     "All Transactions",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               width: double.infinity,
//               color: Color(0xFF483C32),
//               padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
//               child: Row(
//                 children: [
//                   Text(
//                     "Total Reward Points",
//                     style: TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16),
//                   ),
//                   Spacer(),
//                   Image.asset("assets/icon_diamond.png", height: 20),
//                   SizedBox(width: 10),
//                   Text(
//                     "${widget.totalReferralPoints}",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 22,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             widget.isLoading == true
//                 ? Padding(
//                     padding: const EdgeInsets.only(top: 30),
//                     child: Center(child: CircularProgressIndicator()),
//                   )
//                 : Expanded(
//                     child: ListView.builder(
//                       padding: EdgeInsets.symmetric(horizontal: 15) +
//                           EdgeInsets.only(top: 10),
//                       itemCount: widget.referralTransactionList?.length,
//                       itemBuilder: (context, index) {
//                         var dataAllTransaction =
//                             widget.referralTransactionList?[index];
//                         String firstCharacter = "👤";
//                         String? name = dataAllTransaction?.name;
//                         String? receiverName = dataAllTransaction?.receiverName;
//
//                         if (name?.isNotEmpty == true) {
//                           firstCharacter = name![0].toUpperCase();
//                         } else if (receiverName?.isNotEmpty == true) {
//                           firstCharacter = receiverName![0].toUpperCase();
//                         }
//
//                         String initial = '';
//                         if (firstCharacter.isNotEmpty) {
//                           if (!RegExp(r'^[0-9+]').hasMatch(firstCharacter)) {
//                             initial = firstCharacter[0].toUpperCase();
//                           } else {
//                             initial = firstCharacter[0];
//                           }
//                         }
//
//                         // Check conditions for displaying transaction type (sender/receiver)
//                         bool isReceiver =
//                             (dataAllTransaction?.receiverId == user_id.$);
//                         bool isSender =
//                             (dataAllTransaction?.senderId == user_id.$);
//
//                         return Padding(
//                           padding: const EdgeInsets.symmetric(vertical: 8),
//                           child: Row(
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               CircleAvatar(
//                                 backgroundColor: _getInitialColor(initial),
//                                 child: Text(firstCharacter,
//                                     style: TextStyle(
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.bold,
//                                         color: Colors.white)),
//                               ),
//                               SizedBox(width: 14),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       isReceiver
//                                           ? "${dataAllTransaction?.senderName}"
//                                           : isSender
//                                               ? "${dataAllTransaction?.receiverName}"
//                                               : "${dataAllTransaction?.name ?? "Unknown"}",
//                                       maxLines: 2,
//                                       style: TextStyle(
//                                           color: Colors.black,
//                                           fontSize: 13,
//                                           fontWeight: FontWeight.bold),
//                                     ),
//                                     Text(
//                                       formatDateTime(
//                                           dataAllTransaction?.createdAt ?? ''),
//                                       style: TextStyle(
//                                           color: Colors.black, fontSize: 11),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               Spacer(),
//                               Row(
//                                 children: [
//                                   Text(
//                                     (isReceiver)
//                                         ? "+${dataAllTransaction?.sharingRewardPoint}"
//                                         : "-${dataAllTransaction?.sharingRewardPoint ?? dataAllTransaction?.referralPoint.toString()}",
//                                     style: TextStyle(
//                                       fontSize: 13,
//                                       color: (isReceiver)
//                                           ? Colors.green
//                                           : Colors.red,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                   SizedBox(width: 4),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//             SizedBox(height: 30),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Color _getInitialColor(String initial) {
//     if (RegExp(r'^[0-9]').hasMatch(initial)) {
//       return _numberColors[initial] ?? Colors.grey;
//     }
//     return _initialColors[initial] ?? Colors.grey;
//   }
//
//   final Map<String, Color> _initialColors = {
//     'A': Colors.red,
//     'B': Colors.green,
//     'C': Colors.blue,
//     'D': Colors.purple,
//     'E': Colors.orange,
//     'F': Colors.pink,
//     'G': Colors.purple,
//     'H': Colors.teal,
//     'I': Colors.brown,
//     'J': Colors.green[900]!,
//     'K': Colors.indigo,
//     'L': Colors.green[900]!,
//     'M': Colors.amber,
//     'N': Colors.deepOrange,
//     'O': Colors.blueGrey,
//     'P': Colors.lightGreen,
//     'Q': Colors.redAccent,
//     'R': Colors.lightBlue,
//     'S': Colors.purple,
//     'T': Colors.deepPurple,
//     'U': Colors.green[900]!,
//     'V': Colors.grey,
//     'W': Colors.black54,
//     'X': Colors.red[900]!,
//     'Y': Colors.blue[900]!,
//     'Z': Colors.green[900]!,
//   };
//
//   final Map<String, Color> _numberColors = {
//     '0': Colors.grey,
//     '1': Colors.blueAccent,
//     '2': Colors.green[900]!,
//     '3': Colors.orangeAccent,
//     '4': Colors.pinkAccent,
//     '5': Colors.purpleAccent,
//     '6': Colors.redAccent,
//     '7': Colors.deepPurple,
//     '8': Colors.green[900]!,
//     '9': Colors.purple,
//   };
// }

import 'package:active_ecommerce_flutter/data_model/referra_trans_list_master.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AllReferralListView extends StatefulWidget {
  final List<Data>? referralTransactionList;
  final String? errorMessage;
  final int? totalReferralPoints;
  final bool? isLoading;
  const AllReferralListView(
      {this.isLoading,
      this.referralTransactionList,
      this.errorMessage,
      this.totalReferralPoints,
      Key? key})
      : super(key: key);

  @override
  State<AllReferralListView> createState() => _AllReferralListViewState();
}

class _AllReferralListViewState extends State<AllReferralListView> {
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

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding:
                  EdgeInsets.only(top: 20, bottom: 20, left: 15, right: 15),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back_outlined),
                  ),
                  SizedBox(width: 20),
                  Text(
                    "All Transactions",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              color: Color(0xFF483C32),
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                children: [
                  Text(
                    "Total Reward Points",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
                  ),
                  Spacer(),
                  Image.asset("assets/icon_diamond.png", height: 20),
                  SizedBox(width: 10),
                  Text(
                    "${widget.totalReferralPoints ?? 0}",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                ],
              ),
            ),
            widget.isLoading == true
                ? Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: Center(child: CircularProgressIndicator()),
                  )
                : widget.referralTransactionList == null ||
                        widget.referralTransactionList!.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.only(top: 30),
                        child: Center(child: Text('No transactions found')),
                      )
                    : Expanded(
                        child: ListView.builder(
                          padding: EdgeInsets.symmetric(horizontal: 15) +
                              EdgeInsets.only(top: 10),
                          itemCount: widget.referralTransactionList?.length,
                          itemBuilder: (context, index) {
                            var dataAllTransaction =
                                widget.referralTransactionList?[index];
                            if (dataAllTransaction == null) {
                              return SizedBox.shrink();
                            }
                            String firstCharacter = "👤";
                            String? name = dataAllTransaction.name;
                            String? receiverName =
                                dataAllTransaction.receiverName;
                            if (name?.isNotEmpty == true) {
                              firstCharacter = name![0].toUpperCase();
                            } else if (receiverName?.isNotEmpty == true) {
                              firstCharacter = receiverName![0].toUpperCase();
                            }

                            String initial = '';
                            if (firstCharacter.isNotEmpty) {
                              if (!RegExp(r'^[0-9+]')
                                  .hasMatch(firstCharacter)) {
                                initial = firstCharacter[0].toUpperCase();
                              } else {
                                initial = firstCharacter[0];
                              }
                            }
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    backgroundColor: _getInitialColor(initial),
                                    child: Text(
                                      firstCharacter,
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white),
                                    ),
                                  ),
                                  SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "${dataAllTransaction.name ?? dataAllTransaction.receiverName}",
                                          maxLines: 2,
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold),
                                        ),
                                        Text(
                                          formatDateTime(dataAllTransaction
                                                  .dateAndTime ??
                                              "${dataAllTransaction.createdAt}"),
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 11),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Spacer(),
                                  Row(
                                    children: [
                                      Text(
                                        (dataAllTransaction
                                                        .sharingRewardPoint !=
                                                    null &&
                                                dataAllTransaction
                                                        .sharingRewardPoint! >
                                                    0)
                                            ? "-"
                                            : "+",
                                        style: TextStyle(
                                          fontSize: 18,
                                          color: (dataAllTransaction
                                                          .sharingRewardPoint !=
                                                      null &&
                                                  dataAllTransaction
                                                          .sharingRewardPoint! >
                                                      0)
                                              ? Colors.red
                                              : Colors.green,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        "${dataAllTransaction.referralPoint ?? dataAllTransaction.sharingRewardPoint ?? 0}",
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: (dataAllTransaction
                                                          .sharingRewardPoint !=
                                                      null &&
                                                  dataAllTransaction
                                                          .sharingRewardPoint! >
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
                            );
                          },
                        ),
                      ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Color _getInitialColor(String initial) {
    if (RegExp(r'^[0-9]').hasMatch(initial)) {
      return _numberColors[initial] ?? Colors.grey;
    }
    return _initialColors[initial] ?? Colors.grey;
  }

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
}
