// import 'package:active_ecommerce_flutter/screens/phone_pe_demo/phonepe_pg.dart';
// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const CheckoutPage(),
//     );
//   }
// }
// class CheckoutPage extends StatefulWidget {
//   const CheckoutPage({super.key});
//
//   @override
//   State<CheckoutPage> createState() => _CheckoutPageState();
// }
//
// class _CheckoutPageState extends State<CheckoutPage> {
//   TextEditingController textEditingController = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Checkout"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: textEditingController,
//               decoration: InputDecoration(
//                   hintText: "Enter amount", border: OutlineInputBorder()),
//             ),
//             ElevatedButton(
//                 onPressed: () {
//                   PhonepePg(context: context, amount: int.parse(textEditingController.text)).init();
//                 },
//                 child: const Text("Check out"))
//           ],
//         ),
//       ),
//     );
//   }
// }