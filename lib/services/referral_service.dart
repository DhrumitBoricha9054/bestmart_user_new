import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:flutter_install_referrer/flutter_install_referrer.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import '../data_model/referral_data_model.dart';

class ReferralService {
  static const String _installReferrerKey = 'install_referrer_data';
  static const String _referralCodeFromUrlKey = 'referral_code_from_url';

  /// Initialize the referral service and check for install referrer
  static Future<void> initialize() async {
    try {
      // Disabled automatic install referrer check - only use referral codes when user clicks a link
      // await _checkInstallReferrer();

      // Check for referral code from URL/deep link (only when user explicitly clicks a link)
      await _checkReferralCodeFromUrl();

      log('ReferralService initialized successfully');
    } catch (e) {
      log('Error initializing ReferralService: $e');
    }
  }

  /// Check for install referrer data from Google Play Store/App Store
  static Future<void> _checkInstallReferrer() async {
    try {
      // Get install referrer data from Google Play Store/App Store
      final referrerDetails = await InstallReferrer.referrer;

      log('Install referrer details: $referrerDetails');

      // Access the referrer data properly
      String? referrerData;

      // Try different ways to access the referrer data
      // For flutter_install_referrer 2.0.2, try different properties
      try {
        // Try to access the referrer data using reflection-like approach
        // The exact property name may vary, so we'll try multiple approaches
        referrerData = referrerDetails.toString();

        // If toString doesn't give us useful data, try to extract from the object
        if (referrerData == 'null' || referrerData.isEmpty) {
          // Try to access common property names
          try {
            // This is a fallback - the actual property name might be different
            referrerData = referrerDetails.toString();
          } catch (e) {
            log('Error accessing referrer data: $e');
            referrerData = null;
          }
        }
      } catch (e) {
        log('Error accessing referrer property: $e');
        referrerData = null;
      }

      if (referrerData != null &&
          referrerData.isNotEmpty &&
          referrerData != 'null') {
        log('Install referrer data found: $referrerData');

        // Try to extract referral code from the referrer data
        String? referralCode = _extractReferralCodeFromUrl(referrerData);

        if (referralCode != null && referralCode.isNotEmpty) {
          // Save install referrer data
          await _saveInstallReferrerData(referrerDetails);

          // Save referral code if not already saved
          final existingCode = await ReferralHelper.getReferralCode();
          if (existingCode == null || existingCode.isEmpty) {
            await ReferralHelper.saveReferralCode(referralCode,
                source: 'install_referrer');
            log('Referral code saved from install referrer: $referralCode');
          } else {
            log('Referral code already exists, not overwriting: $existingCode');
          }
        } else {
          log('No referral code found in install referrer data: $referrerData');
        }
      } else {
        log('No install referrer data found or data is empty');
      }
    } catch (e) {
      log('Error checking install referrer: $e');
    }
  }

  /// Check for referral code from URL/deep link
  static Future<void> _checkReferralCodeFromUrl() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final referralCodeFromUrl = prefs.getString(_referralCodeFromUrlKey);

      if (referralCodeFromUrl != null && referralCodeFromUrl.isNotEmpty) {
        // Save referral code if not already saved
        final existingCode = await ReferralHelper.getReferralCode();
        if (existingCode == null || existingCode.isEmpty) {
          await ReferralHelper.saveReferralCode(referralCodeFromUrl,
              source: 'deep_link');
          log('Referral code saved from deep link: $referralCodeFromUrl');
        }

        // Clear the temporary storage
        await prefs.remove(_referralCodeFromUrlKey);
      }
    } catch (e) {
      log('Error checking referral code from URL: $e');
    }
  }

  /// Extract referral code from URL
  static String? _extractReferralCodeFromUrl(String url) {
    try {
      // NEW: https://bestmart.in/referral?code=CODE
      log('Extracting referral code from URL: $url');
      final uri = Uri.parse(url);
      // Check for new format: https://bestmart.in/referral?code=CODE
      if (uri.host == 'bestmart.in' &&
          uri.pathSegments.isNotEmpty &&
          uri.pathSegments.first == 'referral' &&
          uri.queryParameters.containsKey('code')) {
        final referralCode = uri.queryParameters['code'];
        if (referralCode != null && referralCode.isNotEmpty) {
          log('Found referral code in new format: $referralCode');
          return referralCode;
        }
      }
      log('No valid referral code found in URL: $url');
      return null;
    } catch (e) {
      log('Error extracting referral code from URL: $e');
      return null;
    }
  }

  /// Save install referrer data for analytics and debugging
  static Future<void> _saveInstallReferrerData(dynamic referrerDetails) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final referrerData = {
        'installReferrer': referrerDetails.installReferrer,
        'clickTimestamp': referrerDetails.clickTimestamp,
        'installTimestamp': referrerDetails.installTimestamp,
        'installBeginTimestamp': referrerDetails.installBeginTimestamp,
        'referrerClickTimestamp': referrerDetails.referrerClickTimestamp,
        'installBeginTimestampServer':
            referrerDetails.installBeginTimestampServer,
        'installReferrerServer': referrerDetails.installReferrerServer,
        'installVersion': referrerDetails.installVersion,
        'googlePlayInstantParam': referrerDetails.googlePlayInstantParam,
        'playStoreIntentTimestamp': referrerDetails.playStoreIntentTimestamp,
        'playStoreIntentReferrer': referrerDetails.playStoreIntentReferrer,
      };

      await prefs.setString(_installReferrerKey, referrerData.toString());
      log('Install referrer data saved successfully');
    } catch (e) {
      log('Error saving install referrer data: $e');
    }
  }

  /// Handle referral code from deep link or URL
  static Future<void> handleReferralCodeFromUrl(String url) async {
    try {
      String? referralCode = _extractReferralCodeFromUrl(url);

      if (referralCode != null && referralCode.isNotEmpty) {
        log('Referral code extracted from URL: $referralCode');

        // Check if we already have a referral code saved
        final existingCode = await ReferralHelper.getReferralCode();
        final isUsed = await ReferralHelper.isReferralCodeUsed();

        // Only save if no referral code exists or if the existing one is already used
        if (existingCode == null || existingCode.isEmpty || isUsed) {
          await ReferralHelper.saveReferralCode(referralCode,
              source: 'deep_link');
          log('Referral code saved directly from URL: $referralCode');
        } else {
          log('Referral code already exists and not used, keeping existing: $existingCode');
        }

        // Also save temporarily for backup
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_referralCodeFromUrlKey, referralCode);
        log('Referral code from URL saved temporarily as backup: $referralCode');
      }
    } catch (e) {
      log('Error handling referral code from URL: $e');
    }
  }

  /// Get install referrer data
  static Future<Map<String, dynamic>?> getInstallReferrerData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final referrerDataString = prefs.getString(_installReferrerKey);

      if (referrerDataString != null) {
        // Parse the stored data (simplified parsing)
        return {
          'referrerData': referrerDataString,
          'timestamp': DateTime.now().toIso8601String(),
        };
      }

      return null;
    } catch (e) {
      log('Error getting install referrer data: $e');
      return null;
    }
  }

  /// Generate referral URL with user's referral code
  static String generateReferralUrl(String userReferralCode,
      {String? baseUrl}) {
    final base =
        baseUrl ?? 'https://bestmart.in'; // Updated to use bestmart.in domain
    return '$base/referral?code=$userReferralCode';
  }

  /// Generate referral URL for sharing (Play Store link format)
  static String generateShareableReferralUrl(String userReferralCode,
      {String? baseUrl}) {
    final base =
        baseUrl ?? 'https://bestmart.in'; // Updated to use bestmart.in domain
    
    return '$base/api/s/$userReferralCode';
  }

  /// Track referral link click by calling the shareReferral API with IPv6 address
  static Future<void> trackReferralLinkClick(String referralCode,
      {String? baseUrl}) async {
    try {
      final base = baseUrl ?? 'https://bestmart.in';
      
      // Get IPv6 address
      String ipAddress = await _getIpv6Address();
      
      // Build URL with referral code and IP address using new format
      final uri = Uri.parse('$base/api/s/$referralCode').replace(queryParameters: {
        'ip_address': ipAddress,
      });
      
      log('Tracking referral link click: $uri');
      
      // Make GET request to track the referral link click
      final response = await http.get(uri).timeout(Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        log('Referral link click tracked successfully: ${response.body}');
      } else {
        log('Failed to track referral link click: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      log('Error tracking referral link click: $e');
    }
  }

  /// Get IPv6 address dynamically
  static Future<String> _getIpv6Address() async {
    try {
      // Try to get IPv6 address from api6.ipify.org (IPv6 specific endpoint)
      final response = await http.get(Uri.parse('https://api6.ipify.org?format=json'))
          .timeout(Duration(seconds: 5));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        String ip = data['ip'] ?? '';
        // Verify it's an IPv6 address (contains colons)
        if (ip.contains(':')) {
          return ip;
        }
      }
      
      // Fallback: Try api64.ipify.org which prefers IPv6
      final fallbackResponse = await http.get(Uri.parse('https://api64.ipify.org?format=json'))
          .timeout(Duration(seconds: 5));
      if (fallbackResponse.statusCode == 200) {
        final data = jsonDecode(fallbackResponse.body);
        String ip = data['ip'] ?? '';
        // Verify it's an IPv6 address (contains colons)
        if (ip.contains(':')) {
          return ip;
        }
      }
      
      // If no IPv6 found, try icanhazip.com
      final icanhazipResponse = await http.get(Uri.parse('https://icanhazip.com'))
          .timeout(Duration(seconds: 5));
      if (icanhazipResponse.statusCode == 200) {
        String ip = icanhazipResponse.body.trim();
        if (ip.contains(':')) {
          return ip;
        }
      }
    } catch (e) {
      log('Error getting IPv6 address: $e');
    }
    return '';
  }
  

  /// Get referral code for registration
  static Future<String?> getReferralCodeForRegistration() async {
    try {
      final referralInfo = await ReferralHelper.getReferralCodeInfo();

      // Only return referral code if it hasn't been used yet
      if (referralInfo['code'] != null && referralInfo['used'] == false) {
        return referralInfo['code'];
      }

      return null;
    } catch (e) {
      log('Error getting referral code for registration: $e');
      return null;
    }
  }

  /// Mark referral code as used after successful registration
  static Future<void> markReferralCodeAsUsed() async {
    try {
      await ReferralHelper.markReferralCodeAsUsed();
      log('Referral code marked as used');
    } catch (e) {
      log('Error marking referral code as used: $e');
    }
  }

  /// Force check for referral codes from URLs (useful when app becomes active)
  static Future<void> forceCheckReferralCodeFromUrl() async {
    try {
      await _checkReferralCodeFromUrl();
      log('Force check for referral code from URL completed');
    } catch (e) {
      log('Error in force check for referral code from URL: $e');
    }
  }

  /// Force check for install referrer data (useful when app becomes active)
  static Future<void> forceCheckInstallReferrer() async {
    try {
      await _checkInstallReferrer();
      log('Force check for install referrer completed');
    } catch (e) {
      log('Error in force check for install referrer: $e');
    }
  }

  /// Force check for all referral sources (useful when app becomes active)
  static Future<void> forceCheckAllReferralSources() async {
    try {
      await _checkInstallReferrer();
      await _checkReferralCodeFromUrl();
      log('Force check for all referral sources completed');
    } catch (e) {
      log('Error in force check for all referral sources: $e');
    }
  }

  /// Clear all referral data
  static Future<void> clearAllReferralData() async {
    try {
      await ReferralHelper.clearReferralCode();

      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_installReferrerKey);
      await prefs.remove(_referralCodeFromUrlKey);

      log('All referral data cleared');
    } catch (e) {
      log('Error clearing referral data: $e');
    }
  }

  /// Create ReferralData object from install referrer
  static ReferralData createReferralDataFromInstallReferrer(
    String referralCode,
    dynamic referrerDetails,
  ) {
    return ReferralData(
      referralCode: referralCode,
      source: 'install_referrer',
      isUsed: false,
      timestamp: DateTime.now(),
      installReferrer: referrerDetails.toString(),
      clickTimestamp: null, // Will be populated if available
      installBeginTimestamp: null, // Will be populated if available
      installVersion: null, // Will be populated if available
    );
  }

  /// Create ReferralData object from deep link
  static ReferralData createReferralDataFromDeepLink(String referralCode) {
    return ReferralData(
      referralCode: referralCode,
      source: 'deep_link',
      isUsed: false,
      timestamp: DateTime.now(),
    );
  }

  /// Save ReferralData object to SharedPreferences
  static Future<void> saveReferralData(ReferralData referralData) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = referralData.toJson().toString();
      await prefs.setString(
          'referral_data_${referralData.referralCode}', jsonString);
      log('ReferralData saved: ${referralData.referralCode}');
    } catch (e) {
      log('Error saving ReferralData: $e');
    }
  }

  /// Load ReferralData object from SharedPreferences
  static Future<ReferralData?> loadReferralData(String referralCode) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString('referral_data_$referralCode');
      if (jsonString != null) {
        // Parse the JSON string back to ReferralData
        // Note: This is a simplified approach. In production, you might want to use proper JSON parsing
        log('ReferralData loaded: $referralCode');
        return null; // Placeholder - implement proper JSON parsing
      }
      return null;
    } catch (e) {
      log('Error loading ReferralData: $e');
      return null;
    }
  }
}

class ReferralHelper {
  static const String _referralCodeKey = 'referral_code';
  static const String _referralCodeUsedKey = 'referral_code_used';
  static const String _referralCodeSourceKey = 'referral_code_source';

  /// Get the saved referral code
  static Future<String?> getReferralCode() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      return prefs.getString(_referralCodeKey);
    } catch (e) {
      print('Error getting referral code: $e');
      return null;
    }
  }

  /// Check if referral code has been used
  static Future<bool> isReferralCodeUsed() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_referralCodeUsedKey) ?? false;
    } catch (e) {
      print('Error checking referral code usage: $e');
      return false;
    }
  }

  /// Get the source of the referral code
  static Future<String?> getReferralCodeSource() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      return prefs.getString(_referralCodeSourceKey);
    } catch (e) {
      print('Error getting referral code source: $e');
      return null;
    }
  }

  /// Save a referral code
  static Future<bool> saveReferralCode(String code,
      {String source = 'manual'}) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(_referralCodeKey, code);
      await prefs.setBool(_referralCodeUsedKey, false);
      await prefs.setString(_referralCodeSourceKey, source);
      print('Referral code saved: $code from $source');
      return true;
    } catch (e) {
      print('Error saving referral code: $e');
      return false;
    }
  }

  /// Mark referral code as used
  static Future<bool> markReferralCodeAsUsed() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_referralCodeUsedKey, true);
      print('Referral code marked as used');
      return true;
    } catch (e) {
      print('Error marking referral code as used: $e');
      return false;
    }
  }

  /// Clear referral code data
  static Future<bool> clearReferralCode() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.remove(_referralCodeKey);
      await prefs.remove(_referralCodeUsedKey);
      await prefs.remove(_referralCodeSourceKey);
      print('Referral code data cleared');
      return true;
    } catch (e) {
      print('Error clearing referral code: $e');
      return false;
    }
  }

  /// Get referral code info for display
  static Future<Map<String, dynamic>> getReferralCodeInfo() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      return {
        'code': prefs.getString(_referralCodeKey),
        'used': prefs.getBool(_referralCodeUsedKey) ?? false,
        'source': prefs.getString(_referralCodeSourceKey),
      };
    } catch (e) {
      print('Error getting referral code info: $e');
      return {
        'code': null,
        'used': false,
        'source': null,
      };
    }
  }
}
