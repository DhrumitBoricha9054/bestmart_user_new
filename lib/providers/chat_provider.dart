import 'dart:async';
import 'dart:io';

import 'package:active_ecommerce_flutter/screens/firebase_constant.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

import '../helpers/common_utils.dart';
import '../helpers/shared_value_helper.dart';

class ChatProvider {
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

  // Add isScreenSee variable to track screen visibility status
  bool isScreenSee = false;
  late Timer _timer;

  // Method to start the periodic update of isScreenSee
  void startUpdatingIsScreenSee() {
    _timer = Timer.periodic(Duration(seconds: 5), (timer) {
      // Update the variable every 5.5 seconds
      isScreenSee = !isScreenSee; // You can add more logic if needed
      print("isScreenSee updated: $isScreenSee");

      // Save the updated value of isScreenSee to Firestore
      updateIsScreenSeeToFirestore(isScreenSee);
    });
  }

  // Method to stop the periodic update
  void stopUpdatingIsScreenSee() {
    _timer.cancel();
  }

  // Method to update isScreenSee value in Firestore
  Future<void> updateIsScreenSeeToFirestore(bool isScreenSeeValue) async {
    // Assuming you want to update this field in the user's document
    //String userId = user_id.$.toString(); // Get the user ID

    try {
      await firebaseFirestore
          .collection(FirestoreConstants.pathUserCollection)
          .doc(user_id.$.toString()) // Document ID is the user's ID
          .update({
        'isScreenSee': isScreenSeeValue, // Update the isScreenSee field
        'timestamp':
            DateTime.now().millisecondsSinceEpoch, // Optional timestamp
      });
      print("isScreenSee updated in Firestore");
    } catch (e) {
      print("Error updating isScreenSee in Firestore: $e");
    }
  }

  Future<void> updateDataFirestore(String collectionPath, String docPath,
      Map<String, dynamic> dataNeedUpdate) {
    return firebaseFirestore
        .collection(collectionPath)
        .doc(docPath)
        .update(dataNeedUpdate);
  }

  Stream<QuerySnapshot> getChatStream(String groupChatId, int limit) {
    return firebaseFirestore
        .collection(FirestoreConstants.pathChatCollection)
        .doc(groupChatId)
        .collection(FirestoreConstants.pathMessageCollection)
        .orderBy(FirestoreConstants.timestamp, descending: true)
        //  .limit(limit)
        .snapshots();
  }

  void sendMessage(String content, String peerId) async {
    CollectionReference peerRefernce = firebaseFirestore
        .collection(FirestoreConstants.pathChatCollection)
        .doc("${peerId}_${user_id.$}")
        .collection(FirestoreConstants.pathMessageCollection);

    MessageChat messageChat = MessageChat(
        idFrom: user_id.$.toString(),
        idTo: peerId,
        timestamp: DateTime.now().millisecondsSinceEpoch.toString(),
        content: content,
        isSeen: false
        //type: 1,
        );

    await peerRefernce.add(messageChat.toJson());
    addToChatList(peerId: peerId);
  }

  Future<void> addUser() async {
    bool isExists = await checkUserExists();
    if (!isExists) {
      await firebaseFirestore
          .collection(FirestoreConstants.pathUserCollection)
          .add({
        FirestoreConstants.userId: user_id.$.toString(),
        FirestoreConstants.userName: user_name.$,
        FirestoreConstants.userPhoto:
            avatar_original.$ != null && avatar_original.$.isNotEmpty
                ? avatar_original.$
                : "",
        FirestoreConstants.aboutMe:
            "${DateFormat("HH:mm").format(DateTime.now())}",
        FirestoreConstants.isActive: 1,
        FirestoreConstants.userEmail: user_email.$,
        FirestoreConstants.timestamp: DateTime.now().millisecondsSinceEpoch,
      }).then((value) {
        print("Added User Id ${value.id}");
      }).onError((error, stackTrace) {
        print("failed to insert ${error.toString()}");
      });
    } else {
      print("User alrady exists");
      updateUserInfo();
    }
  }

  Future<bool> checkUserExists() async {
    var querySnapshop = await firebaseFirestore
        .collection(FirestoreConstants.pathUserCollection)
        .where(FirestoreConstants.userId, isEqualTo: "${user_id.$}")
        .get();
    if (querySnapshop.docs != null && querySnapshop.docs.length > 0) {
      print("FIREBASE USERID ${querySnapshop.docs.first.id}");
      return true;
    } else {
      return false;
    }
  }

  void addToChatList({required String peerId}) async {
    CollectionReference collectionReference = firebaseFirestore
        .collection(FirestoreConstants.userChatList)
        .doc("${user_id.$}")
        .collection(FirestoreConstants.chatWithUser);

    QuerySnapshot querySnapshot = await collectionReference
        .where(FirestoreConstants.user_id, isEqualTo: peerId)
        .get();

    if (querySnapshot != null &&
        querySnapshot.docs != null &&
        querySnapshot.size > 0) {
      print("User already exists");
      addMessageCount(peerId);
    } else {
      collectionReference.add({
        FirestoreConstants.user_id: peerId,
        FirestoreConstants.date: DateTime.now().toString(),
        FirestoreConstants.newMessagesCountFromUser: 0,
      });
    }

    CollectionReference peerCollectionReference = firebaseFirestore
        .collection(FirestoreConstants.userChatList)
        .doc("${peerId}")
        .collection(FirestoreConstants.chatWithUser);
    QuerySnapshot peerQuerySnapshot = await peerCollectionReference
        .where("user_id", isEqualTo: "${user_id.$}")
        .get();

    if (peerQuerySnapshot != null &&
        peerQuerySnapshot.docs != null &&
        peerQuerySnapshot.size > 0) {
      print("User already exists");
    } else {
      peerCollectionReference.add({
        FirestoreConstants.user_id: "${user_id.$}",
        FirestoreConstants.date: DateTime.now().toString(),
      });
    }
  }

  Future<List<QueryDocumentSnapshot>> getUserChatList() async {
    print("User id ${user_id.$}");
    QuerySnapshot querySnapshot = await firebaseFirestore
        .collection(FirestoreConstants.userChatList)
        .doc("${user_id.$}")
        .collection(FirestoreConstants.chatWithUser)
        .get();
    if (querySnapshot != null &&
        querySnapshot.docs != null &&
        querySnapshot.docs.length > 0) {
      List<String> idList = [];
      print(idList.toList());
      querySnapshot.docs.forEach((element) {
        Map<String, dynamic> mapData = element.data() as Map<String, dynamic>;
        idList.add(mapData['user_id']);
      });
      print("ChattedWith => " + idList.toString());
      QuerySnapshot userQuerySnapshot = await firebaseFirestore
          .collection(FirestoreConstants.pathUserCollection)
          .where("authUserId", whereIn: idList)
          .get();
      if (userQuerySnapshot.docs != null && userQuerySnapshot.docs.length > 0) {
        print("ID ${userQuerySnapshot.docs.first.id}");
        return userQuerySnapshot.docs;
      } else {
        return [];
      }
    } else {
      return [];
    }
  }

  // Future<List<QueryDocumentSnapshot>> getUserChatList() async {
  //   print("User id ${user_id.$}");
  //
  //   QuerySnapshot querySnapshot = await firebaseFirestore
  //       .collection(FirestoreConstants.userChatList)
  //       .doc("${user_id.$}")
  //       .collection(FirestoreConstants.chatWithUser)
  //       .orderBy("lastMessageTime", descending: true) // Sort by last message time
  //       .get();
  //
  //   if (querySnapshot.docs.isNotEmpty) {
  //     List<String> idList = [];
  //     print(idList.toList());
  //
  //     querySnapshot.docs.forEach((element) {
  //       Map<String, dynamic> mapData = element.data() as Map<String, dynamic>;
  //       idList.add(mapData['user_id']);
  //     });
  //
  //     print("ChattedWith => " + idList.toString());
  //
  //     QuerySnapshot userQuerySnapshot = await firebaseFirestore
  //         .collection(FirestoreConstants.pathUserCollection)
  //         .where("authUserId", whereIn: idList)
  //         .get();
  //
  //     if (userQuerySnapshot.docs.isNotEmpty) {
  //       print("ID ${userQuerySnapshot.docs.first.id}");
  //
  //       // Sort the user list by lastMessageTime in descending order
  //       List<QueryDocumentSnapshot> sortedUsers = userQuerySnapshot.docs;
  //       sortedUsers.sort((a, b) {
  //         Timestamp timeA = a.get("lastMessageTime") ?? Timestamp(0, 0);
  //         Timestamp timeB = b.get("lastMessageTime") ?? Timestamp(0, 0);
  //         return timeB.compareTo(timeA); // Latest chat first
  //       });
  //
  //       return sortedUsers;
  //     }
  //   }
  //
  //   return [];
  // }

  Future<void> updateUserInfo() async {
    print("Update User id ${user_id.$}");
    await firebaseFirestore
        .collection(FirestoreConstants.pathUserCollection)
        .where(FirestoreConstants.userId, isEqualTo: "${user_id.$}")
        .get()
        .then((value) async {
      if (value.docs != null && value.docs.length > 0) {
        print("Firsbase userid " + value.docs[0].id);
        await firebaseFirestore
            .collection(FirestoreConstants.pathUserCollection)
            .doc(value.docs[0].id)
            .update({
          FirestoreConstants.userId: user_id.$.toString(),
          FirestoreConstants.userName: user_name.$,
          FirestoreConstants.userPhoto:
              avatar_original.$ != null ? avatar_original.$ : "",
          FirestoreConstants.aboutMe:
              "${DateFormat("HH:mm").format(DateTime.now())}",
          FirestoreConstants.isActive: 1,
          FirestoreConstants.userEmail: user_email.$,
          FirestoreConstants.timestamp: DateTime.now().millisecondsSinceEpoch,
        }).then((value) {
          print("user updated");
        });
      } else {
        print("USER NOT FOUND");
      }
    });
  }

  void updateIsSeen(String docId, String peerId) async {
    await firebaseFirestore
        .collection(FirestoreConstants.pathChatCollection)
        .doc("${peerId}_${user_id.$}")
        .collection(FirestoreConstants.pathMessageCollection)
        .doc(docId)
        .update({FirestoreConstants.isSeen: true}).then((value) {
      print("IS SEEN UPDATED");
    });
  }

  void addMessageCount(String sellerId) async {
    CollectionReference documentReference = firebaseFirestore
        .collection(FirestoreConstants.userChatList)
        .doc(sellerId)
        .collection(FirestoreConstants.chatWithUser);
    documentReference
        .where(FirestoreConstants.user_id, isEqualTo: user_id.$.toString())
        .get()
        .then((value) {
      documentReference.doc(value.docs.first.id).update({
        FirestoreConstants.newMessagesCountFromUser: FieldValue.increment(1)
      }).then((value) {
        print("COUNT IS UPDATE");
      }).onError((error, stackTrace) {
        print("On Error:  ${error.toString()}");
      });
    }).onError((error, stackTrace) {
      print("On Error:  ${error.toString()}");
    });
  }

  void setMessageCountZero(String sellerId) async {
    CollectionReference documentReference = firebaseFirestore
        .collection(FirestoreConstants.userChatList)
        .doc(user_id.$.toString())
        .collection(FirestoreConstants.chatWithUser);
    documentReference
        .where(FirestoreConstants.user_id, isEqualTo: sellerId)
        .get()
        .then((value) {
      documentReference.doc(value.docs.first.id).update(
          {FirestoreConstants.newMessagesCountFromUser: 0}).then((value) {
        print("COUNT IS SET TO ZERO");
      }).onError((error, stackTrace) {
        print("On Error:  ${error.toString()}");
      });
    }).onError((error, stackTrace) {
      print("On Error:  ${error.toString()}");
    });
  }

  Stream<QuerySnapshot> getMessageCount() {
    return firebaseFirestore
        .collection(FirestoreConstants.userChatList)
        .doc(user_id.$.toString())
        .collection(FirestoreConstants.chatWithUser)
        .snapshots();
  }

  void getPaymentSettings() {
    if (Platform.isAndroid) {
      return;
    }
    firebaseFirestore
        .collection(FirestoreConstants.paymentSettings)
        .doc("1")
        .get()
        .then((value) {
      isPaymentVisible = value.data()?[FirestoreConstants.isPaymentVisible];
      if (value.exists) {
        print("isPaymentVisible " +
            value.data()![FirestoreConstants.isPaymentVisible].toString());
      }
    });
  }
}

class MessageChat {
  String? idFrom;
  String? idTo;
  String? timestamp;
  String? content;
  bool isSeen;

  //int type;

  MessageChat(
      {this.idFrom,
      this.idTo,
      this.timestamp,
      this.content,
      required this.isSeen
      // this.type,
      });

  Map<String, dynamic> toJson() {
    return {
      FirestoreConstants.idFrom: this.idFrom,
      FirestoreConstants.idTo: this.idTo,
      FirestoreConstants.timestamp: this.timestamp,
      FirestoreConstants.content: this.content,
      FirestoreConstants.isSeen: this.isSeen,
      //FirestoreConstants.type: this.type,
    };
  }

  factory MessageChat.fromDocument(DocumentSnapshot doc) {
    String idFrom = doc.get(FirestoreConstants.idFrom);
    String idTo = doc.get(FirestoreConstants.idTo);
    String timestamp = doc.get(FirestoreConstants.timestamp);
    String content = doc.get(FirestoreConstants.content);
    bool isRead = doc.get(FirestoreConstants.isSeen);
    //  int type = doc.get(FirestoreConstants.type);
    return MessageChat(
        idFrom: idFrom,
        idTo: idTo,
        timestamp: timestamp,
        content: content,
        isSeen: isRead);
  }
}
