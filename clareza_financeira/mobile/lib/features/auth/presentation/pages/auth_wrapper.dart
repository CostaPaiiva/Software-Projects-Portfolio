import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:clareza_financeira/features/auth/presentation/pages/login_page.dart';
import 'package:clareza_financeira/features/auth/presentation/providers/auth_provider.dart';
import 'package:clareza_financeira/features/main_navigation/presentation/pages/main_navigation_shell.dart';
import 'package:clareza_financeira/features/splash/presentation/pages/splash_page.dart';

/// Decides which page to show based on the authentication state.
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    switch (authProvider.state) {
      case AuthState.loading:
      case AuthState.uninitialized:
        return const SplashPage();
      case AuthState.authenticated:
        return const MainNavigationShell();
      case AuthState.unauthenticated:
      default:
        return const LoginPage();
    }
  }
}
