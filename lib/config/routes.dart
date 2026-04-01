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
        return _buildPageRoute(const SplashScreen(), settings);
      case login:
        return _buildPageRoute(const LoginScreen(), settings);
      case dashboard:
        return _buildPageRoute(const DashboardScreen(), settings);
      case dishDetail:
        final dish = settings.arguments as DishModel;
        return _buildPageRoute(DishDetailScreen(dish: dish), settings);
      case cart:
        return _buildPageRoute(const CartScreen(), settings);
      case orderStatus:
        final order = settings.arguments as OrderModel;
        return _buildPageRoute(OrderStatusScreen(order: order), settings);
      case profile:
        return _buildPageRoute(const ProfileScreen(), settings);
      default:
        return _buildPageRoute(const SplashScreen(), settings);
    }
  }

  static PageRouteBuilder _buildPageRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutCubic;
        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        return SlideTransition(position: animation.drive(tween), child: child);
      },
      transitionDuration: const Duration(milliseconds: 300),
    );
  }
}