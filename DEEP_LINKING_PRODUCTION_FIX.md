# Deep Linking Production Fix Guide

## Problem
Deep links work in debug mode but redirect to app stores in production instead of opening the app.

## Root Cause
Missing Digital Asset Links verification and improper fallback configuration.

## Solution Steps

### 1. Get Production SHA256 Fingerprint
1. Go to Google Play Console → Your App → Release → Setup → App Integrity
2. Copy the SHA-256 certificate fingerprint from "App signing key certificate"
3. Replace `YOUR_PRODUCTION_SHA256_FINGERPRINT_HERE` in `assetlinks.json`

### 2. Host Digital Asset Links Files
Upload the `assetlinks.json` file to your domain:
- `https://bestmart.in/.well-known/assetlinks.json`

### 3. Update App Store URLs
In `lib/utils/dynamic_link_view.dart`, replace:
- `[YOUR_APP_STORE_ID]` with your actual iOS App Store ID
- Update the Android Play Store URL if needed

### 4. Deploy Web Fallback
Upload `web_fallback.html` to your web server to handle users without the app.

### 5. Test the Implementation

#### Test Commands:
```bash
# Android
adb shell am start -W -a android.intent.action.VIEW -d "https://bestmart.in/referral/TEST123" in.co.bestone

# iOS
xcrun simctl openurl booted "https://bestmart.in/referral/TEST123"
```

#### Test URLs:
- `https://bestmart.in/referral/TEST123`
- `https://bestmart.in?referral=TEST123`

### 6. Verify Digital Asset Links
Test your assetlinks.json file:
- `https://bestmart.in/.well-known/assetlinks.json`

### 7. Firebase Console Updates
1. Go to Firebase Console → Dynamic Links
2. Ensure your domain `bestone.page.link` is properly configured
3. Update Android package name and iOS bundle ID if needed

## Expected Behavior After Fix

### With App Installed:
- Mobile: Opens app directly
- Desktop: Shows web fallback page

### Without App Installed:
- Mobile: Redirects to appropriate app store
- Desktop: Shows web fallback page

## Troubleshooting

### If links still redirect to store:
1. Verify assetlinks.json is accessible and valid
2. Check SHA256 fingerprint matches production app
3. Ensure intent filters match URL patterns
4. Test with different browsers and devices

### If app opens but referral code isn't processed:
1. Check deep link handling in splash_screen.dart
2. Verify URL parsing logic
3. Test with different URL formats

## Files Modified:
- `android/app/src/main/AndroidManifest.xml` - Updated intent filters
- `lib/utils/dynamic_link_view.dart` - Enhanced dynamic links
- `assetlinks.json` - Created for domain verification
- `web_fallback.html` - Created for web fallback
- `DEEP_LINKING_PRODUCTION_FIX.md` - This guide

## Next Steps:
1. Complete the SHA256 fingerprint update
2. Host the assetlinks.json files
3. Update app store URLs
4. Test thoroughly before releasing
5. Monitor deep link performance in production
