// lib/core/constants/app_constants.dart

class AppConstants {
  // API Base URL - Replace with your actual backend URL
  static const String baseUrl = 'http://localhost:3000/api';

  // API Endpoints
  static const String signupEndpoint = '/signup';
  static const String loginEndpoint = '/login';
  static const String restaurantsEndpoint = '/restaurants';
  static const String menuEndpoint = '/menu';
  static const String cartEndpoint = '/cart';
  static const String orderEndpoint = '/order';
  static const String orderStatusEndpoint = '/order-status';

  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String wishlistKey = 'wishlist';

  // Google Maps API Key - Replace with yours
  static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_API_KEY';

  // App Info
  static const String appName = 'Food Delivery';
  static const double deliveryFee = 1.40;
  static const int tokenExpiryDays = 7;
}

class AppStrings {
  static const String searchHint = 'Search for restaurants...';
  static const String currentLocation = 'Current Location';
  static const String exclusiveOffers = 'Exclusive Offers';
  static const String veg = 'Veg';
  static const String nonVeg = 'Non-Veg';
  static const String addToCart = 'Add';
  static const String checkout = 'Checkout';
  static const String orderSummary = 'Order Summary';
  static const String subtotal = 'Subtotal';
  static const String deliveryFee = 'Delivery Fee';
  static const String total = 'Total';
  static const String orderConfirmed = 'Order Confirmed';
  static const String foodOnWay = 'Food is on the Way';
  static const String delivered = 'Delivered';
  static const String wishlist = 'Wishlist';
}
