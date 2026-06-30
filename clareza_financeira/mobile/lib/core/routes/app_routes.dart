import 'package:flutter/material.dart';
import 'package:clareza_financeira/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:clareza_financeira/features/auth/presentation/pages/login_page.dart';
import 'package:clareza_financeira/features/auth/presentation/pages/register_page.dart';
import 'package:clareza_financeira/features/main_navigation/presentation/pages/main_navigation_shell.dart';

class AppRoutes {
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String home = '/home';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterPage());
      case forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordPage());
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

