import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/providers/chat_provider.dart';
import 'package:active_ecommerce_flutter/screens/chat_view.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatUserList extends StatefulWidget {
  const ChatUserList({Key? key}) : super(key: key);

  @override
  State<ChatUserList> createState() => _ChatUserListState();
}

class _ChatUserListState extends State<ChatUserList> {
  List<QueryDocumentSnapshot> chatUsersList = [];
  ChatProvider chatProvider = ChatProvider();
  bool isChatListLoading = true;

  @override
  void initState() {
    super.initState();
    getChatUserList();
  }

  void getChatUserList() async {
    isChatListLoading = true;
    setState(() {});
    chatUsersList = await chatProvider.getUserChatList();

    isChatListLoading = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        backgroundColor: MyTheme.accent_color,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text(
          "Messages",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: isChatListLoading
          ? Center(
              child: CircularProgressIndicator(),
            )
          : (chatUsersList == null || chatUsersList.length == 0)
              ? Center(
                  child: Text("No messages found"),
                )
              : ListView.separated(
                  padding:
                      EdgeInsets.symmetric(vertical: 20.0, horizontal: 15.0),
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          CupertinoPageRoute(
                            builder: (context) {
                              return ChatView(
                                peerId: chatUsersList[index].get("authUserId"),
                                name: chatUsersList[index].get("authUserName") != null &&
                                        chatUsersList[index]
                                            .get("authUserName")
                                            .toString()
                                            .isNotEmpty
                                    ? chatUsersList[index].get("authUserName")
                                    : "NA",
                                peerAvatar:
                                    chatUsersList[index].get("authUserImage"),
                              );
                            },
                          ),
                        );
                      },
                      child: getChatListItem(
                          queryDocumentSnapshot: chatUsersList[index]),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return Container(
                      width: MediaQuery.of(context).size.width,
                      height: 10.0,
                      color: Colors.transparent,
                    );
                  },
                  itemCount: chatUsersList.length),
    );
  }

  Widget getChatListItem(
      {required QueryDocumentSnapshot queryDocumentSnapshot}) {
    return Container(
      padding: EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 50.0,
            width: 50.0,
            padding: EdgeInsets.all(1.0),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey, width: 1.0)),
            child: Image.network(
              queryDocumentSnapshot.get("authUserImage"),
              fit: BoxFit.cover,
              errorBuilder: (context, object, stacktrace) {
                return Image.network(
                    "https://www.pngkey.com/png/detail/230-2301779_best-classified-apps-default-user-profile.png",
                    fit: BoxFit.cover);
              },
            ),
          ),
          SizedBox(
            width: 20.0,
          ),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 5.0,
                ),
                Text(
                  queryDocumentSnapshot.get("authUserName"),
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 15.0),
                ),
                SizedBox(
                  height: 5.0,
                ),
                // Text(
                //   "how are you? and how will you get",
                //   style: TextStyle(
                //       color: Colors.grey,
                //       fontWeight: FontWeight.w500,
                //       fontSize: 12.0),
                // ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
