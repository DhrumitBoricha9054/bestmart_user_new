import 'package:flutter/material.dart';

import 'my_theme.dart';

class MyAppBar {
  bool? centerTitle = false;
  String title;
  BuildContext context;

  MyAppBar({required this.title, required this.context, this.centerTitle});

  AppBar show() {
    return AppBar(
      leadingWidth: 0.0,
      centerTitle: centerTitle,
      elevation: 5,
      automaticallyImplyLeading: false,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 24,
            height: 24,
            child: IconButton(
              splashRadius: 15,
              padding: EdgeInsets.all(0.0),
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back,
                color: MyTheme.accent_color,
              ),
            ),
          ),
          Text(
            title,
            style: TextStyle(color: Colors.black),
          ),
          SizedBox(
            width: 10,
          ),
        ],
      ),
      backgroundColor: Colors.white,
      /*leading:Container(
        margin: EdgeInsets.only(left: 10),
        child: IconButton(

          iconSize: 20,
          splashRadius: 15,
          padding: EdgeInsets.zero,
            onPressed: (){
          Navigator.pop(context);
        }, icon: Image.asset(
          'assets/icon/back_arrow.png',
          height: 20,
          width: 20,
          //color: MyTheme.dark_grey,
        ),),
      ),*/
    );
  }
}
