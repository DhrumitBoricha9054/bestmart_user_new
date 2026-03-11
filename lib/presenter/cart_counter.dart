import 'dart:async';
import 'dart:convert';
import 'package:active_ecommerce_flutter/repositories/cart_repository.dart';
import 'package:flutter/material.dart';

class CartCounter extends ChangeNotifier {
  int cartCounter = 0;

  Future<void> getCount() async {
    try {
      var res = await CartRepository().getCartCount();
      var data = jsonDecode(res); // Now 'res' is a JSON string
      if (data['count'] != null) {
        cartCounter = data['count'];
        notifyListeners();
      } else {
        print('Invalid JSON structure: $data');
      }
    } catch (e) {
      print('Error in CartCounter.getCount: $e');
      // Handle or log the error as needed
    }
  }

  void dismiss() {
    // Cleanup if needed
  }
}


// class CartCounter extends ChangeNotifier {
//   int cartCounter = 0;
//
//   Future<void> getCount() async {
//     try {
//       var res = await CartRepository().getCartCount();
//       cartCounter = res.count;
//       notifyListeners();
//     } catch (e) {
//       // Log or handle the error as needed
//       print('Error in CartCounter.getCount: $e');
//     }
//   }
//
//   void dismiss() {
//     // Cleanup if needed
//   }
// }
