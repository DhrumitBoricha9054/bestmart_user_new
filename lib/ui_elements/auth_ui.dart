import 'package:active_ecommerce_flutter/custom/box_decorations.dart';
import 'package:active_ecommerce_flutter/custom/device_info.dart';
import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:active_ecommerce_flutter/screens/shg_register_member/shg_register_member_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AuthScreen {
  static Widget buildScreen(
      BuildContext context, String headerText, Widget child,
      {bool isSHGMember = false, bool showShgButton = false}) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.white,
        statusBarIconBrightness: Brightness.light));

    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Container(
              height: DeviceInfo(context).height! / 2.5,
              width: DeviceInfo(context).width,
              color: MyTheme.accent_color,
              alignment: Alignment.topRight,
              child: Image.asset(
                "assets/background_1.png",
              ),
            ),
            CustomScrollView(
              physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics()),
              slivers: [
                SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      SizedBox(
                          height:
                              headerText == "Welcome to BestMart" ? 110 : 75),
                      Padding(
                        padding: EdgeInsets.only(
                            top: MediaQuery.of(context).viewPadding.top),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 12),
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                  color: MyTheme.white,
                                  borderRadius: BorderRadius.circular(8)),
                              child: Image.asset(
                                  'assets/login_registration_form_logo.jpg'),
                            ),
                            // Column(
                            //   children: [
                            //     Container(
                            //       padding: EdgeInsets.symmetric(
                            //           horizontal: 8, vertical: 12),
                            //       width: 72,
                            //       height: 72,
                            //       decoration: BoxDecoration(
                            //           color: MyTheme.white,
                            //           borderRadius: BorderRadius.circular(8)),
                            //       child: Image.asset(
                            //           'assets/login_registration_form_logo.jpg'),
                            //     ),
                            //     SizedBox(height: 10),
                            //     Image.asset(
                            //       "assets/login_mepma_bulk_logo.png",
                            //     ),
                            //   ],
                            // )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20.0, top: 10),
                        child: Text(
                          headerText,
                          style: TextStyle(
                              color: MyTheme.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18.0),
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 20),
                          decoration:
                              BoxDecorations.buildBoxDecoration_1(radius: 16),
                          child: child,
                        ),
                      ),
                      if (!isSHGMember && showShgButton)
                        Padding(
                          padding: const EdgeInsets.only(
                              top: 30.0, left: 50, right: 50),
                          child: Container(
                            height: 45,
                            decoration: BoxDecoration(
                                border:
                                    Border.all(color: Colors.blue, width: 1),
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(12.0))),
                            child: TextButton(
                              style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  backgroundColor: Colors.blue,
                                  disabledBackgroundColor: MyTheme.grey_153,
                                  minimumSize: Size(
                                      MediaQuery.of(context).size.width, 50.0),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(6.0),
                                      side: BorderSide(
                                          color: MyTheme.accent_color,
                                          width: 0.0))),
                              child: Text(
                                "Register as a SHG Member",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600),
                              ),
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        ShgRegisterMemberView(),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                    ],
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AuthScreenSHG {
  static Widget buildScreen(
      BuildContext context, String headerText, Widget child,
      {bool isSHGMember = false, bool showShgButton = false}) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.white,
        statusBarIconBrightness: Brightness.light));

    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Container(
              height: DeviceInfo(context).height! / 2.5,
              width: DeviceInfo(context).width,
              color: MyTheme.accent_color,
              alignment: Alignment.topRight,
              child: Image.asset(
                "assets/background_1.png",
              ),
            ),
            CustomScrollView(
              physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics()),
              slivers: [
                SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      SizedBox(
                          height:
                              headerText == "Welcome to BestMart" ? 110 : 75),
                      Padding(
                        padding: EdgeInsets.only(
                            top: MediaQuery.of(context).viewPadding.top),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Column(
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 12),
                                  width: 72,
                                  height: 72,
                                  decoration: BoxDecoration(
                                      color: MyTheme.white,
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Image.asset(
                                      'assets/login_registration_form_logo.jpg'),
                                ),
                                SizedBox(height: 10),
                                Image.asset(
                                  "assets/login_mepma_bulk_logo.png",
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20.0, top: 10),
                        child: Text(
                          headerText,
                          style: TextStyle(
                              color: MyTheme.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18.0),
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 20),
                          decoration:
                              BoxDecorations.buildBoxDecoration_1(radius: 16),
                          child: child,
                        ),
                      ),
                      if (!isSHGMember && showShgButton)
                        Padding(
                          padding: const EdgeInsets.only(
                              top: 30.0, left: 50, right: 50),
                          child: Container(
                            height: 45,
                            decoration: BoxDecoration(
                                border:
                                    Border.all(color: Colors.blue, width: 1),
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(12.0))),
                            child: TextButton(
                              style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  backgroundColor: Colors.blue,
                                  disabledBackgroundColor: MyTheme.grey_153,
                                  minimumSize: Size(
                                      MediaQuery.of(context).size.width, 50.0),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(6.0),
                                      side: BorderSide(
                                          color: MyTheme.accent_color,
                                          width: 0.0))),
                              child: Text(
                                "Register as a SHG Member",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600),
                              ),
                              onPressed: () {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        ShgRegisterMemberView(),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                    ],
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SHGRegisterMemberScreen {
  static Widget buildScreen(
      BuildContext context, String headerText, Widget child) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.white,
        statusBarIconBrightness: Brightness.light));

    return Directionality(
      textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Container(
              height: DeviceInfo(context).height! / 2.5,
              width: DeviceInfo(context).width,
              color: MyTheme.accent_color,
              alignment: Alignment.topRight,
              child: Image.asset(
                "assets/background_1.png",
              ),
            ),
            CustomScrollView(
              physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics()),
              slivers: [
                SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      SizedBox(
                          height:
                              headerText == "Welcome to BestMart" ? 110 : 75),
                      Padding(
                        padding: EdgeInsets.only(
                            top: MediaQuery.of(context).viewPadding.top),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Always show both logos for SHG registration screen
                            Column(
                              children: [
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 12),
                                  width: 72,
                                  height: 72,
                                  decoration: BoxDecoration(
                                      color: MyTheme.white,
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Image.asset(
                                      'assets/login_registration_form_logo.jpg'),
                                ),
                                SizedBox(height: 10),
                                Image.asset(
                                  "assets/login_mepma_bulk_logo.png",
                                  width: 72,
                                  height: 72,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20.0, top: 10),
                        child: Text(
                          headerText,
                          style: TextStyle(
                              color: MyTheme.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18.0),
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 20),
                          decoration:
                              BoxDecorations.buildBoxDecoration_1(radius: 16),
                          child: child,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
// class AuthScreen {
//   static Widget buildScreen(
//       BuildContext context, String headerText, Widget child,
//       {bool isSHGMember = false, bool showShgButton = false}) {
//     // Add isSHGMember parameter
//     SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
//         statusBarColor: Colors.transparent,
//         systemNavigationBarDividerColor: Colors.white,
//         statusBarIconBrightness: Brightness.light));
//     return Directionality(
//       textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         body: Stack(
//           children: [
//             Container(
//               height: DeviceInfo(context).height! / 2.5,
//               width: DeviceInfo(context).width,
//               color: MyTheme.accent_color,
//               alignment: Alignment.topRight,
//               child: Image.asset(
//                 "assets/background_1.png",
//               ),
//             ),
//             CustomScrollView(
//               physics: const BouncingScrollPhysics(
//                   parent: AlwaysScrollableScrollPhysics()),
//               slivers: [
//                 SliverList(
//                   delegate: SliverChildListDelegate(
//                     [
//                       SizedBox(
//                           height:
//                               headerText == "Welcome to BestMart" ? 110 : 75),
//                       Padding(
//                         padding: EdgeInsets.only(
//                             top: MediaQuery.of(context).viewPadding.top),
//                         child: Row(
//                           children: [
//                             !isSHGMember == true
//                                 ? Container(
//                                     padding: EdgeInsets.symmetric(
//                                         horizontal: 8, vertical: 12),
//                                     width: 72,
//                                     height: 72,
//                                     decoration: BoxDecoration(
//                                         color: MyTheme.white,
//                                         borderRadius: BorderRadius.circular(8)),
//                                     child: Image.asset(
//                                         'assets/login_registration_form_logo.jpg'),
//                                   )
//                                 : Column(
//                                     children: [
//                                       Container(
//                                         padding: EdgeInsets.symmetric(
//                                             horizontal: 8, vertical: 12),
//                                         width: 72,
//                                         height: 72,
//                                         decoration: BoxDecoration(
//                                             color: MyTheme.white,
//                                             borderRadius:
//                                                 BorderRadius.circular(8)),
//                                         child: Image.asset(
//                                             'assets/login_registration_form_logo.jpg'),
//                                       ),
//                                       SizedBox(height: 10),
//                                       Image.asset(
//                                         "assets/login_mepma_bulk_logo.png",
//                                       ),
//                                     ],
//                                   ),
//                           ],
//                           mainAxisAlignment: MainAxisAlignment.center,
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.only(bottom: 20.0, top: 10),
//                         child: Text(
//                           headerText,
//                           style: TextStyle(
//                               color: MyTheme.white,
//                               fontSize: 18,
//                               fontWeight: FontWeight.w600),
//                           textAlign: TextAlign.center,
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 18.0),
//                         child: Container(
//                           padding: EdgeInsets.symmetric(vertical: 20),
//                           decoration:
//                               BoxDecorations.buildBoxDecoration_1(radius: 16),
//                           child: child,
//                         ),
//                       ),
//                       if (!isSHGMember && showShgButton)
//                         Padding(
//                           padding: const EdgeInsets.only(
//                               top: 30.0, left: 50, right: 50),
//                           child: Container(
//                             height: 45,
//                             decoration: BoxDecoration(
//                                 border:
//                                     Border.all(color: Colors.blue, width: 1),
//                                 borderRadius: const BorderRadius.all(
//                                     Radius.circular(12.0))),
//                             child: TextButton(
//                               style: TextButton.styleFrom(
//                                   padding: EdgeInsets.zero,
//                                   backgroundColor: Colors.blue,
//                                   disabledBackgroundColor: MyTheme.grey_153,
//                                   minimumSize: Size(
//                                       MediaQuery.of(context).size.width, 50.0),
//                                   shape: RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.circular(6.0),
//                                       side: BorderSide(
//                                           color: MyTheme.accent_color,
//                                           width: 0.0))),
//                               child: Text(
//                                 "Register as a SHG Member",
//                                 style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: 13,
//                                     fontWeight: FontWeight.w600),
//                               ),
//                               onPressed: () {
//                                 Navigator.pushReplacement(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder: (context) =>
//                                         ShgRegisterMemberView(),
//                                   ),
//                                 );
//                               },
//                             ),
//                           ),
//                         ),
//                     ],
//                   ),
//                 )
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// // class AuthScreen {
// //   static Widget buildScreen(
// //       BuildContext context, String headerText, Widget child) {
// //     SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
// //         statusBarColor: Colors.transparent,
// //         systemNavigationBarDividerColor: Colors.white,
// //         statusBarIconBrightness: Brightness.light));
// //     return Directionality(
// //       textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
// //       child: Scaffold(
// //         //key: _scaffoldKey,
// //         //drawer: MainDrawer(),
// //         backgroundColor: Colors.white,
// //         //appBar: buildAppBar(context),
// //         body: Stack(
// //           children: [
// //             Container(
// //               height: DeviceInfo(context).height! / 2.5,
// //               width: DeviceInfo(context).width,
// //               color: MyTheme.accent_color,
// //               alignment: Alignment.topRight,
// //               child: Image.asset(
// //                 "assets/background_1.png",
// //               ),
// //             ),
// //             CustomScrollView(
// //               //controller: _mainScrollController,
// //               physics: const BouncingScrollPhysics(
// //                   parent: AlwaysScrollableScrollPhysics()),
// //               slivers: [
// //                 SliverList(
// //                   delegate: SliverChildListDelegate(
// //                     [
// //                       SizedBox(
// //                           height:
// //                               headerText == "Welcome to BestMart" ? 110 : 75),
// //                       Padding(
// //                         padding: EdgeInsets.only(
// //                             top: MediaQuery.of(context).viewPadding.top),
// //                         child: Row(
// //                           children: [
// //                             Container(
// //                               padding: EdgeInsets.symmetric(
// //                                   horizontal: 8, vertical: 12),
// //                               width: 72,
// //                               height: 72,
// //                               decoration: BoxDecoration(
// //                                   color: MyTheme.white,
// //                                   borderRadius: BorderRadius.circular(8)),
// //                               child: Image.asset(
// //                                   'assets/login_registration_form_logo.jpg'),
// //                             ),
// //                           ],
// //                           mainAxisAlignment: MainAxisAlignment.center,
// //                         ),
// //                       ),
// //                       Padding(
// //                         padding: const EdgeInsets.only(bottom: 20.0, top: 10),
// //                         child: Text(
// //                           headerText,
// //                           style: TextStyle(
// //                               color: MyTheme.white,
// //                               fontSize: 18,
// //                               fontWeight: FontWeight.w600),
// //                           textAlign: TextAlign.center,
// //                         ),
// //                       ),
// //                       Padding(
// //                         padding: const EdgeInsets.symmetric(horizontal: 18.0),
// //                         child: Container(
// //                           padding: EdgeInsets.symmetric(vertical: 20),
// //                           decoration:
// //                               BoxDecorations.buildBoxDecoration_1(radius: 16),
// //                           child: child,
// //                         ),
// //                       ),
// //
// //                       // New Button Add
// //                       Padding(
// //                         padding: const EdgeInsets.only(
// //                             top: 30.0, left: 50, right: 50),
// //                         child: Container(
// //                           height: 45,
// //                           decoration: BoxDecoration(
// //                               border: Border.all(color: Colors.blue, width: 1),
// //                               borderRadius: const BorderRadius.all(
// //                                   Radius.circular(12.0))),
// //                           child: TextButton(
// //                             style: TextButton.styleFrom(
// //                                 padding: EdgeInsets.zero,
// //                                 backgroundColor: Colors.blue,
// //                                 disabledBackgroundColor: MyTheme.grey_153,
// //                                 minimumSize: Size(
// //                                     MediaQuery.of(context).size.width, 50.0),
// //                                 shape: RoundedRectangleBorder(
// //                                     borderRadius: BorderRadius.circular(6.0),
// //                                     side: BorderSide(
// //                                         color: MyTheme.accent_color,
// //                                         width: 0.0))),
// //                             child: Text(
// //                               "Register as a SHG Member",
// //                               style: TextStyle(
// //                                   color: Colors.white,
// //                                   fontSize: 13,
// //                                   fontWeight: FontWeight.w600),
// //                             ),
// //                             onPressed: () {
// //                               Navigator.push(
// //                                   context,
// //                                   MaterialPageRoute(
// //                                       builder: (context) =>
// //                                           ShgRegisterMemberView()));
// //                             },
// //                           ),
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 )
// //               ],
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// class SHGRegisterMemberScreen {
//   static Widget buildScreen(
//       BuildContext context, String headerText, Widget child) {
//     SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
//         statusBarColor: Colors.transparent,
//         systemNavigationBarDividerColor: Colors.white,
//         statusBarIconBrightness: Brightness.light));
//     return Directionality(
//       textDirection: app_language_rtl.$ ? TextDirection.rtl : TextDirection.ltr,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         body: Stack(
//           children: [
//             Container(
//               height: DeviceInfo(context).height! / 2.5,
//               width: DeviceInfo(context).width,
//               color: MyTheme.accent_color,
//               alignment: Alignment.topRight,
//               child: Image.asset(
//                 "assets/background_1.png",
//               ),
//             ),
//             CustomScrollView(
//               //controller: _mainScrollController,
//               physics: const BouncingScrollPhysics(
//                   parent: AlwaysScrollableScrollPhysics()),
//               slivers: [
//                 SliverList(
//                   delegate: SliverChildListDelegate(
//                     [
//                       SizedBox(
//                           height:
//                               headerText == "Welcome to BestMart" ? 110 : 75),
//                       Padding(
//                         padding: EdgeInsets.only(
//                             top: MediaQuery.of(context).viewPadding.top),
//                         child: Row(
//                           children: [
//                             Column(
//                               children: [
//                                 Container(
//                                   padding: EdgeInsets.symmetric(
//                                       horizontal: 8, vertical: 12),
//                                   width: 72,
//                                   height: 72,
//                                   decoration: BoxDecoration(
//                                       color: MyTheme.white,
//                                       borderRadius: BorderRadius.circular(8)),
//                                   child: Image.asset(
//                                       'assets/login_registration_form_logo.jpg'),
//                                 ),
//                                 SizedBox(height: 10),
//                                 Image.asset(
//                                   "assets/login_mepma_bulk_logo.png",
//                                 ),
//                               ],
//                             ),
//                           ],
//                           mainAxisAlignment: MainAxisAlignment.center,
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.only(bottom: 20.0, top: 10),
//                         child: Text(
//                           headerText,
//                           style: TextStyle(
//                               color: MyTheme.white,
//                               fontSize: 18,
//                               fontWeight: FontWeight.w600),
//                           textAlign: TextAlign.center,
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 18.0),
//                         child: Container(
//                           padding: EdgeInsets.symmetric(vertical: 20),
//                           decoration:
//                               BoxDecorations.buildBoxDecoration_1(radius: 16),
//                           child: child,
//                         ),
//                       ),
//                     ],
//                   ),
//                 )
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
