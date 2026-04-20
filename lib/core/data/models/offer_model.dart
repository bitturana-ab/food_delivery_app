// lib/core/data/models/offer_model.dart

class OfferModel {
  final String id;
  final String title;
  final String subtitle;
  final String imageUrl;
  final int discount;
  final DateTime validTill;

  OfferModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.discount,
    required this.validTill,
  });
}

// lib/core/data/models/cart_item_model.dart

import 'menu_item_model.dart';

class CartItem {
  final MenuItemModel menuItem;
  int quantity;

  CartItem({required this.menuItem, this.quantity = 1});

  double get totalPrice => menuItem.price * quantity;

  Map<String, dynamic> toJson() {
    return {
      'itemId': menuItem.id,
      'quantity': quantity,
      'price': menuItem.price,
    };
  }
}

// lib/core/data/models/order_model.dart

class OrderModel {
  final String id;
  final String restaurantName;
  final String restaurantImage;
  final double totalAmount;
  final String status;
  final DateTime placedAt;
  final List<String> items;
  final String deliveryAddress;
  final DeliveryPartner? deliveryPartner;

  OrderModel({
    required this.id,
    required this.restaurantName,
    required this.restaurantImage,
    required this.totalAmount,
    required this.status,
    required this.placedAt,
    required this.items,
    required this.deliveryAddress,
    this.deliveryPartner,
  });
}

class DeliveryPartner {
  final String name;
  final String phone;
  final String vehicleNumber;
  final String imageUrl;
  final double latitude;
  final double longitude;
  final int etaMinutes;

  DeliveryPartner({
    required this.name,
    required this.phone,
    required this.vehicleNumber,
    required this.imageUrl,
    required this.latitude,
    required this.longitude,
    required this.etaMinutes,
  });
}

// lib/core/data/models/user_model.dart

class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String? avatarUrl;
  final String? address;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.avatarUrl,
    this.address,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      avatarUrl: json['avatarUrl'],
      address: json['address'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'avatarUrl': avatarUrl,
      'address': address,
    };
  }
}
