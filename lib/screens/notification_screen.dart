import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data_model/notification_response.dart';
import '../../my_theme.dart';
import '../../repositories/notification_repository.dart';
import 'notification_details.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({Key? key}) : super(key: key);

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<NotificationDetails> notificationList = [];
  bool isApiLoading = true;

  void getNotificationList() async {
    notificationList.clear();
    isApiLoading = true;
    await NotificationsRepository().getUserNotificationList(onFailed: () {
      isApiLoading = false;
    }).then((value) {
      isApiLoading = false;
      if (value != null) {
        if (value.success != null && value.success!) {
          notificationList.addAll(value.categories);
          // Sort the list in descending order by createdDate
          notificationList
              .sort((a, b) => b.createdDate!.compareTo(a.createdDate!));
        }
      }
      setState(() {});
    });
  }

  void readNotifications(
      {required String notificationId, required int index}) async {
    await NotificationsRepository()
        .readNotifications(notification_id: notificationId)
        .then((value) {
      isApiLoading = false;
      notificationList[index].isRead = 1;
      setState(() {}); // Trigger rebuild to reflect changes
      print("Notification read success");
    });
  }

  @override
  void initState() {
    super.initState();
    getNotificationList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        elevation: 0.0,
        centerTitle: false,
        leading: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(
              Icons.arrow_back,
              color: Colors.black,
            )),
        backgroundColor: Colors.white,
        title: Text(
          "Notifications",
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: isApiLoading
          ? Center(
        child: CircularProgressIndicator(
          color: MyTheme.accent_color,
        ),
      )
          : (notificationList.isNotEmpty
          ? ListView.separated(
          padding: EdgeInsets.only(
              left: 20.0,
              right: 20.0,
              top: 15.0,
              bottom: MediaQuery.of(context).viewPadding.bottom + 10.0),
          itemBuilder: (context, index) {
            return getNotificationItem(notificationList[index], index);
          },
          separatorBuilder: (context, index) {
            return Container(
              width: MediaQuery.of(context).size.width,
              height: 1.0,
              color: Colors.grey.shade300,
              margin: EdgeInsets.only(top: 5,bottom: 5),
              // margin: EdgeInsets.symmetric(vertical: 10.0),
            );
          },
          itemCount: notificationList.length)
          : Center(
        child: Text(
          "Notifications not found.",
          style: TextStyle(color: Colors.grey, fontSize: 14.0),
        ),
      )),
    );
  }

  Widget getNotificationItem(
      NotificationDetails notificationDetails, int index) {
    var visibilityKey = GlobalKey();

    return InkWell(
      onTap: () {
        if (notificationDetails.isRead == 0) {
          readNotifications(
              notificationId: notificationDetails.id.toString(), index: index);
        }
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return NotificationDetail(
                images: notificationDetails.images,
                title: notificationDetails.title ?? '',
                message: notificationDetails.message ?? '',
                date:
                getDateFormat(date: notificationDetails.createdDate ?? ""),
              );
            },
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: notificationDetails.isRead == 0
              ? MyTheme.medium_grey.withOpacity(0.2)
              : MyTheme.white,
          borderRadius: BorderRadius.circular(8),
        ),
        padding: EdgeInsets.symmetric(horizontal:6,vertical: 5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 0),
              child: Container(
                height: 40,
                width: 50,
                decoration: BoxDecoration(
                  color: MyTheme.white,
                  shape: BoxShape.rectangle,
                  image: DecorationImage(
                    image:
                    NetworkImage(notificationDetails.thumbnailImage ?? ''),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 15.0,
            ),
            Flexible(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: Text(
                          notificationDetails.title ?? '',
                          style: TextStyle(
                              color: Colors.black87,
                              fontSize: 14.0,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right: 3, top: 3),
                        child: Text(
                          getDateFormat(
                              date: notificationDetails.createdDate ?? ""),
                          style: TextStyle(
                              color: Colors.black54,
                              fontSize: 10.0,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(
                    height: 3.0,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 3),
                    child: Text(
                      notificationDetails.message ?? '',
                      maxLines: 1,
                      style: TextStyle(
                          color: Colors.black54,
                          fontSize: 12.0,
                          fontWeight: FontWeight.normal),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  String getDateFormat({required String date}) {
    try {
      DateTime dateTime = DateTime.parse(date);
      return DateFormat("dd/MM/yy HH:mm").format(dateTime.toLocal());
    } on Exception catch (e) {
      return "";
    }
  }
}

// import 'package:active_ecommerce_flutter/helpers/common_utils.dart';
// import 'package:active_ecommerce_flutter/my_theme.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:visibility_detector/visibility_detector.dart';
// import '../data_model/notification_response.dart';
// import '../repositories/notification_repository.dart';
// import 'notification_details.dart';
//
// class NotificationScreen extends StatefulWidget {
//   const NotificationScreen({Key? key}) : super(key: key);
//
//   @override
//   State<NotificationScreen> createState() => _NotificationScreenState();
// }
//
// class _NotificationScreenState extends State<NotificationScreen> {
//   List<NotificationDetails> notificationList = [];
//   bool isApiLoading = true;
//
//   // void getNotificatioList() async {
//   //   notificationList.clear();
//   //   isApiLoading = true;
//   //   await NotificationsRepository().getUserNotificationList(onFailed: () {
//   //     showRedToast("Oops something went wrong", context);
//   //     isApiLoading = false;
//   //   }).then((value) {
//   //     isApiLoading = false;
//   //     if (value != null) {
//   //       if (value.success != null && value.success!) {
//   //         notificationList.addAll(value.categories);
//   //       }
//   //     }
//   //     setState(() {});
//   //   });
//   // }
//
//   void getNotificatioList() async {
//     notificationList.clear();
//     isApiLoading = true;
//     await NotificationsRepository().getUserNotificationList(onFailed: () {
//       isApiLoading = false;
//     }).then((value) {
//       isApiLoading = false;
//       if (value != null) {
//         if (value.success != null && value.success!) {
//           notificationList.addAll(value.categories);
//           // Sort the list in descending order by createdDate
//           notificationList
//               .sort((a, b) => b.createdDate!.compareTo(a.createdDate!));
//         }
//       }
//       setState(() {});
//     });
//   }
//
//   void readNotifications(
//       {required String notificationId, required int index}) async {
//     await NotificationsRepository()
//         .readNotifications(notification_id: notificationId)
//         .then((value) {
//       isApiLoading = false;
//       notificationList[index].isRead = 1;
//       print("Notification read success");
//     });
//   }
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     getNotificatioList();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         automaticallyImplyLeading: true,
//         elevation: 0.0,
//         centerTitle: false,
//         leading: InkWell(
//             onTap: () {
//               Navigator.pop(context);
//             },
//             child: Icon(
//               Icons.arrow_back,
//               color: Colors.black,
//             )),
//         backgroundColor: Colors.white,
//         title: Text(
//           "Notifications",
//           style: TextStyle(color: Colors.black),
//         ),
//       ),
//       body: isApiLoading
//           ? Center(
//               child: CircularProgressIndicator(
//                 color: MyTheme.accent_color,
//               ),
//             )
//           : (notificationList.length > 0
//               ? ListView.separated(
//                   padding: EdgeInsets.only(
//                       left: 20.0,
//                       right: 20.0,
//                       top: 15.0,
//                       bottom: MediaQuery.of(context).viewPadding.bottom + 10.0),
//                   itemBuilder: (context, index) {
//                     return getNotificationItem(notificationList[index], index);
//                   },
//                   separatorBuilder: (context, index) {
//                     return Container(
//                       width: MediaQuery.of(context).size.width,
//                       height: 1.0,
//                       color: Colors.grey.shade300,
//                       margin: EdgeInsets.only(top: 5,bottom: 5),
//                       //margin: EdgeInsets.symmetric(vertical: 10.0),
//                     );
//                   },
//                   itemCount: notificationList.length)
//               : Center(
//                   child: Text(
//                     "Notifications not found. ",
//                     style: TextStyle(color: Colors.grey, fontSize: 14.0),
//                   ),
//                 )),
//     );
//   }
//
//   Widget getNotificationItem(
//       NotificationDetails notificationDetails, int index) {
//     var visibilityKey = GlobalKey();
//
//     return InkWell(
//       onTap: () {
//         if (notificationDetails.isRead == 0) {
//           readNotifications(
//               notificationId: notificationDetails.id.toString(), index: index);
//         }
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) {
//               return NotificationDetail(
//                 images: notificationDetails.images,
//                 title: notificationDetails.title ?? '',
//                 date:
//                     getDateFormat(date: notificationDetails.createdDate ?? ""),
//               );
//             },
//           ),
//         ).then((_) => getNotificatioList());
//       },
//       child: Container(
//         decoration: BoxDecoration(
//             color: notificationDetails.isRead == 0
//                 ? MyTheme.medium_grey.withOpacity(0.2)
//                 : MyTheme.white,
//             borderRadius: BorderRadius.circular(8)),
//         padding: EdgeInsets.symmetric(horizontal:6,vertical: 5),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Padding(
//               padding: const EdgeInsets.only(left: 3),
//               child: Container(
//                 height: 30,
//                 width: 30,
//                 decoration: BoxDecoration(
//                   color: MyTheme.white,
//                   shape: BoxShape.circle,
//                   image: DecorationImage(
//                       image: NetworkImage(
//                           notificationDetails.thumbnailImage ?? ''),
//                       fit: BoxFit.contain),
//                 ),
//               ),
//             ),
//             SizedBox(
//               width: 10.0,
//             ),
//             Flexible(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Padding(
//                         padding: const EdgeInsets.only(top: 3),
//                         child: Text(
//                           notificationDetails.title ?? '',
//                           style: TextStyle(
//                               color: Colors.black87,
//                               fontSize: 14.0,
//                               fontWeight: FontWeight.bold),
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.only(right: 3, top: 3),
//                         child: Text(
//                           getDateFormat(
//                               date: notificationDetails.createdDate ?? ""),
//                           style: TextStyle(
//                               color: Colors.black54,
//                               fontSize: 10.0,
//                               fontWeight: FontWeight.w600),
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(
//                     height: 3.0,
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.only(bottom: 3),
//                     child: Text(
//                       notificationDetails.message ?? '',
//                       style: TextStyle(
//                           color: Colors.black54,
//                           fontSize: 12.0,
//                           fontWeight: FontWeight.normal),
//                     ),
//                   )
//                 ],
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//
//     VisibilityDetector(
//       key: visibilityKey,
//       onVisibilityChanged: (visibilityInfo) {
//         print("Visbility displayed");
//         if (notificationDetails.isRead == 0) {
//           readNotifications(
//               notificationId: notificationDetails.id.toString(), index: index);
//         }
//       },
//       child: InkWell(
//         onTap: () {
//           if (notificationDetails.isRead == 0) {
//             readNotifications(
//                 notificationId: notificationDetails.id.toString(),
//                 index: index);
//           }
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) {
//                 return NotificationDetail(
//                   images: notificationDetails.images,
//                   title: notificationDetails.title ?? '',
//                   date: getDateFormat(
//                       date: notificationDetails.createdDate ?? ""),
//                 );
//               },
//             ),
//           );
//         },
//         child: Container(
//           decoration: BoxDecoration(
//               color: notificationDetails.isRead == 0
//                   ? MyTheme.accent_color.withOpacity(0.05)
//                   : MyTheme.white,
//               borderRadius: BorderRadius.circular(8)),
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(left: 3),
//                 child: Container(
//                   height: 30,
//                   width: 30,
//                   decoration: BoxDecoration(
//                     color: MyTheme.white,
//                     shape: BoxShape.circle,
//                     image: DecorationImage(
//                         image: NetworkImage(
//                             notificationDetails.thumbnailImage ?? ''),
//                         fit: BoxFit.contain),
//                   ),
//                 ),
//               ),
//               SizedBox(
//                 width: 10.0,
//               ),
//               Flexible(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.only(top: 3),
//                           child: Text(
//                             notificationDetails.title ?? '',
//                             style: TextStyle(
//                                 color: Colors.black87,
//                                 fontSize: 14.0,
//                                 fontWeight: FontWeight.bold),
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.only(right: 3, top: 3),
//                           child: Text(
//                             getDateFormat(
//                                 date: notificationDetails.createdDate ?? ""),
//                             style: TextStyle(
//                                 color: Colors.black54,
//                                 fontSize: 10.0,
//                                 fontWeight: FontWeight.w600),
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(
//                       height: 3.0,
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.only(bottom: 3),
//                       child: Text(
//                         notificationDetails.message ?? '',
//                         style: TextStyle(
//                             color: Colors.black54,
//                             fontSize: 12.0,
//                             fontWeight: FontWeight.normal),
//                       ),
//                     )
//                   ],
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   String getDateFormat({required String date}) {
//     try {
//       DateTime dateTime = DateTime.parse(date);
//       return DateFormat("dd/MM/yy HH:mm").format(dateTime.toLocal());
//     } on Exception catch (e) {
//       return "";
//     }
//   }
// }
