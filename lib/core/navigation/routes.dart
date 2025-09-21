import 'package:flutter/material.dart';
import '../../features/login/screens/login_screen.dart';
import '../../features/login/screens/login_screen_two.dart';
import '../../features/menu/screens/menu_screen.dart';
import '../../features/providers/screens/providers_screen.dart';

class AppRoutes {
  static const String login = '/';
  static const String login2 = '/login2';
  static const String menu = '/menu';
  static const String providers = '/providers';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      login: (context) => const LoginScreen(),
      menu: (context) => const MenuScreen(),
      providers: (context) => const ProvidersScreen(),
      login2: (context) => const LoginScreen2(),
    };
  }
}