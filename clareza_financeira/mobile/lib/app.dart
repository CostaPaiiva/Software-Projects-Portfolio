import 'package:flutter/material.dart';
import 'package:clareza_financeira/core/theme/app_theme.dart';
import 'package:clareza_financeira/core/routes/app_routes.dart';
import 'package:clareza_financeira/features/auth/presentation/pages/auth_wrapper.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clareza Financeira',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      home: const AuthWrapper(),
      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}
