// lib/presentation/providers/restaurant_provider.dart

import 'package:flutter/foundation.dart';
import '../../core/network/api_service.dart';
import '../../core/constants/app_constants.dart';
import '../../core/data/models/restaurant_model.dart';
import '../../core/data/models/menu_item_model.dart';
import '../../core/data/models/offer_model.dart';
import '../../core/utils/mock_data.dart';

class RestaurantProvider extends ChangeNotifier {
  final ApiService _apiService;

  List<RestaurantModel> _restaurants = [];
  List<RestaurantModel> _filteredRestaurants = [];
  List<OfferModel> _offers = [];
  List<MenuItemModel> _menuItems = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';
  String _selectedCategory = '';

  RestaurantProvider(this._apiService);

  List<RestaurantModel> get restaurants =>
      _filteredRestaurants.isEmpty && _searchQuery.isEmpty
          ? _restaurants
          : _filteredRestaurants;
  List<OfferModel> get offers => _offers;
  List<MenuItemModel> get menuItems => _menuItems;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchRestaurants() async {
    _setLoading(true);
    try {
      final response = await _apiService.get(AppConstants.restaurantsEndpoint);
      _restaurants = (response.data['restaurants'] as List)
          .map((e) => RestaurantModel.fromJson(e))
          .toList();
    } catch (e) {
      // Use mock data as fallback
      _restaurants = MockData.restaurants;
    }
    _filteredRestaurants = _restaurants;
    _offers = MockData.offers;
    _setLoading(false);
  }

  Future<void> fetchMenu(String restaurantId) async {
    _setLoading(true);
    try {
      final response = await _apiService
          .get('${AppConstants.menuEndpoint}/$restaurantId');
      _menuItems = (response.data['items'] as List)
          .map((e) => MenuItemModel.fromJson(e))
          .toList();
    } catch (e) {
      _menuItems = MockData.menuForRestaurant(restaurantId);
    }
    _setLoading(false);
  }

  void searchRestaurants(String query) {
    _searchQuery = query;
    if (query.isEmpty) {
      _filteredRestaurants = _restaurants;
    } else {
      _filteredRestaurants = _restaurants
          .where((r) =>
              r.name.toLowerCase().contains(query.toLowerCase()) ||
              r.cuisines
                  .any((c) => c.toLowerCase().contains(query.toLowerCase())))
          .toList();
    }
    notifyListeners();
  }

  void filterByCategory(String category) {
    _selectedCategory = category;
    if (category.isEmpty) {
      _filteredRestaurants = _restaurants;
    } else {
      _filteredRestaurants = _restaurants
          .where((r) => r.cuisines
              .any((c) => c.toLowerCase().contains(category.toLowerCase())))
          .toList();
    }
    notifyListeners();
  }

  List<MenuItemModel> get vegItems =>
      _menuItems.where((item) => item.isVeg).toList();
  List<MenuItemModel> get nonVegItems =>
      _menuItems.where((item) => !item.isVeg).toList();

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}

// lib/presentation/providers/cart_provider.dart

import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/network/api_service.dart';
import '../../core/constants/app_constants.dart';
import '../../core/data/models/menu_item_model.dart';
import '../../core/data/models/offer_model.dart';

class CartProvider extends ChangeNotifier {
  final ApiService _apiService;

  List<CartItem> _items = [];
  bool _isLoading = false;
  String? _restaurantId;
  String? _restaurantName;

  CartProvider(this._apiService);

  List<CartItem> get items => _items;
  bool get isLoading => _isLoading;
  bool get isEmpty => _items.isEmpty;
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      _items.fold(0, (sum, item) => sum + item.totalPrice);
  double get deliveryFee => isEmpty ? 0.0 : AppConstants.deliveryFee;
  double get total => subtotal + deliveryFee;

  void addItem(MenuItemModel menuItem, String restaurantId, String restaurantName) {
    if (_restaurantId != null && _restaurantId != restaurantId) {
      // Different restaurant - clear cart
      _items.clear();
    }
    _restaurantId = restaurantId;
    _restaurantName = restaurantName;

    final existingIndex =
        _items.indexWhere((item) => item.menuItem.id == menuItem.id);
    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(menuItem: menuItem));
    }
    _syncToBackend();
    notifyListeners();
  }

  void removeItem(String itemId) {
    final existingIndex =
        _items.indexWhere((item) => item.menuItem.id == itemId);
    if (existingIndex >= 0) {
      if (_items[existingIndex].quantity > 1) {
        _items[existingIndex].quantity--;
      } else {
        _items.removeAt(existingIndex);
      }
    }
    if (_items.isEmpty) _restaurantId = null;
    _syncToBackend();
    notifyListeners();
  }

  int getItemQuantity(String itemId) {
    final item = _items.firstWhere(
      (item) => item.menuItem.id == itemId,
      orElse: () => CartItem(
          menuItem: MenuItemModel(
        id: '',
        restaurantId: '',
        name: '',
        description: '',
        price: 0,
        imageUrl: '',
        rating: 0,
        prepTime: '',
        isVeg: true,
        category: '',
      )),
    );
    return item.menuItem.id.isEmpty ? 0 : item.quantity;
  }

  void clearCart() {
    _items.clear();
    _restaurantId = null;
    _restaurantName = null;
    notifyListeners();
  }

  Future<void> _syncToBackend() async {
    try {
      await _apiService.post(
        AppConstants.cartEndpoint,
        data: {
          'restaurantId': _restaurantId,
          'items': _items.map((i) => i.toJson()).toList(),
        },
      );
    } catch (_) {
      // Ignore sync errors - local state is source of truth
    }
  }

  Future<bool> placeOrder(String deliveryAddress) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _apiService.post(
        AppConstants.orderEndpoint,
        data: {
          'restaurantId': _restaurantId,
          'items': _items.map((i) => i.toJson()).toList(),
          'deliveryAddress': deliveryAddress,
          'totalAmount': total,
        },
      );
      clearCart();
      return true;
    } catch (e) {
      // Mock success for demo
      clearCart();
      return true;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
