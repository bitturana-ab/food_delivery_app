// lib/core/utils/mock_data.dart

import '../data/models/restaurant_model.dart';
import '../data/models/menu_item_model.dart';
import '../data/models/offer_model.dart';

class MockData {
  static List<RestaurantModel> get restaurants => [
        RestaurantModel(
          id: '1',
          name: 'Spice Villa',
          imageUrl:
              'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800',
          rating: 4.5,
          deliveryTime: '30 mins',
          cuisines: ['Indian', 'North Indian'],
          isOpen: true,
          minOrder: 5.0,
          address: '123 Main Street, Downtown',
          latitude: 37.7749,
          longitude: -122.4194,
        ),
        RestaurantModel(
          id: '2',
          name: 'The Burger House',
          imageUrl:
              'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=800',
          rating: 4.4,
          deliveryTime: '25 mins',
          cuisines: ['American', 'Burgers'],
          isOpen: true,
          minOrder: 8.0,
          address: '456 Oak Avenue',
          latitude: 37.7750,
          longitude: -122.4184,
        ),
        RestaurantModel(
          id: '3',
          name: 'Sushi Corner',
          imageUrl:
              'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=800',
          rating: 4.4,
          deliveryTime: '40 mins',
          cuisines: ['Japanese', 'Sushi'],
          isOpen: true,
          minOrder: 10.0,
          address: '789 Cherry Lane',
          latitude: 37.7760,
          longitude: -122.4174,
        ),
        RestaurantModel(
          id: '4',
          name: 'Tandoori Nights',
          imageUrl:
              'https://images.unsplash.com/photo-1565557623262-b51c2513a641?w=800',
          rating: 4.4,
          deliveryTime: '35 mins',
          cuisines: ['Indian', 'Tandoor'],
          isOpen: false,
          minOrder: 6.0,
          address: '321 Elm Street',
          latitude: 37.7740,
          longitude: -122.4204,
        ),
        RestaurantModel(
          id: '5',
          name: 'Pizza Paradise',
          imageUrl:
              'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=800',
          rating: 4.2,
          deliveryTime: '20 mins',
          cuisines: ['Italian', 'Pizza'],
          isOpen: true,
          minOrder: 7.0,
          address: '654 Pine Road',
          latitude: 37.7770,
          longitude: -122.4164,
        ),
        RestaurantModel(
          id: '6',
          name: 'Biryani Blues',
          imageUrl:
              'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=800',
          rating: 4.6,
          deliveryTime: '45 mins',
          cuisines: ['Indian', 'Biryani'],
          isOpen: true,
          minOrder: 6.0,
          address: '987 Maple Drive',
          latitude: 37.7780,
          longitude: -122.4154,
        ),
      ];

  static List<MenuItemModel> menuForRestaurant(String restaurantId) {
    final vegItems = [
      MenuItemModel(
        id: 'v1',
        restaurantId: restaurantId,
        name: 'Paneer Tikka',
        description: 'Grilled cottage cheese with spices and veggies',
        price: 8.99,
        imageUrl:
            'https://images.unsplash.com/photo-1567188040759-fb8a883dc6d8?w=400',
        rating: 4.3,
        prepTime: '30 mins',
        isVeg: true,
        category: 'Starters',
      ),
      MenuItemModel(
        id: 'v2',
        restaurantId: restaurantId,
        name: 'Butter Naan',
        description: 'Soft fluffy bread with butter',
        price: 2.50,
        imageUrl:
            'https://images.unsplash.com/photo-1601050690597-df0568f70950?w=400',
        rating: 4.5,
        prepTime: '15 mins',
        isVeg: true,
        category: 'Breads',
      ),
      MenuItemModel(
        id: 'v3',
        restaurantId: restaurantId,
        name: 'Veg Biryani',
        description: 'Fragrant basmati rice with mixed vegetables',
        price: 10.99,
        imageUrl:
            'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=400',
        rating: 4.2,
        prepTime: '40 mins',
        isVeg: true,
        category: 'Rice',
      ),
      MenuItemModel(
        id: 'v4',
        restaurantId: restaurantId,
        name: 'Dal Makhani',
        description: 'Creamy black lentils slow-cooked overnight',
        price: 9.99,
        imageUrl:
            'https://images.unsplash.com/photo-1546833999-b9f581a1996d?w=400',
        rating: 4.4,
        prepTime: '35 mins',
        isVeg: true,
        category: 'Main Course',
      ),
    ];

    final nonVegItems = [
      MenuItemModel(
        id: 'nv1',
        restaurantId: restaurantId,
        name: 'Chicken Tikka',
        description: 'Succulent chicken marinated in yogurt and spices',
        price: 12.99,
        imageUrl:
            'https://images.unsplash.com/photo-1565557623262-b51c2513a641?w=400',
        rating: 4.6,
        prepTime: '30 mins',
        isVeg: false,
        category: 'Starters',
      ),
      MenuItemModel(
        id: 'nv2',
        restaurantId: restaurantId,
        name: 'Chicken Biryani',
        description: 'Aromatic basmati rice with tender chicken pieces',
        price: 13.99,
        imageUrl:
            'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=400',
        rating: 4.7,
        prepTime: '45 mins',
        isVeg: false,
        category: 'Rice',
      ),
      MenuItemModel(
        id: 'nv3',
        restaurantId: restaurantId,
        name: 'Butter Chicken',
        description: 'Creamy tomato-based curry with tender chicken',
        price: 11.99,
        imageUrl:
            'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?w=400',
        rating: 4.5,
        prepTime: '35 mins',
        isVeg: false,
        category: 'Main Course',
      ),
    ];

    return [...vegItems, ...nonVegItems];
  }

  static List<OfferModel> get offers => [
        OfferModel(
          id: '1',
          title: '50% OFF',
          subtitle: 'Combo Deals',
          imageUrl:
              'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=800',
          discount: 50,
          validTill: DateTime.now().add(const Duration(days: 7)),
        ),
        OfferModel(
          id: '2',
          title: 'FREE Delivery',
          subtitle: 'On orders above \$20',
          imageUrl:
              'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800',
          discount: 100,
          validTill: DateTime.now().add(const Duration(days: 3)),
        ),
        OfferModel(
          id: '3',
          title: '30% OFF',
          subtitle: 'First Order',
          imageUrl:
              'https://images.unsplash.com/photo-1565299585323-38d6b0865b47?w=800',
          discount: 30,
          validTill: DateTime.now().add(const Duration(days: 14)),
        ),
      ];

  static List<CategoryModel> get categories => [
        CategoryModel(
            id: '1',
            name: 'Pizza',
            imageUrl:
                'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=200'),
        CategoryModel(
            id: '2',
            name: 'Burger',
            imageUrl:
                'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=200'),
        CategoryModel(
            id: '3',
            name: 'Biryani',
            imageUrl:
                'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=200'),
        CategoryModel(
            id: '4',
            name: 'Desserts',
            imageUrl:
                'https://images.unsplash.com/photo-1488477181946-6428a0291777?w=200'),
        CategoryModel(
            id: '5',
            name: 'Sushi',
            imageUrl:
                'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?w=200'),
        CategoryModel(
            id: '6',
            name: 'Pasta',
            imageUrl:
                'https://images.unsplash.com/photo-1563379926898-05f4575a45d8?w=200'),
      ];
}

class CategoryModel {
  final String id;
  final String name;
  final String imageUrl;

  CategoryModel({required this.id, required this.name, required this.imageUrl});
}
