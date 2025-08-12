import 'package:flutter/material.dart';
import '../screens/auth/login_page.dart';
import '../screens/auth/signup_page.dart';
import '../screens/main_page.dart';
import '../screens/splash/splash_screen.dart';

class Routes {
  static const splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String chat = '/chat';
  static const String profile = '/profile';
}

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    Routes.splash: (context) => SplashScreen(),
    Routes.login: (context) => LoginPage(),
    Routes.signup: (context) => SignupPage(),
    Routes.home: (context) => MainPage(),
  };
}
