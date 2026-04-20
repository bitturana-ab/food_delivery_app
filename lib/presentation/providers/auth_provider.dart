// lib/presentation/providers/auth_provider.dart

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../core/network/api_service.dart';
import '../../core/constants/app_constants.dart';
import '../../core/data/models/offer_model.dart';

class AuthProvider extends ChangeNotifier {
  final ApiService _apiService;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  UserModel? _user;
  bool _isLoading = false;
  String? _errorMessage;
  bool _isAuthenticated = false;

  AuthProvider(this._apiService);

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _isAuthenticated;

  Future<void> checkAuthStatus() async {
    final token = await _storage.read(key: AppConstants.tokenKey);
    _isAuthenticated = token != null;
    if (_isAuthenticated) {
      final userJson = await _storage.read(key: AppConstants.userKey);
      if (userJson != null) {
        _user = UserModel.fromJson(jsonDecode(userJson));
      }
    }
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _errorMessage = null;
    try {
      // Try real API first
      final response = await _apiService.post(
        AppConstants.loginEndpoint,
        data: {'email': email, 'password': password},
      );
      final data = response.data;
      await _storage.write(key: AppConstants.tokenKey, value: data['token']);
      _user = UserModel.fromJson(data['user']);
      await _storage.write(
          key: AppConstants.userKey, value: jsonEncode(_user!.toJson()));
      _isAuthenticated = true;
      _setLoading(false);
      return true;
    } catch (e) {
      // Mock login for demo
      if (email.isNotEmpty && password.length >= 6) {
        await _storage.write(key: AppConstants.tokenKey, value: 'mock_token_123');
        _user = UserModel(
          id: 'user_1',
          name: 'Demo User',
          email: email,
          phone: '+1234567890',
        );
        await _storage.write(
            key: AppConstants.userKey, value: jsonEncode(_user!.toJson()));
        _isAuthenticated = true;
        _setLoading(false);
        return true;
      }
      _errorMessage = 'Invalid email or password';
      _setLoading(false);
      return false;
    }
  }

  Future<bool> signup(String name, String email, String password, String phone) async {
    _setLoading(true);
    _errorMessage = null;
    try {
      final response = await _apiService.post(
        AppConstants.signupEndpoint,
        data: {'name': name, 'email': email, 'password': password, 'phone': phone},
      );
      final data = response.data;
      await _storage.write(key: AppConstants.tokenKey, value: data['token']);
      _user = UserModel.fromJson(data['user']);
      await _storage.write(
          key: AppConstants.userKey, value: jsonEncode(_user!.toJson()));
      _isAuthenticated = true;
      _setLoading(false);
      return true;
    } catch (e) {
      // Mock signup for demo
      await _storage.write(key: AppConstants.tokenKey, value: 'mock_token_new');
      _user = UserModel(
        id: 'user_new',
        name: name,
        email: email,
        phone: phone,
      );
      await _storage.write(
          key: AppConstants.userKey, value: jsonEncode(_user!.toJson()));
      _isAuthenticated = true;
      _setLoading(false);
      return true;
    }
  }

  Future<void> logout() async {
    await _storage.deleteAll();
    _user = null;
    _isAuthenticated = false;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
