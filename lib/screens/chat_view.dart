import 'package:active_ecommerce_flutter/custom/toast_component.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/providers/chat_provider.dart';
import 'package:active_ecommerce_flutter/screens/firebase_constant.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../repositories/chat_repository.dart';

class ChatView extends StatefulWidget {
  final String peerId;
  final String name;
  final String peerAvatar;
  final String? productName;

  const ChatView(
      {Key? key,
      required this.peerId,
      required this.name,
      required this.peerAvatar,
      this.productName})
      : super(key: key);

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  ChatProvider chatProvider = ChatProvider();
  TextEditingController textEditingController = TextEditingController();
  FocusNode focusNode = FocusNode();
  String groupChatId = "";
  String currentUserId = '';

  List<QueryDocumentSnapshot> listMessage = [];
  int _limit = 20;
  int _limitIncrement = 20;
  bool isLoading = false;
  bool isShowSticker = false;
  String imageUrl = "";

  final ScrollController listScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    groupChatId = "${widget.peerId}_${user_id.$}";
    currentUserId = user_id.$.toString();
    chatProvider.addToChatList(peerId: widget.peerId);
    focusNode.addListener(onFocusChange);
    listScrollController.addListener(_scrollListener);
    chatProvider.startUpdatingIsScreenSee();
  }

  @override
  void dispose() {
    // Stop the timer when the screen is disposed
    chatProvider.stopUpdatingIsScreenSee();
    super.dispose();
  }

  _scrollListener() {
    if (!listScrollController.hasClients) return;
    if (listScrollController.offset >=
            listScrollController.position.maxScrollExtent &&
        !listScrollController.position.outOfRange &&
        _limit <= listMessage.length) {
      setState(() {
        _limit += _limitIncrement;
      });
    }
  }

  void onFocusChange() {
    if (focusNode.hasFocus) {
      // Hide sticker when keyboard appear
      setState(() {
        isShowSticker = false;
      });
    }
  }

  void onSendMessage(String content) {
    if (content.trim().isNotEmpty) {
      textEditingController.clear();
      chatProvider.sendMessage(content, widget.peerId);
      if (listScrollController.hasClients) {
        onPressSendMessageNotification(content);
        listScrollController.animateTo(0,
            duration: Duration(milliseconds: 300), curve: Curves.easeOut);
      }
      setState(() {});
    }
  }

  onPressSendMessageNotification(String message) async {
    if (message == "") {
      ToastComponent.showDialog("Please type Message");
      return;
    }
    var conversationCreateResponse = await ChatRepository()
        .chatMessageNotification(receiver_id: widget.peerId, message: message);
    if (conversationCreateResponse.result == false) {
      ToastComponent.showDialog("");
      return;
    }
    textEditingController.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: MyTheme.accent_color,
        iconTheme: IconThemeData(color: Colors.white),
        elevation: 0.0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "${widget.name}",
              style: TextStyle(color: MyTheme.white, fontSize: 16.0),
            ),
            if (widget.productName != null)
              Text(
                "${widget.productName ?? ""}",
                maxLines: 2,
                style: TextStyle(color: MyTheme.white, fontSize: 12.0),
              ),
          ],
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: WillPopScope(
          child: Stack(
            children: <Widget>[
              Column(
                children: <Widget>[
                  buildListMessage(),
                  buildInput(),
                ],
              ),
              // Loading
              buildLoading()
            ],
          ),
          onWillPop: onBackPress,
        ),
      ),
    );
  }

  Widget buildLoading() {
    return Positioned(
      child: isLoading ? LoadingView() : SizedBox.shrink(),
    );
  }

  Widget buildInput() {
    return Container(
      child: Row(
        children: <Widget>[
          Flexible(
            child: Container(
              child: TextField(
                onSubmitted: (value) {
                  if (value.trim().isNotEmpty) {
                    chatProvider.sendMessage(
                        textEditingController.text, widget.peerId);
                  }
                },
                style: TextStyle(color: Colors.black, fontSize: 15),
                controller: textEditingController,
                decoration: InputDecoration(
                    hintText: 'Type your message...',
                    hintStyle: TextStyle(color: MyTheme.grey_153),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 10.0)),
                focusNode: focusNode,
                autofocus: true,
              ),
            ),
          ),
          Material(
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 8),
              child: IconButton(
                icon: Icon(Icons.send),
                onPressed: () {
                  if (textEditingController.text.trim().isNotEmpty) {
                    onSendMessage(textEditingController.text);
                    textEditingController.clear();
                    setState(() {});
                  }
                },
                color: MyTheme.accent_color,
              ),
            ),
            color: Colors.white,
          ),
        ],
      ),
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
          border: Border(top: BorderSide(color: MyTheme.grey_153, width: 0.5)),
          color: Colors.white),
    );
  }

  Widget buildListMessage() {
    return Flexible(
      child: groupChatId.isNotEmpty
          ? StreamBuilder<QuerySnapshot>(
              stream: chatProvider.getChatStream(groupChatId, 20),
              builder: (BuildContext context,
                  AsyncSnapshot<QuerySnapshot> snapshot) {
                if (snapshot.hasData) {
                  listMessage = snapshot.data?.docs ?? [];
                  if (listMessage.length > 0) {
                    return ListView.builder(
                      padding: EdgeInsets.all(10),
                      itemBuilder: (context, index) =>
                          buildItem(index, snapshot.data!.docs[index]),
                      itemCount: snapshot.data?.docs.length,
                      reverse: true,
                      controller: listScrollController,
                    );
                  } else {
                    return Center(child: Text("No message here yet..."));
                  }
                } else {
                  return Center(
                    child: CircularProgressIndicator(
                      color: MyTheme.accent_color,
                    ),
                  );
                }
              },
            )
          : Center(
              child: CircularProgressIndicator(
                color: MyTheme.accent_color,
              ),
            ),
    );
  }

  Widget buildItem(int index, DocumentSnapshot document) {
    if (document != null) {
      MessageChat messageChat = MessageChat.fromDocument(document);
      if (messageChat.idFrom == user_id.$.toString()) {
        // Right (my message)
        return getRightChatView(messageChat, index);
      } else {
        // Left (peer message)
        return getLeftChatView(messageChat, index);
      }
    } else {
      return SizedBox.shrink();
    }
  }

  bool isLastMessageLeft(int index) {
    int lastIndex = listMessage.length - 1;
    if (index == lastIndex) {
      return true;
    } else if ((index < lastIndex) &&
        (listMessage[index + 1].get(FirestoreConstants.idFrom) ==
            currentUserId)) {
      print(
          "idFrom ${listMessage[index + 1].get(FirestoreConstants.idFrom)} userId $currentUserId");
      return true;
    } else {
      return false;
    }
  }

  bool isLastMessageRight(int index) {
    int lastIndex = listMessage.length - 1;
    if (index == lastIndex) {
      return true;
    } else if ((index < lastIndex) &&
        (listMessage[index + 1].get(FirestoreConstants.idFrom) !=
            currentUserId)) {
      print(
          "idFrom ${listMessage[index + 1].get(FirestoreConstants.idFrom)} userId $currentUserId");
      return true;
    } else {
      return false;
    }
  }

  Future<bool> onBackPress() {
    if (isShowSticker) {
      setState(() {
        isShowSticker = false;
      });
    } else {
      chatProvider.updateDataFirestore(
        FirestoreConstants.pathUserCollection,
        currentUserId,
        {FirestoreConstants.chattingWith: null},
      );
      Navigator.pop(context);
    }
    return Future.value(false);
  }

  Widget getRightChatView(MessageChat messageChat, int index) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Flexible(
          child: Container(
            margin: EdgeInsets.only(left: 80.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  child: Text(
                    messageChat.content ?? '',
                    style: TextStyle(color: Colors.white),
                  ),
                  padding: EdgeInsets.fromLTRB(15, 10, 15, 10),
                  decoration: BoxDecoration(
                      color: Colors.grey.shade500,
                      borderRadius: BorderRadius.circular(8)),
                  margin: EdgeInsets.only(bottom: 5, right: 10),
                ),
                Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        DateFormat('dd MMM kk:mm').format(
                            DateTime.fromMillisecondsSinceEpoch(
                                int.parse(messageChat.timestamp ?? ''))),
                        style: TextStyle(color: MyTheme.grey_153, fontSize: 12),
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      Image.asset(
                        "assets/ic_seen.png",
                        height: 14.0,
                        color: messageChat.isSeen != null && messageChat.isSeen
                            ? Colors.blue
                            : Colors.grey.shade400,
                      )
                    ],
                  ),
                  margin: EdgeInsets.only(bottom: 5, right: 10.0),
                )
              ],
            ),
          ),
        ),
        isLastMessageRight(index)
            // ? Material(
            //     color: Colors.grey.shade200,
            //     child: Image.network(
            //       avatar_original.$ ?? "",
            //       loadingBuilder: (BuildContext context, Widget child,
            //           ImageChunkEvent loadingProgress) {
            //         if (loadingProgress == null) return child;
            //         return Center(
            //           child: CircularProgressIndicator(
            //             color: MyTheme.accent_color,
            //             value: loadingProgress.expectedTotalBytes != null
            //                 ? loadingProgress.cumulativeBytesLoaded /
            //                     loadingProgress.expectedTotalBytes
            //                 : null,
            //           ),
            //         );
            //       },
            //       errorBuilder: (context, object, stackTrace) {
            //         return Icon(
            //           Icons.account_circle,
            //           size: 30,
            //           color: MyTheme.accent_color,
            //         );
            //       },
            //       width: 30,
            //       height: 30,
            //       fit: BoxFit.cover,
            //     ),
            //     borderRadius: BorderRadius.all(
            //       Radius.circular(18),
            //     ),
            //     clipBehavior: Clip.hardEdge,
            //   )

            /// upper code old code

            ? Material(
                color: Colors.grey.shade200,
                child: Image.network(
                  avatar_original.$ ?? "",
                  loadingBuilder: (BuildContext context, Widget child,
                      ImageChunkEvent? loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(
                        color: MyTheme.accent_color,
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                (loadingProgress.expectedTotalBytes ?? 1)
                            : null,
                      ),
                    );
                  },
                  errorBuilder: (context, object, stackTrace) {
                    return Icon(
                      Icons.account_circle,
                      size: 30,
                      color: MyTheme.accent_color,
                    );
                  },
                  width: 30,
                  height: 30,
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.all(
                  Radius.circular(18),
                ),
                clipBehavior: Clip.hardEdge,
              )
            : Container(
                width: 30.0,
              ),
      ],
      mainAxisAlignment: MainAxisAlignment.end,
    );
  }

  Widget getLeftChatView(MessageChat messageChat, int index) {
    var visibilityKey = GlobalKey();
    return VisibilityDetector(
        key: visibilityKey,
        child: IntrinsicWidth(
          child: Container(
            child: Column(
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    isLastMessageLeft(index)
                        ? Container(
                            height: 25.0,
                            width: 25.0,
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                            ),
                            // Image.network(
                            //   widget.peerAvatar ?? "",
                            //   loadingBuilder: (BuildContext context,
                            //       Widget child,
                            //       ImageChunkEvent loadingProgress) {
                            //     if (loadingProgress == null) return child;
                            //     return Center(
                            //       child: CircularProgressIndicator(
                            //         color: MyTheme.accent_color,
                            //         value: loadingProgress.expectedTotalBytes !=
                            //             null
                            //             ? loadingProgress
                            //             .cumulativeBytesLoaded /
                            //             loadingProgress.expectedTotalBytes
                            //             : null,
                            //       ),
                            //     );
                            //   },
                            //   errorBuilder: (context, object, stackTrace) {
                            //     return Icon(
                            //       Icons.account_circle,
                            //       size: 25,
                            //       color: MyTheme.accent_color,
                            //     );
                            //   },
                            //   width: 25.0,
                            //   height: 25.0,
                            //   fit: BoxFit.cover,
                            // ),
                            /// upper code old code
                            child: Image.network(
                              widget.peerAvatar ?? "",
                              loadingBuilder: (BuildContext context,
                                  Widget child,
                                  ImageChunkEvent? loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Center(
                                  child: CircularProgressIndicator(
                                    color: MyTheme.accent_color,
                                    value: loadingProgress.expectedTotalBytes !=
                                            null
                                        ? loadingProgress
                                                .cumulativeBytesLoaded /
                                            (loadingProgress
                                                    .expectedTotalBytes ??
                                                1)
                                        : null,
                                  ),
                                );
                              },
                              errorBuilder: (context, object, stackTrace) {
                                return Icon(
                                  Icons.account_circle,
                                  size: 25,
                                  color: MyTheme.accent_color,
                                );
                              },
                              width: 25.0,
                              height: 25.0,
                              fit: BoxFit.cover,
                            ),
                          )
                        : Container(width: 25),
                    Flexible(
                        child: Container(
                      margin: EdgeInsets.only(right: 80.0),
                      child: IntrinsicWidth(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              child: Text(
                                messageChat.content ?? '',
                                style: TextStyle(color: Colors.white),
                              ),
                              padding: EdgeInsets.fromLTRB(15, 10, 15, 10),
                              decoration: BoxDecoration(
                                  color: MyTheme.accent_color,
                                  borderRadius: BorderRadius.circular(8)),
                              margin: EdgeInsets.only(left: 10, bottom: 5.0),
                            ),
                            Align(
                              alignment: Alignment.topRight,
                              child: Container(
                                child: Text(
                                  DateFormat('dd MMM kk:mm').format(
                                      DateTime.fromMillisecondsSinceEpoch(
                                          int.parse(
                                              messageChat.timestamp ?? ''))),
                                  style: TextStyle(
                                      color: MyTheme.grey_153, fontSize: 12),
                                ),
                                margin: EdgeInsets.only(bottom: 5),
                              ),
                            )
                          ],
                        ),
                      ),
                    )),
                  ],
                ),

                // Time
              ],
              crossAxisAlignment: CrossAxisAlignment.start,
            ),
            margin: EdgeInsets.only(bottom: 10, right: 30.0),
          ),
        ),
        onVisibilityChanged: (visibilityInfo) {
          double visiblePercentage = visibilityInfo.visibleFraction * 100;
          if (visiblePercentage > 70.0) {
            chatProvider.updateIsSeen(
                listMessage[index].id, messageChat.idFrom ?? '');
            print("Is Seen Called.........");
            if (index == 0) {
              chatProvider.setMessageCountZero(messageChat.idFrom ?? '');
            }
          } else {
            print("Not visible;");
            print("Is Seen Not Called.........");
          }
        });
  }
}

class LoadingView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: CircularProgressIndicator(
          color: MyTheme.accent_color,
        ),
      ),
      color: Colors.white.withOpacity(0.8),
    );
  }
}
