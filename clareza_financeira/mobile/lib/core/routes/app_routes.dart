import 'package:flutter/material.dart';
import 'package:clareza_financeira/features/main_navigation/presentation/pages/main_navigation_shell.dart';
// import 'package:clareza_financeira/features/auth/presentation/pages/login_page.dart'; // Will be created later
// import 'package:clareza_financeira/features/splash/presentation/pages/splash_page.dart'; // Will be created later

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        // For now, we go directly home, later it will be a splash screen
        return MaterialPageRoute(builder: (_) => const MainNavigationShell());
      case login:
        // return MaterialPageRoute(builder: (_) => const LoginPage());
         return MaterialPageRoute(builder: (_) => const Scaffold(body: Center(child: Text('Login Page')))); // Placeholder
      case home:
        return MaterialPageRoute(builder: (_) => const MainNavigationShell());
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

