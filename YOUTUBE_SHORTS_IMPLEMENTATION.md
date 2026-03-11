# YouTube Shorts Integration for Offer Zone

## Overview
This implementation adds YouTube Shorts video support to the Offer Zone feature, allowing sellers to add YouTube Shorts links along with descriptions to their offers.

## Changes Made

### 1. Data Models Updated
- **`lib/data_model/best_seller_master.dart`**: Added `youtubeShortsLink` and `youtubeShortsDescription` fields to `BestSellerDetails` class
- **`lib/data_model/best_seller_list_by_category_response.dart`**: Added `youtubeShortsLink` and `youtubeShortsDescription` fields to `BestSellerListByCategory` class

### 2. YouTube Shorts Widget Created
- **`lib/widgets/youtube_shorts_card.dart`**: New widget that displays YouTube Shorts videos with:
  - Video player using WebView
  - Like/Dislike buttons with counters
  - Comment button (placeholder for future implementation)
  - Share button
  - Description display

### 3. Offer Zone Updated
- **`lib/fresh_page.dart`**: Updated to display YouTube Shorts cards when a video link is available
  - Videos appear between the category header and offer text
  - Supports both main offer list and filtered category list

## Seller App Side Requirements

To complete the implementation, the seller application (`in.bestmart.seller`) needs to be updated to allow sellers to add YouTube Shorts links and descriptions when creating/editing offers.

### Required Fields to Add:
1. **YouTube Shorts Link** (`youtubeShortsLink`)
   - Text input field for YouTube Shorts URL
   - Should accept formats like:
     - `https://www.youtube.com/shorts/VIDEO_ID`
     - `https://youtu.be/VIDEO_ID`
     - `https://www.youtube.com/watch?v=VIDEO_ID`

2. **YouTube Shorts Description** (`youtubeShortsDescription`)
   - Text area for video description
   - Optional field

### API Endpoint Updates:
The backend API endpoints that handle offer creation/updates need to accept these new fields:
- `youtubeShortsLink` (string, optional)
- `youtubeShortsDescription` (string, optional)

### Database Updates:
The database schema needs to include these fields in the offers/seller table:
- `youtube_shorts_link` (VARCHAR/TEXT, nullable)
- `youtube_shorts_description` (TEXT, nullable)

## Features Implemented

### Video Display
- YouTube Shorts videos are embedded using WebView
- Videos are displayed in a card format with rounded corners
- Loading indicator shown while video loads

### Interaction Features
- **Like Button**: Toggle like with counter
- **Dislike Button**: Toggle dislike with counter (mutually exclusive with like)
- **Comment Button**: Placeholder for future comment system
- **Share Button**: Shares offer details along with video link

### UI/UX
- Modern card-based design matching the existing Offer Zone style
- Responsive layout
- Video player controls provided by YouTube embed
- Description text with ellipsis for long descriptions

## Testing Checklist

- [ ] Verify YouTube Shorts links are displayed correctly
- [ ] Test Like/Dislike functionality
- [ ] Test Share functionality
- [ ] Verify description display
- [ ] Test with different YouTube URL formats
- [ ] Test with offers that don't have videos (should show regular offer card)
- [ ] Verify video loading and playback

## Notes

- The video player uses YouTube's embed API which requires internet connectivity
- Like/Dislike counts are currently stored locally (not persisted to backend)
- Comment functionality is a placeholder and needs backend integration
- The implementation supports various YouTube URL formats and converts them to embed URLs automatically

