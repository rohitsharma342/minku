import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/login_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/dish_detail_screen.dart';
import '../screens/cart_screen.dart';
import '../screens/order_status_screen.dart';
import '../screens/profile_screen.dart';
import '../models/dish_model.dart';
import '../models/order_model.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String dishDetail = '/dish-detail';
  static const String cart = '/cart';
  static const String orderStatus = '/order-status';
  static const String profile = '/profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      case dishDetail:
        final dish = settings.arguments as DishModel;
        return MaterialPageRoute(
          builder: (_) => DishDetailScreen(dish: dish),
        );
      case cart:
        return MaterialPageRoute(builder: (_) => const CartScreen());
      case orderStatus:
        final order = settings.arguments as OrderModel;
        return MaterialPageRoute(
          builder: (_) => OrderStatusScreen(order: order),
        );
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}