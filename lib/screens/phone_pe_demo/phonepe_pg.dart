// import 'dart:convert' show base64Encode, jsonEncode, utf8;
// import 'dart:developer';
//
// import 'package:active_ecommerce_flutter/helpers/shared_value_helper.dart';
// import 'package:crypto/crypto.dart';
// import 'package:flutter/material.dart';
// import 'package:phonepe_payment_sdk/phonepe_payment_sdk.dart';
// import 'package:uuid/uuid.dart';
//
// import 'check_out_page.dart';
//
// class PhonepePg {
//   int amount;
//   BuildContext context;
//   PhonepePg({required this.context, required this.amount});
//   String marchentId = "M22DS5HMQPV78";
//   // String salt = "099eb0cd-02cf-4e2a-8aca-3e6c6aff0399";
//   String salt = "123710c2-ba5e-4325-b6f3-8e021c543dbb";
//   int saltIndex = 1;
//   String callbackURL = "https://www.webhook.site/callback-url";
//   String apiEndPoint = "/pg/v1/pay";
//
//   init() {
//     PhonePePaymentSdk.init("PRODUCTION", null, marchentId, true).then((val) {
//       print('PhonePe SDK Initialized - $val');
//       startTransaction();
//     }).catchError((error) {
//       print('PhonePe SDK error - $error');
//       // return <dynamic>{};
//     });
//     generateMerchantTransactionId();
//   }
//
//   String generateMerchantTransactionId() {
//     var uuid = Uuid();
//     print(uuid);
//     print(uuid);
//
//     return "MT" + uuid.v4();
//   }
//
//   startTransaction() {
//     String merchantTransactionId = generateMerchantTransactionId();
//     print(merchantTransactionId);
//     print("merchantTransactionId");
//
//     Map body = {
//       "merchantId": marchentId,
//       "merchantTransactionId": merchantTransactionId,
//       "merchantUserId": user_id.toString(), // login
//       "amount": amount * 100, // paisa
//       "callbackUrl": callbackURL,
//       "mobileNumber": "9493798937", // login
//       "paymentInstrument": {"type": "PAY_PAGE"}
//     };
//
//     log(body.toString());
//     // base64
//     String bodyEncoded = base64Encode(utf8.encode(jsonEncode(body)));
//     // checksum =
//     // base64Body + apiEndPoint + salt
//     var byteCodes = utf8.encode(bodyEncoded + apiEndPoint + salt);
//     // sha256
//     String checksum = "${sha256.convert(byteCodes)}###$saltIndex";
//
//     // PhonePePaymentSdk.startTransaction(bodyEncoded, callbackURL, checksum, "")
//     //     .then((success) {
//     //   log("Payment success ${success}");
//     //   Navigator.pushAndRemoveUntil(context,
//     //       MaterialPageRoute(builder: (a) => CheckoutPage()), (e) => false);
//     // }).catchError((error) {
//     //   log("Payment failed ${error}");
//     // });
//
//     PhonePePaymentSdk.startTransaction(bodyEncoded, callbackURL, checksum, "com.phonepe.app")
//         .then((success) {
//       log("Payment success ${success}");
//       // Handle successful transaction here, update UI or navigate
//       Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(builder: (a) => CheckoutPage()),
//               (e) => false);
//     }).catchError((error) {
//       log("Payment failed ${error}");
//       // Handle failure, show an error to the user
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Payment Failed: ${error.toString()}")),
//       );
//     });
//   }
// }