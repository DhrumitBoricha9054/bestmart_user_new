import 'dart:convert';
import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';

class DynamicLinkProvider {
  final String apiKey = 'AIzaSyBuWBDTE3nFZcEzVn5bvFKmMeFxiEEVMMA';
  Future<String> createLink(String refCode) async {
    final String url = "https://bestmart.in?ref=$refCode";
    final response = await http.post(
      Uri.parse(
          "https://firebasedynamiclinks.googleapis.com/v1/shortLinks?key=$apiKey"),
      headers: {
        'Content-Type': 'application/json',
      },
      body: json.encode({
        "dynamicLinkInfo": {
          "domainUriPrefix": "https://bestone.page.link",
          "link": url,
          "androidInfo": {
            "androidPackageName": "in.co.bestone",
            "androidFallbackLink":
                "https://play.google.com/store/apps/details?id=in.co.bestone",
            "androidMinPackageVersionCode": "1",
          },
          "iosInfo": {
            "iosBundleId": "in.co.bestone",
            "iosFallbackLink": "https://apps.apple.com/app/id6446163734",
            "iosAppStoreId": "6446163734",
          },
          "socialMetaTagInfo": {
            "socialTitle": "Join BestMart with my referral code: $refCode",
            "socialDescription":
                "Get rewards when you join BestMart using my referral code!",
            "socialImageLink": "https://bestmart.in/assets/app_logo.png",
          },
        }
      }),
    );

    if (response.statusCode == 200) {
      final responseData = json.decode(response.body);
      return responseData['shortLink']; // Access the short link
    } else {
      print("Error creating dynamic link: ${response.body}");
      return Future.error("Failed to create dynamic link");
    }
  }

  Future<void> initDynamicLink() async {
    final instanceLink = await FirebaseDynamicLinks.instance.getInitialLink();
    if (instanceLink != null) {
      final Uri refLink = instanceLink.link;
      Share.share("this is the link ${refLink.queryParameters["ref"]}");
    }
  }
}
