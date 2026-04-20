// lib/presentation/providers/wishlist_provider.dart

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../core/constants/app_constants.dart';
import '../../core/data/models/restaurant_model.dart';

class WishlistProvider extends ChangeNotifier {
  List<RestaurantModel> _wishlist = [];

  List<RestaurantModel> get wishlist => _wishlist;

  WishlistProvider() {
    _loadFromStorage();
  }

  Future<void> _loadFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(AppConstants.wishlistKey) ?? [];
    // In production, fetch restaurant details from IDs
    // For demo, wishlist items are kept in memory
    notifyListeners();
  }

  bool isWishlisted(String restaurantId) {
    return _wishlist.any((r) => r.id == restaurantId);
  }

  Future<void> toggleWishlist(RestaurantModel restaurant) async {
    if (isWishlisted(restaurant.id)) {
      _wishlist.removeWhere((r) => r.id == restaurant.id);
    } else {
      _wishlist.add(restaurant);
    }
    await _saveToStorage();
    notifyListeners();
  }

  Future<void> _saveToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final ids = _wishlist.map((r) => r.id).toList();
    await prefs.setStringList(AppConstants.wishlistKey, ids);
  }
}

// lib/presentation/providers/order_provider.dart

import 'package:flutter/foundation.dart';
import '../../core/network/api_service.dart';
import '../../core/constants/app_constants.dart';
import '../../core/data/models/offer_model.dart';

class OrderProvider extends ChangeNotifier {
  final ApiService _apiService;

  OrderModel? _currentOrder;
  List<OrderModel> _orderHistory = [];
  bool _isLoading = false;
  int _trackingStep = 0; // 0=confirmed, 1=on the way, 2=delivered
  Timer? _trackingTimer;

  OrderProvider(this._apiService);

  OrderModel? get currentOrder => _currentOrder;
  List<OrderModel> get orderHistory => _orderHistory;
  bool get isLoading => _isLoading;
  int get trackingStep => _trackingStep;

  void startMockTracking() {
    _trackingStep = 0;
    notifyListeners();
    _trackingTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_trackingStep < 2) {
        _trackingStep++;
        notifyListeners();
      } else {
        timer.cancel();
      }
    });
  }

  void resetTracking() {
    _trackingTimer?.cancel();
    _trackingStep = 0;
    _currentOrder = null;
    notifyListeners();
  }

  Future<void> fetchOrderStatus() async {
    try {
      final response =
          await _apiService.get(AppConstants.orderStatusEndpoint);
      // Handle response
    } catch (e) {
      // Use mock data
    }
  }

  @override
  void dispose() {
    _trackingTimer?.cancel();
    super.dispose();
  }
}

// Need to add dart:async import
import 'dart:async';
