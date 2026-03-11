String thisYear = DateTime.now().year.toString();

class AppConfig {
  static String copyright_text =
      "@ ActiveItZone " + thisYear; //this shows in the splash screen
  static String app_name = "BestMart"; //this shows in the splash screen
  static String purchase_code =
      "a743ae97-b602-45be-a359-e44b237e8562"; //enter your purchase code for the app from codecanyon

  static String system_key =
      r"system-key";
  //enter your purchase code for the app from codecanyon

  //Default language config
  static String default_language = "en";
  static String mobile_app_code = "en";
  static bool app_language_rtl = false;

  // static String googleApiKey = "AIzaSyDXb_Mq0lK0KfNT-1l4NxdUEHDNmIcPmFE";
  //static String googleApiKey = "AIzaSyBf6vMEhVYKsZ0K20FK-n8JLQFsI-X_xFc";
  static String googleApiKey = "AIzaSyAClfb4M5UcjGjrTMOiuamCcVPPlx_bZWE";

  //configure this
 static const bool HTTPS = true;
  // static const bool HTTPS = true;

  //configure this
  static const DOMAIN_PATH = "bestmart.in"; //localhost
 // static const DOMAIN_PATH = "192.168.1.143/active_ecommerce"; //localhost
  //static const DOMAIN_PATH = "domain.com"; //inside a folder

  //do not configure these below
  static const String API_ENDPATH = "api/v2";
  static const String PROTOCOL = HTTPS ? "https://" : "http://";
  static const String RAW_BASE_URL = "$PROTOCOL$DOMAIN_PATH";
  static const String BASE_URL = "$RAW_BASE_URL/$API_ENDPATH";
}

//https://api/v2/getSearchDetails