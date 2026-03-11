import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:active_ecommerce_flutter/my_theme.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class AppUpdateDialog extends StatefulWidget {
  final String? latestVersion;
  final String? currentVersion;
  final bool isForceUpdate;
  final String? updateMessage;

  const AppUpdateDialog({
    Key? key,
    this.latestVersion,
    this.currentVersion,
    this.isForceUpdate = false,
    this.updateMessage,
  }) : super(key: key);

  @override
  _AppUpdateDialogState createState() => _AppUpdateDialogState();
}

class _AppUpdateDialogState extends State<AppUpdateDialog> {
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _getCurrentVersion();
  }

  Future<void> _getCurrentVersion() async {
    if (widget.currentVersion == null) {
      try {
        await PackageInfo.fromPlatform();
        setState(() {
          // Update the current version if not provided
        });
      } catch (e) {
        print('Error getting package info: $e');
      }
    }
  }

  Future<void> _launchAppStore() async {
    setState(() {
      _isLoading = true;
    });

    try {
      String url;
      if (Platform.isAndroid) {
        // Replace with your actual Google Play Store URL
        url = 'https://play.google.com/store/apps/details?id=com.bestmart.app';
      } else if (Platform.isIOS) {
        // Replace with your actual App Store URL
        url = 'https://apps.apple.com/app/bestmart/id123456789';
      } else {
        throw Exception('Unsupported platform');
      }

      final Uri uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        throw Exception('Could not launch $url');
      }
    } catch (e) {
      print('Error launching app store: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Unable to open app store. Please update manually.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _onLater() {
    if (!widget.isForceUpdate) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => !widget.isForceUpdate,
      child: Platform.isIOS
          ? CupertinoAlertDialog(
              title: Row(
                children: [
                  Icon(
                    CupertinoIcons.arrow_clockwise_circle_fill,
                    color: MyTheme.accent_color,
                    size: 24,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Update Available',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 8),
                  Text(
                    widget.updateMessage ??
                        'A new version of the app is available. Please update to continue using the app.',
                    style: TextStyle(fontSize: 14),
                  ),
                  if (widget.latestVersion != null) ...[
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: MyTheme.accent_color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Current Version:',
                            style: TextStyle(
                                fontSize: 12, color: Colors.grey[600]),
                          ),
                          Text(
                            widget.currentVersion ?? 'Unknown',
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 4),
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: MyTheme.accent_color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Latest Version:',
                            style: TextStyle(
                                fontSize: 12, color: Colors.grey[600]),
                          ),
                          Text(
                            widget.latestVersion!,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: MyTheme.accent_color,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
              actions: [
                if (!widget.isForceUpdate)
                  CupertinoDialogAction(
                    child: Text('Later'),
                    onPressed: _onLater,
                  ),
                CupertinoDialogAction(
                  isDefaultAction: true,
                  child: _isLoading
                      ? CupertinoActivityIndicator()
                      : Text('Update'),
                  onPressed: _isLoading ? null : _launchAppStore,
                ),
              ],
            )
          : AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: Row(
                children: [
                  Icon(
                    Icons.system_update,
                    color: MyTheme.accent_color,
                    size: 28,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Update Available',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.updateMessage ??
                        'A new version of the app is available. Please update to continue using the app.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.4,
                    ),
                  ),
                  if (widget.latestVersion != null) ...[
                    SizedBox(height: 16),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: MyTheme.accent_color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: MyTheme.accent_color.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Current Version:',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                widget.currentVersion ?? 'Unknown',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Latest Version:',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[600],
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                widget.latestVersion!,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: MyTheme.accent_color,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
              actions: [
                if (!widget.isForceUpdate)
                  TextButton(
                    onPressed: _onLater,
                    child: Text(
                      'Later',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 16,
                      ),
                    ),
                  ),
                ElevatedButton(
                  onPressed: _isLoading ? null : _launchAppStore,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MyTheme.accent_color,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  child: _isLoading
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : Text(
                          'Update Now',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ],
            ),
    );
  }
}

class AppUpdateService {
  /// Compares two version strings (e.g., "4.1.29" vs "4.1.30")
  /// Returns: 1 if version1 > version2, -1 if version1 < version2, 0 if equal
  static int _compareVersions(String version1, String version2) {
    List<int> v1Parts = version1.split('.').map((e) => int.tryParse(e) ?? 0).toList();
    List<int> v2Parts = version2.split('.').map((e) => int.tryParse(e) ?? 0).toList();
    
    // Pad shorter version with zeros
    int maxLength = v1Parts.length > v2Parts.length ? v1Parts.length : v2Parts.length;
    while (v1Parts.length < maxLength) v1Parts.add(0);
    while (v2Parts.length < maxLength) v2Parts.add(0);
    
    for (int i = 0; i < maxLength; i++) {
      if (v1Parts[i] > v2Parts[i]) return 1;
      if (v1Parts[i] < v2Parts[i]) return -1;
    }
    return 0;
  }

  static Future<bool> checkForUpdate(BuildContext context) async {
    try {
      // Get current app version
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      String currentVersion = packageInfo.version;

      // Example API call to your server for version checking
      // Replace this with your actual API endpoint
      /*
      final response = await http.get(
        Uri.parse('https://your-api.com/check-update'),
        headers: {
          'Content-Type': 'application/json',
          'X-App-Version': currentVersion,
          'X-Platform': Platform.isAndroid ? 'android' : 'ios',
        },
      );
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        String latestVersion = data['latest_version'];
        bool isForceUpdate = data['force_update'] ?? false;
        String? updateMessage = data['update_message'];
        
        // Compare versions and show dialog if needed
        if (latestVersion != currentVersion) {
          await showDialog(
            context: context,
            barrierDismissible: !isForceUpdate,
            builder: (context) => AppUpdateDialog(
              latestVersion: latestVersion,
              currentVersion: currentVersion,
              isForceUpdate: isForceUpdate,
              updateMessage: updateMessage,
            ),
          );
          // Return false if force update (navigation should be blocked)
          return !isForceUpdate;
        }
      }
      */

      // For demonstration purposes, using mock data
      // Remove this section when implementing actual API calls
      String latestVersion = "4.1.30"; // TODO: Update this to match the version you upload to Play Store
      bool isForceUpdate = true; // Replace with actual API response - Force update enabled
      String? updateMessage =
          'A critical update is available. Please update to continue using the app.'; // Replace with actual API response

      // Compare versions using semantic versioning
      if (_compareVersions(latestVersion, currentVersion) > 0) {
        await showDialog(
          context: context,
          barrierDismissible: !isForceUpdate,
          builder: (context) => AppUpdateDialog(
            latestVersion: latestVersion,
            currentVersion: currentVersion,
            isForceUpdate: isForceUpdate,
            updateMessage: updateMessage,
          ),
        );
        // Return false if force update (navigation should be blocked)
        // Return true if optional update (user can dismiss and continue)
        return !isForceUpdate;
      }
      
      // No update required, navigation can proceed
      return true;
    } catch (e) {
      print('Error checking for updates: $e');
      // On error, allow navigation to proceed
      return true;
    }
  }
}
