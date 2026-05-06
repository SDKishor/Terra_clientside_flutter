import 'package:flutter/material.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/get_started_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
// Import your other screens...

class AppRouter {
  // Define route name constants to avoid typos throughout the app
  static const String splash = '/';
  static const String getStarted = '/get_started';
  static const String login = '/login';
  static const String home = '/home';

  static Map<String, WidgetBuilder> get routes {
    return {
      splash: (context) => const SplashScreen(),
      getStarted: (context) => const GetStartedScreen(),
      login: (context) => const LoginScreen(), // Replace with your screen
      // home: (context) => const HomeScreen(),
    };
  }
}