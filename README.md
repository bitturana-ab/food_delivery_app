# Food Delivery App — Flutter + Node.js

A complete, production-ready food delivery mobile app built with Flutter (Dart) and Node.js backend. Inspired by Swiggy/Zomato, matching the provided UI design pixel-perfectly.

---

## App Screens

| Screen | Description |
|--------|-------------|
| **Splash** | Red gradient with animated logo |
| **Login / Signup** | JWT authentication |
| **Home** | Search, categories, offers, restaurant list, bottom nav |
| **Restaurant Details** | Menu with Veg/Non-Veg toggle, add to cart |
| **Cart** | Item management, order summary, checkout |
| **Order Tracking** | Live map, animated rider, step tracker |
| **Wishlist** | Save/unsave restaurants |
| **Profile** | User info, order history, logout |

---

## Project Structure

```
food_delivery_app/
├── lib/
│   ├── main.dart                          # App entry point
│   ├── core/
│   │   ├── constants/
│   │   │   └── app_constants.dart         # API URLs, keys, strings
│   │   ├── theme/
│   │   │   └── app_theme.dart             # Colors, text styles, theme
│   │   ├── network/
│   │   │   └── api_service.dart           # Dio HTTP client
│   │   ├── data/
│   │   │   └── models/
│   │   │       ├── restaurant_model.dart
│   │   │       ├── menu_item_model.dart
│   │   │       └── offer_model.dart       # Also: CartItem, Order, User models
│   │   └── utils/
│   │       ├── app_router.dart            # go_router navigation
│   │       └── mock_data.dart             # Offline/demo data
│   └── presentation/
│       ├── providers/
│       │   ├── auth_provider.dart         # Login, signup, JWT
│       │   ├── restaurant_provider.dart   # Restaurants, menu, search
│       │   ├── cart_provider.dart         # Cart state management
│       │   └── wishlist_provider.dart     # Wishlist with persistence
│       ├── screens/
│       │   ├── splash/splash_screen.dart
│       │   ├── auth/
│       │   │   ├── login_screen.dart
│       │   │   └── signup_screen.dart
│       │   ├── home/home_screen.dart
│       │   ├── restaurant/restaurant_details_screen.dart
│       │   ├── cart/cart_screen.dart
│       │   ├── tracking/order_tracking_screen.dart
│       │   └── wishlist/wishlist_screen.dart
│       └── widgets/
│           ├── restaurant_card.dart
│           ├── offer_banner.dart
│           └── shimmer_loader.dart
├── backend/
│   ├── server.js                          # Express + MongoDB backend
│   ├── package.json
│   └── .env.example
├── pubspec.yaml
└── README.md
```

---

## Flutter App Setup

### Prerequisites
- Flutter SDK **3.16+** (stable)
- Dart **3.0+**
- Android Studio / VS Code
- Android SDK (for Android) or Xcode (for iOS)

### 1. Install Dependencies

```bash
cd food_delivery_app
flutter pub get
```

### 2. Add Fonts (Required)

Download Poppins from Google Fonts and place in `assets/fonts/`:
```
assets/fonts/Poppins-Regular.ttf
assets/fonts/Poppins-Medium.ttf
assets/fonts/Poppins-SemiBold.ttf
assets/fonts/Poppins-Bold.ttf
```

Or run this script to download automatically:
```bash
mkdir -p assets/fonts
curl -L "https://fonts.google.com/download?family=Poppins" -o poppins.zip
unzip poppins.zip -d assets/fonts/
```

### 3. Create Asset Placeholder

```bash
mkdir -p assets/images
# Add any placeholder images here
```

### 4. Configure API URL

Edit `lib/core/constants/app_constants.dart`:
```dart
static const String baseUrl = 'http://YOUR_BACKEND_IP:3000/api';
// For Android emulator: 'http://10.0.2.2:3000/api'
// For iOS simulator:    'http://localhost:3000/api'
// For real device:      'http://YOUR_COMPUTER_IP:3000/api'
```

### 5. (Optional) Configure Google Maps

1. Get a Google Maps API key from [Google Cloud Console](https://console.cloud.google.com)
2. Enable Maps SDK for Android and iOS
3. Update `android_manifest.xml`:
   ```xml
   <meta-data
     android:name="com.google.android.geo.API_KEY"
     android:value="YOUR_ACTUAL_KEY"/>
   ```
4. For iOS, add to `ios/Runner/AppDelegate.swift`:
   ```swift
   GMSServices.provideAPIKey("YOUR_ACTUAL_KEY")
   ```

### 6. Run the App

```bash
# Check connected devices
flutter devices

# Run on Android
flutter run

# Run on specific device
flutter run -d <device_id>

# Build APK
flutter build apk --release

# Build iOS
flutter build ios --release
```

---

## Backend Setup (Node.js)

### Prerequisites
- Node.js **18+**
- MongoDB (local or [Atlas](https://www.mongodb.com/atlas))

### 1. Install Dependencies

```bash
cd backend
npm install
```

### 2. Configure Environment

```bash
cp .env.example .env
```

Edit `.env`:
```env
PORT=3000
MONGODB_URI=mongodb://localhost:27017/food_delivery
JWT_SECRET=your_very_secure_secret_key_here
```

### 3. Seed Database

```bash
# Start server first
npm run dev

# In another terminal, seed sample data
curl -X POST http://localhost:3000/api/seed
```

### 4. Start Backend

```bash
# Development (with auto-restart)
npm run dev

# Production
npm start
```

---

## API Endpoints

| Method | Endpoint | Auth | Description |
|--------|----------|------|-------------|
| POST | `/api/signup` | Register new user |
| POST | `/api/login` | Login, get JWT |
| GET | `/api/restaurants` | List restaurants (+ search, filter) |
| GET | `/api/restaurants/:id` | Restaurant details |
| GET | `/api/menu/:restaurantId` | Restaurant menu |
| GET | `/api/cart` | Get user's cart |
| POST | `/api/cart` | Update cart |
| DELETE | `/api/cart` | Clear cart |
| POST | `/api/order` | Place order |
| GET | `/api/order-status` | Latest order status |
| GET | `/api/orders` | Order history |

---

## Architecture

### Flutter (Clean Architecture)

```
Presentation Layer  →  Provider (State Management)
                    →  Screens + Widgets

Domain Layer        →  Use Cases (business logic)

Data Layer          →  Repositories
                    →  API Service (Dio)
                    →  Local Storage (shared_preferences)
```

### State Management (Provider)

| Provider | Manages |
|----------|---------|
| `AuthProvider` | JWT, user session, login/signup |
| `RestaurantProvider` | Restaurant list, menu, search, filter |
| `CartProvider` | Cart items, quantities, totals |
| `WishlistProvider` | Saved restaurants (persisted locally) |

---

## 🎨 Design System

### Colors
```dart
Primary:     #E53935 (Red)
Secondary:   #4CAF50 (Green)
Accent:      #FF9800 (Orange)
Background:  #F8F8F8
Surface:     #FFFFFF
Text:        #1A1A1A / #757575
```

### Typography
- **Font**: Poppins (400, 500, 600, 700)
- **Heading**: 28px Bold
- **Subtitle**: 16px SemiBold
- **Body**: 14px Regular
- **Caption**: 12px Regular

---

## Key Features

### Implemented
- [x] Splash screen with animations
- [x] JWT-based authentication (login + signup)
- [x] Home with search, categories, offers
- [x] Restaurant list with shimmer loading
- [x] Restaurant details with Veg/Non-Veg toggle
- [x] Add/remove from cart with quantity controls
- [x] Cart bar (sticky bottom in restaurant screen)
- [x] Cart screen with order summary
- [x] Order placement with delivery address
- [x] Order tracking with animated steps + map
- [x] Wishlist with heart toggle + local persistence
- [x] Bottom navigation bar (5 tabs)
- [x] Offline/demo mode (mock data fallback)
- [x] Error handling + loading states
- [x] Smooth page transitions
- [x] Responsive design

### Optional (requires additional config)
- [ ] Google Maps live tracking (needs API key)
- [ ] Firebase push notifications
- [ ] Google/Apple social login
- [ ] Payment gateway (Stripe/Razorpay)

---

## Dependencies

```yaml
# State Management
provider: ^6.1.1

# Navigation
go_router: ^13.0.0

# HTTP
dio: ^5.4.0

# Storage
shared_preferences: ^2.2.2
flutter_secure_storage: ^9.0.0

# UI
cached_network_image: ^3.3.1
shimmer: ^3.0.0
flutter_rating_bar: ^4.0.1
smooth_page_indicator: ^1.1.0

# Maps
google_maps_flutter: ^2.5.3

# Utils
lottie: ^3.0.0
intl: ^0.19.0
uuid: ^4.3.3
```

---

## Troubleshooting

### "No fonts found" error
Make sure Poppins font files are in `assets/fonts/` and listed in `pubspec.yaml`.

### Network error on emulator
Use `http://10.0.2.2:3000` instead of `localhost` for Android emulator.

### Build failed - Kotlin version
Update `android/build.gradle`:
```groovy
ext.kotlin_version = '1.9.0'
```

### Google Maps blank screen
Ensure your Maps API key is correct and Maps SDK is enabled in Google Cloud Console.

---

## License

MIT License — free to use and modify for personal and commercial projects.

---

*Built with AB Team using Flutter & Node.js*
