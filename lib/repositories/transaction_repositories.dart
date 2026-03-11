import 'dart:convert';
import 'package:http/http.dart' as http;
import '../data_model/phone_verify_master.dart';
import '../data_model/transaction_master.dart';
import '../helpers/shared_value_helper.dart';

class TransactionRepository {

  Future<TransactionMaster> transactionRewardPoint(
      {required Map<String, dynamic> params}) async {
    Uri url = Uri.parse("https://bestmart.in/api/v2/updateRewardPoint");
    //Uri.parse("${AppConfig.BASE_URL}/profile/user-referral-trans-list");

    try {
      final response = await http.post(
        url,
        body: jsonEncode(params),
        headers: {
          "App-Language": app_language.$,
          "Content-Type": "application/json",
        },
      );

      print("Request URL: =============== >>>>> $url");
      print("Request Body: =============== >>>>> ${jsonEncode(params)}");
      print("Response Status: =============== >>>>> ${response.statusCode}");
      print("Response Body: =============== >>>>> ${response.body}");

      if (response.statusCode == 200) {
        return TransactionMaster.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }

  Future<TransactionMaster> transactionRewardPointToSeller(
      {required Map<String, dynamic> params}) async {
    Uri url = Uri.parse("https://bestmart.in/api/v2/sendRewardPointToSeller");
    //Uri.parse("${AppConfig.BASE_URL}/profile/user-referral-trans-list");

    try {
      final response = await http.post(
        url,
        body: jsonEncode(params),
        headers: {
          "App-Language": app_language.$,
          "Content-Type": "application/json",
        },
      );

      print("Request URL: =============== >>>>> $url");
      print("Request Body: =============== >>>>> ${jsonEncode(params)}");
      print("Response Status: =============== >>>>> ${response.statusCode}");
      print("Response Body: =============== >>>>> ${response.body}");

      if (response.statusCode == 200) {
        return TransactionMaster.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }

  Future<PhoneVerifyMaster> senderPhoneNoVerify(
      {required Map<String, dynamic> params}) async {
    Uri url = Uri.parse("https://bestmart.in/api/v2/veryMobileNumber");
    //Uri.parse("${AppConfig.BASE_URL}/profile/user-referral-trans-list");

    try {
      final response = await http.post(
        url,
        body: jsonEncode(params),
        headers: {
          "App-Language": app_language.$,
          "Content-Type": "application/json",
        },
      );

      print("Request URL: =============== >>>>> $url");
      print("Request Body: =============== >>>>> ${jsonEncode(params)}");
      print("Response Status: =============== >>>>> ${response.statusCode}");
      print("Response Body: =============== >>>>> ${response.body}");

      if (response.statusCode == 200) {
        return PhoneVerifyMaster.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }


  Future<PhoneVerifyMaster> senderEmailVerify(
      {required Map<String, dynamic> params}) async {
    Uri url = Uri.parse("https://bestmart.in/api/v2/veryEmail");
    //Uri.parse("${AppConfig.BASE_URL}/profile/user-referral-trans-list");

    try {
      final response = await http.post(
        url,
        body: jsonEncode(params),
        headers: {
          "App-Language": app_language.$,
          "Content-Type": "application/json",
        },
      );

      print("Request URL: =============== >>>>> $url");
      print("Request Body: =============== >>>>> ${jsonEncode(params)}");
      print("Response Status: =============== >>>>> ${response.statusCode}");
      print("Response Body: =============== >>>>> ${response.body}");

      if (response.statusCode == 200) {
        return PhoneVerifyMaster.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }
}
