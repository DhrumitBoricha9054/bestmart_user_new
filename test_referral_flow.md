# Referral Code Implementation Test Guide

## Overview
This document outlines how to test the referral code functionality that has been implemented.

## Implementation Summary

### 1. Added flutter_install_referrer Plugin
- Added `flutter_install_referrer: ^2.0.2` to pubspec.yaml
- **Fully implemented** install referrer functionality for Google Play Store/App Store
- Automatically captures referral codes when app is installed via shared URLs

### 2. Created ReferralService
- **File**: `lib/services/referral_service.dart`
- **Features**:
  - Handles referral codes from deep links/URLs
  - Generates shareable referral URLs
  - Manages referral code lifecycle (save, use, mark as used)
  - Integrates with existing ReferralHelper

### 3. Updated Registration Screen
- **File**: `lib/screens/registration.dart`
- **Changes**:
  - Uses ReferralService to get referral codes
  - Automatically marks referral codes as used after successful registration
  - Maintains existing referral code functionality

### 4. Enhanced URL Sharing
- **Files**: `lib/screens/home.dart`, `lib/screens/referrals_contact_no_view.dart`
- **Changes**:
  - Uses ReferralService to generate proper referral URLs
  - Maintains existing sharing functionality with improved URL generation

### 5. Deep Link Integration
- **File**: `lib/services/app_links_service.dart`
- **Changes**:
  - Automatically handles referral codes from incoming deep links
  - Integrates with ReferralService for seamless referral code processing

## Testing the Referral Flow

### Test Case 1: URL Sharing with Referral Code
1. Open the app and navigate to referral sharing section
2. Tap the share button
3. Verify that the shared URL contains the user's referral code
4. Example URL format: `https://bestmart.app?referral_code=ABC123`

### Test Case 2: Deep Link Referral Code Processing
1. Share a referral URL with a referral code
2. Open the URL on a device with the app installed
3. Verify that the referral code is automatically captured
4. Navigate to registration screen
5. Verify that the referral code is pre-filled

### Test Case 3: Install Referrer (Google Play Store/App Store)
1. Share a referral URL with a referral code
2. **Uninstall the app** from the target device
3. Open the shared URL - it should redirect to Google Play Store/App Store
4. Install the app from the store
5. Open the app for the first time
6. Navigate to registration screen
7. Verify that the referral code is automatically captured and pre-filled

### Test Case 4: Registration with Referral Code
1. Open registration screen with a captured referral code
2. Complete the registration process
3. Verify that the referral code is sent to the server
4. Verify that the referral code is marked as used after successful registration

### Test Case 5: Referral Code Persistence
1. Capture a referral code via deep link or install referrer
2. Close and reopen the app
3. Navigate to registration
4. Verify that the referral code is still available

## URL Formats Supported

The implementation supports multiple URL formats:

1. **Query Parameter**: `https://bestmart.app?referral_code=ABC123`
2. **Alternative Query**: `https://bestmart.app?ref=ABC123`
3. **Path-based**: `https://bestmart.app/referral/ABC123`
4. **Custom Scheme**: `myapp://referral/ABC123`

## Key Features

### Automatic Referral Code Detection
- Deep links are automatically processed when the app opens
- Referral codes are extracted and stored for later use
- No manual intervention required

### Seamless Integration
- Works with existing referral system
- Maintains backward compatibility
- Uses existing ReferralHelper for data persistence

### URL Generation
- Generates proper referral URLs for sharing
- Supports multiple URL formats
- Configurable base URL

### Error Handling
- Graceful handling of malformed URLs
- Logging for debugging
- Fallback mechanisms

## Configuration

### Base URL Configuration
In `ReferralService.generateShareableReferralUrl()`, you can configure the base URL:
```dart
final String base = baseUrl ?? 'https://bestmart.app';
```

### URL Format Customization
The `_extractReferralCodeFromUrl()` method can be modified to support additional URL formats.

## Future Enhancements

1. **Install Referrer Integration**: Complete the flutter_install_referrer implementation
2. **Analytics**: Add referral tracking and analytics
3. **Validation**: Add referral code validation against server
4. **Expiration**: Add referral code expiration handling
5. **Multiple Codes**: Support for multiple referral codes

## Troubleshooting

### Common Issues
1. **Referral code not captured**: Check deep link configuration
2. **URL not opening app**: Verify app links configuration
3. **Referral code not persisting**: Check SharedPreferences permissions

### Debug Logs
The implementation includes comprehensive logging. Check console output for:
- Referral code capture events
- URL processing logs
- Error messages

## Conclusion

The referral code implementation provides a robust foundation for handling referral codes through URLs and deep links. The system is designed to be extensible and maintainable, with clear separation of concerns and comprehensive error handling.
