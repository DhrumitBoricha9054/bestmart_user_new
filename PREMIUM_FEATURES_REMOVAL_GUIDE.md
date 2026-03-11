# Premium Features Removal Guide

આ guide માં તમે જે premium features remove કરી શકો છો તેની સંપૂર્ણ યાદી છે. આ features remove કર્યા પછી basic e-commerce functionality કામ કરશે.

## Premium Features જે Remove કરી શકાય:

### 1. **Referral System (Refer & Earn)**
- **Files to Remove:**
  - `lib/screens/referrals_contact_no_view.dart`
  - `lib/services/referral_service.dart`
  - `lib/repositories/referral_repositories.dart`
  - `lib/data_model/referral_data_model.dart`
  - `lib/data_model/referral_data_model.g.dart`
  - `lib/data_model/referra_trans_list_master.dart`

- **Code to Comment/Remove:**
  - `lib/main.dart` - Line 12: `import 'services/referral_service.dart';`
  - `lib/main.dart` - Line 66: `await ReferralService.initialize();`
  - `lib/screens/home.dart` - Line 23: `import 'referrals_contact_no_view.dart';`
  - `lib/screens/home.dart` - Line 37: `import '../services/referral_service.dart';`
  - `lib/screens/home.dart` - Line 71: `{"id": "00000", "name": "Refer & Earn", "img": "assets/Refer.png"},`
  - `lib/screens/home.dart` - All referral code sharing functionality (lines 1800-2030)
  - `lib/screens/profile_edit.dart` - Referral code field

### 2. **Affiliate/Business Partner System**
- **Files to Remove:**
  - `lib/screens/become_affiliate_view.dart`
  - `lib/screens/affiliate_success_screen.dart`
  - `lib/screens/check_affialite_availibility.dart`
  - `lib/screens/commission_history.dart`
  - `lib/data_model/business_partner_master.dart`

- **Code to Comment/Remove:**
  - `lib/screens/profile.dart` - Line 15: `import 'check_affialite_availibility.dart';`
  - `lib/screens/profile.dart` - Lines 344-359: Affiliate/Business Partner menu item

### 3. **Wallet System**
- **Files to Remove:**
  - `lib/screens/wallet.dart`
  - `lib/screens/recharge_wallet.dart`
  - `lib/repositories/offline_wallet_recharge_repository.dart`
  - `lib/screens/all_transaction_list_view.dart`
  - `lib/repositories/transaction_repositories.dart`
  - `lib/data_model/transaction_master.dart`

- **Code to Comment/Remove:**
  - `lib/ui_sections/drawer.dart` - Lines 177-197: Wallet menu item
  - `lib/screens/profile.dart` - Line 29: `import 'wallet.dart';`
  - `lib/screens/checkout.dart` - Wallet payment option

### 4. **Club Points System**
- **Files to Remove:**
  - `lib/screens/club_point.dart`

- **Code to Comment/Remove:**
  - `lib/screens/profile.dart` - Line 17: `import 'club_point.dart';`
  - `lib/screens/profile.dart` - Lines 669-680: Club points menu item
  - `lib/screens/product_details.dart` - Club points display

### 5. **Digital Products**
- **Files to Remove:**
  - `lib/screens/digital_product/` (entire folder)
  - `lib/screens/digital_product/digital_products.dart`
  - `lib/screens/digital_product/digital_product_details.dart`
  - `lib/screens/digital_product/purchased_digital_produts.dart`

- **Code to Comment/Remove:**
  - `lib/screens/profile.dart` - Line 18: `import 'digital_product/digital_products.dart';`
  - `lib/screens/profile.dart` - Line 19: `import 'digital_product/purchased_digital_produts.dart';`
  - `lib/screens/profile.dart` - Lines 375-381: Digital products menu item
  - `lib/screens/profile.dart` - Lines 733-743: Purchased digital products menu item

### 6. **Classified Ads**
- **Files to Remove:**
  - `lib/screens/classified_ads/` (entire folder)
  - `lib/screens/classified_ads/classified_ads.dart`
  - `lib/screens/classified_ads/classified_product_details.dart`

- **Code to Comment/Remove:**
  - `lib/screens/profile.dart` - Line 16: `import 'classified_ads/classified_ads.dart';`
  - `lib/screens/profile.dart` - Lines 386-401: Classified ads menu item

### 7. **Auction Products**
- **Files to Remove:**
  - `lib/screens/auction_products.dart`

- **Code to Comment/Remove:**
  - `lib/screens/profile.dart` - Lines 707-719: Auction menu item (already commented)

### 8. **Packages System**
- **Files to Remove:**
  - `lib/screens/package/` (entire folder)
  - `lib/screens/package/packages.dart`
  - `lib/data_model/customer_package_response.dart`
  - `lib/repositories/customer_package_repository.dart`

- **Code to Comment/Remove:**
  - `lib/screens/profile.dart` - Line 7: `import 'customer_package_response.dart';`
  - `lib/screens/profile.dart` - Line 24: `import 'package/packages.dart';`
  - `lib/screens/profile.dart` - Line 39: `import '../repositories/customer_package_repository.dart';`
  - `lib/screens/profile.dart` - Package related code (lines 61-63, 71, etc.)
  - `lib/screens/checkout.dart` - Buy package option

### 9. **YouTube Shorts**
- **Files to Remove:**
  - `lib/widgets/youtube_shorts_card.dart`
  - `lib/screens/video_description_screen.dart`

- **Code to Comment/Remove:**
  - `lib/screens/home.dart` - YouTube Shorts widget usage
  - `lib/fresh_page.dart` - YouTube Shorts related code

### 10. **Chat/Messaging System (Conversation System)**
- **Files to Remove:**
  - `lib/screens/chat.dart`
  - `lib/screens/chat_view.dart`
  - `lib/screens/chat_user_list.dart`
  - `lib/screens/messenger_list.dart`
  - `lib/screens/contact_list_view.dart`
  - `lib/screens/firebase_constant.dart`
  - `lib/repositories/chat_repository.dart`
  - `lib/providers/chat_provider.dart`

- **Code to Comment/Remove:**
  - `lib/screens/main.dart` - Line 9: `import 'chat_user_list.dart';`
  - `lib/screens/main.dart` - Line 76: `ChatUserList(),` (from _children array)
  - `lib/screens/main.dart` - Lines 305-369: Chat bottom navigation item
  - `lib/screens/main.dart` - Lines 400-416: Chat notification handling
  - `lib/ui_sections/drawer.dart` - Lines 156-176: Messages menu item
  - `lib/screens/profile.dart` - Line 14: `import 'chat_user_list.dart';`
  - `lib/screens/profile.dart` - Lines 694-706: Messages menu item

### 11. **Become Seller Feature**
- **Files to Remove:**
  - `lib/screens/become_seller.dart`
  - `lib/screens/become_seller_address.dart`
  - `lib/screens/new_seller_details/` (entire folder)
  - `lib/screens/seller_card.dart`
  - `lib/screens/seller_details.dart`
  - `lib/screens/seller_products.dart`
  - `lib/screens/seller_product_details.dart`
  - `lib/screens/send_inquiry_shop.dart`

- **Code to Comment/Remove:**
  - `lib/screens/main.dart` - Line 8: `import 'become_seller.dart';`
  - `lib/screens/main.dart` - Line 75: `BecomeSeller(),` (from _children array)
  - `lib/screens/main.dart` - Lines 256-304: Become Seller bottom navigation item
  - `lib/screens/main.dart` - Lines 181-197: Seller app opening logic

## Implementation Steps:

### Step 1: Backup કરો
પહેલા પૂરો code backup કરી લો.

### Step 2: Files Delete કરો
ઉપરની યાદી મુજબ files delete કરો.

### Step 3: Code Comment કરો
ઉપરની યાદી મુજબ imports અને code sections comment કરો.

### Step 4: Navigation Fix કરો
- `lib/screens/main.dart` માં bottom navigation bar માંથી Chat અને Become Seller tabs remove કરો
- `_children` array માંથી corresponding widgets remove કરો

### Step 5: Profile Screen Clean કરો
- `lib/screens/profile.dart` માંથી premium features ના menu items remove કરો

### Step 6: Home Screen Clean કરો
- `lib/screens/home.dart` માંથી "Refer & Earn" card remove કરો
- Referral sharing functionality remove કરો

### Step 7: Test કરો
- App run કરીને basic functionality check કરો
- Login, Product browsing, Cart, Checkout, Orders - આ બધું કામ કરે છે કે નહીં check કરો

## Important Notes:

⚠️ **Warning:** આ changes કર્યા પછી:
1. App compile થશે પણ કેટલાક features missing હશે
2. Backend API calls fail થઈ શકે છે જો backend માં આ features enable હોય
3. Navigation errors આવી શકે છે જો કોઈ screen missing હોય

✅ **Safe to Keep (Basic E-commerce Features):**
- Product browsing
- Category listing
- Product details
- Cart
- Checkout
- Orders
- Wishlist
- User profile (basic)
- Address management
- Payment gateways (basic)
- Search & Filter

## Alternative Approach:

જો તમે files delete કરવાને બદલે code comment કરવા prefer કરો છો, તો:
1. Files ને delete ન કરો
2. માત્ર navigation અને UI માંથી access remove કરો
3. આ રીતે જો client payment કરે તો easily enable કરી શકાય

---

**Created for:** BestMart E-commerce App
**Purpose:** Create limited version for client who hasn't paid full amount
