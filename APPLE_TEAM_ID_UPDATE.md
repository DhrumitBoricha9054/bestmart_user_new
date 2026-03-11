# Apple Team ID Update Guide

## Current Issue
The `apple-app-site-association` file contains a placeholder `TEAM_ID` that needs to be replaced with your actual Apple Developer Team ID.

## How to Find Your Apple Team ID

### Method 1: From Apple Developer Account
1. Go to [Apple Developer Portal](https://developer.apple.com/account/)
2. Sign in with your Apple ID
3. Go to **Membership** section
4. Your Team ID is displayed under **Team ID**

### Method 2: From Xcode
1. Open your project in Xcode
2. Select your project in the navigator
3. Go to **Signing & Capabilities** tab
4. Your Team ID is shown in the **Team** dropdown

### Method 3: From App Store Connect
1. Go to [App Store Connect](https://appstoreconnect.apple.com/)
2. Select your app
3. Go to **App Information**
4. Your Team ID is shown in the **App Store Connect** section

## Update apple-app-site-association

Replace `TEAM_ID` in the `apple-app-site-association` file with your actual Team ID:

```json
{
  "applinks": {
    "details": [
      {
        "appIDs": [
          "YOUR_ACTUAL_TEAM_ID.in.co.bestone"
        ],
        "components": [
          {
            "/": "/referral/*",
            "comment": "Matches referral links like /referral/CODE123"
          },
          {
            "/": "/*",
            "comment": "Matches all other paths on bestmart.in"
          }
        ]
      }
    ]
  },
  "webcredentials": {
    "apps": [
      "YOUR_ACTUAL_TEAM_ID.in.co.bestone"
    ]
  }
}
```

## Deploy the Updated File

1. Upload the updated `apple-app-site-association` file to your web server
2. Ensure it's accessible at: `https://bestmart.in/.well-known/apple-app-site-association`
3. The file must be served with `Content-Type: application/json` or `application/pkcs7-mime`
4. Test the URL in a browser to verify it's accessible

## Verify the Setup

Test your Universal Links after updating:

```bash
# Test the apple-app-site-association file
curl https://bestmart.in/.well-known/apple-app-site-association

# Test Universal Links (iOS Simulator)
xcrun simctl openurl booted "https://bestmart.in/referral/TEST123"
```

## Important Notes

- **No File Extension**: The file must be named `apple-app-site-association` (no .json extension)
- **HTTPS Required**: The file must be served over HTTPS
- **Content-Type**: Should be `application/json` or `application/pkcs7-mime`
- **Testing**: Test with a production build for accurate results
- **Verification**: Apple may take up to 24 hours to verify the association

## Current Team ID (Placeholder)
The current Team ID `TEAM_ID` is a placeholder and needs to be replaced with your actual Apple Developer Team ID (usually a 10-character alphanumeric string).

