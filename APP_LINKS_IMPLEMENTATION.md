# App Links Implementation Guide

This document explains the implementation of the `app_links` package for handling deep links in the BestMart Flutter app.

## Overview

The app now uses the modern `app_links` package instead of the deprecated `uni_links` package for better deep link handling and reliability.

## What Was Implemented

### 1. Package Addition
- Added `app_links: ^6.1.1` to `pubspec.yaml`
- This replaces the deprecated `uni_links` package

### 2. New AppLinksService
- Created `lib/services/app_links_service.dart`
- Centralized deep link handling logic
- Better error handling and logging
- Support for multiple URL formats

### 3. Updated Android Configuration
- Enhanced `android/app/src/main/AndroidManifest.xml`
- Added additional intent filters for better URL pattern matching
- Maintained `android:autoVerify="true"` for App Links verification

### 4. Updated iOS Configuration
- Enhanced `ios/Runner/Info.plist`
- Added Associated Domains for Universal Links
- Added `com.apple.developer.associated-domains` with `applinks:bestmart.in`

### 5. Updated Splash Screen
- Modified `lib/screens/splash_screen.dart`
- Integrated AppLinksService for better link processing
- Improved referral code extraction logic

## Supported URL Formats

The implementation supports multiple URL formats:

### 1. Path-based URLs
```
https://bestmart.in/referral/CODE123
```

### 2. Query Parameter URLs
```
https://bestmart.in?referral=CODE123
https://bestmart.in?ref=CODE123
```

### 3. Custom Scheme URLs
```
myapp://referral/CODE123
```

## Key Features

### AppLinksService Features
- **Centralized Link Processing**: All deep link logic in one service
- **Multiple URL Format Support**: Handles various URL patterns
- **Better Error Handling**: Comprehensive error logging
- **Link Type Detection**: Identifies different types of links
- **Referral Code Extraction**: Robust code extraction from URLs

### Enhanced Link Processing
- **Automatic Initial Link Detection**: Handles app launch via deep link
- **Stream-based Link Listening**: Real-time link processing
- **Referral Code Validation**: Ensures codes are valid before saving
- **Source Tracking**: Tracks where referral codes came from

## Testing

### Test Script
Use the provided test script to verify deep link functionality:

```bash
./test_app_links.sh
```

### Manual Testing
Test these URLs on your device:

```bash
# Android
adb shell am start -W -a android.intent.action.VIEW -d "https://bestmart.in/referral/TEST123" in.co.bestone

# iOS
xcrun simctl openurl booted "https://bestmart.in/referral/TEST123"
```

### Expected Behavior
- **With App Installed**: Links should open the app directly
- **Without App Installed**: Links should redirect to app store
- **Referral Codes**: Should be extracted and saved automatically

## Troubleshooting

### If Links Still Redirect to Play Store

1. **Verify Digital Asset Links**:
   - Ensure `assetlinks.json` is hosted at `https://bestmart.in/.well-known/assetlinks.json`
   - Update SHA256 fingerprint with production certificate from Google Play Console

2. **Check App Installation**:
   - Test with production app from Play Store (not debug build)
   - Debug builds may not work with App Links verification

3. **Verify Intent Filters**:
   - Check Android manifest has correct intent filters
   - Ensure `android:autoVerify="true"` is set

### If Referral Codes Aren't Processed

1. **Check Logs**:
   ```bash
   adb logcat | grep -E "(AppLinksService|App link received|Referral code)"
   ```

2. **Verify URL Format**:
   - Ensure URLs match supported patterns
   - Check for typos in referral codes

3. **Test Different Browsers**:
   - Some browsers handle deep links differently
   - Try Chrome, Firefox, and Safari

## Production Deployment Checklist

### Before Release
- [ ] Update `assetlinks.json` with production SHA256 fingerprint
- [ ] Host `assetlinks.json` at `https://bestmart.in/.well-known/assetlinks.json`
- [ ] Deploy `web_fallback.html` to web server
- [ ] Test with production app build
- [ ] Verify all URL formats work correctly

### After Release
- [ ] Monitor deep link performance
- [ ] Check app store redirect rates
- [ ] Verify referral code processing
- [ ] Test on different devices and browsers

## Files Modified

### New Files
- `lib/services/app_links_service.dart` - App links service
- `test_app_links.sh` - Test script
- `APP_LINKS_IMPLEMENTATION.md` - This documentation

### Modified Files
- `pubspec.yaml` - Added app_links dependency
- `android/app/src/main/AndroidManifest.xml` - Enhanced intent filters
- `ios/Runner/Info.plist` - Added Associated Domains
- `lib/screens/splash_screen.dart` - Integrated AppLinksService
- `lib/utils/dynamic_link_view.dart` - Updated iOS App Store ID
- `web_fallback.html` - Updated iOS App Store ID

## Benefits of app_links

1. **Modern Package**: Replaces deprecated uni_links
2. **Better Reliability**: More stable deep link handling
3. **Enhanced Features**: Better error handling and logging
4. **Future-Proof**: Actively maintained package
5. **Cross-Platform**: Consistent behavior on Android and iOS

## Next Steps

1. **Test Thoroughly**: Use the test script and manual testing
2. **Deploy to Production**: Follow the deployment checklist
3. **Monitor Performance**: Track deep link success rates
4. **Gather Feedback**: Monitor user experience with deep links

## Support

If you encounter issues:
1. Check the logs using the provided commands
2. Verify all configuration files are correct
3. Test with different URL formats
4. Ensure production certificates are properly configured
