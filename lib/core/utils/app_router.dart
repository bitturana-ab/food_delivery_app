// lib/core/utils/app_router.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../../presentation/screens/auth/login_screen.dart';
import '../../presentation/screens/auth/signup_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/restaurant/restaurant_details_screen.dart';
import '../../presentation/screens/cart/cart_screen.dart';
import '../../presentation/screens/tracking/order_tracking_screen.dart';
import '../../presentation/screens/wishlist/wishlist_screen.dart';
import '../../core/data/models/restaurant_model.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String restaurantDetails = '/restaurant/:id';
  static const String cart = '/cart';
  static const String orderTracking = '/tracking';
  static const String wishlist = '/wishlist';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoutes.login,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const LoginScreen(),
        transitionsBuilder: _fadeTransition,
      ),
    ),
    GoRoute(
      path: AppRoutes.signup,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const SignupScreen(),
        transitionsBuilder: _slideTransition,
      ),
    ),
    GoRoute(
      path: AppRoutes.home,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const HomeScreen(),
        transitionsBuilder: _fadeTransition,
      ),
    ),
    GoRoute(
      path: AppRoutes.restaurantDetails,
      pageBuilder: (context, state) {
        final restaurant = state.extra as RestaurantModel;
        return CustomTransitionPage(
          child: RestaurantDetailsScreen(restaurant: restaurant),
          transitionsBuilder: _slideTransition,
        );
      },
    ),
    GoRoute(
      path: AppRoutes.cart,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const CartScreen(),
        transitionsBuilder: _slideTransition,
      ),
    ),
    GoRoute(
      path: AppRoutes.orderTracking,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const OrderTrackingScreen(),
        transitionsBuilder: _fadeTransition,
      ),
    ),
    GoRoute(
      path: AppRoutes.wishlist,
      pageBuilder: (context, state) => CustomTransitionPage(
        child: const WishlistScreen(),
        transitionsBuilder: _slideTransition,
      ),
    ),
  ],
);

Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)
    get _fadeTransition => (context, animation, secondary, child) =>
        FadeTransition(opacity: animation, child: child);

Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)
    get _slideTransition => (context, animation, secondary, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          final tween =
              Tween(begin: begin, end: end).chain(CurveTween(curve: Curves.easeInOut));
          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        };
