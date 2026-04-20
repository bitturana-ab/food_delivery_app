// lib/core/data/models/restaurant_model.dart

class RestaurantModel {
  final String id;
  final String name;
  final String imageUrl;
  final double rating;
  final String deliveryTime;
  final List<String> cuisines;
  final bool isOpen;
  final double minOrder;
  final String address;
  final double latitude;
  final double longitude;

  RestaurantModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.deliveryTime,
    required this.cuisines,
    required this.isOpen,
    required this.minOrder,
    required this.address,
    required this.latitude,
    required this.longitude,
  });

  factory RestaurantModel.fromJson(Map<String, dynamic> json) {
    return RestaurantModel(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      rating: (json['rating'] ?? 0.0).toDouble(),
      deliveryTime: json['deliveryTime'] ?? '30 mins',
      cuisines: List<String>.from(json['cuisines'] ?? []),
      isOpen: json['isOpen'] ?? true,
      minOrder: (json['minOrder'] ?? 0.0).toDouble(),
      address: json['address'] ?? '',
      latitude: (json['latitude'] ?? 0.0).toDouble(),
      longitude: (json['longitude'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'rating': rating,
      'deliveryTime': deliveryTime,
      'cuisines': cuisines,
      'isOpen': isOpen,
      'minOrder': minOrder,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
