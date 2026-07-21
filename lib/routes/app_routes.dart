import 'package:flutter/material.dart';

import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/home/favorites_screen.dart';
import '../screens/live_tracking/live_tracking_screen.dart';
import '../screens/map/live_map_screen.dart';
import '../screens/navigation/main_navigation.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/route_details/route_details_screen.dart';
import '../screens/splash/splash_screen.dart';

class AppRoutes {
  static const String splash = "/";
  static const String login = "/login";
  static const String register = "/register";
  static const String home = "/home";

  static const String liveMap = "/live-map";
  static const String routeDetails = "/route-details";
  static const String liveTracking = "/live-tracking";

  static const String favorites = "/favorites";
  static const String profile = "/profile";

  static const String mainNavigation = "/main-navigation";

  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    login: (context) => const LoginScreen(),
    register: (context) => const RegisterScreen(),
    home: (context) => const HomeScreen(),

    liveMap: (context) => const LiveMapScreen(),
    routeDetails: (context) => const RouteDetailsScreen(),
    liveTracking: (context) => const LiveTrackingScreen(),

    favorites: (context) => const FavoritesScreen(),
    profile: (context) => const ProfileScreen(),

    mainNavigation: (context) => const MainNavigation(),
  };
}