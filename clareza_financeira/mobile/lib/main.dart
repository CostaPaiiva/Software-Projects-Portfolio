import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:clareza_financeira/app.dart';
import 'package:clareza_financeira/features/auth/data/services/auth_service.dart';
import 'package:clareza_financeira/features/auth/presentation/providers/auth_provider.dart';
import 'package:clareza_financeira/features/dashboard/data/services/dashboard_service.dart';
import 'package:clareza_financeira/features/dashboard/presentation/providers/dashboard_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        // Create AuthService instance to be used in DashboardService
        Provider(create: (_) => AuthService()),
        // DashboardService depends on AuthService
        ProxyProvider<AuthService, DashboardService>(
          update: (_, authService, __) => DashboardService(authService),
        ),
        // DashboardProvider depends on DashboardService
        ChangeNotifierProxyProvider<DashboardService, DashboardProvider>(
          create: (context) => DashboardProvider(context.read<DashboardService>()),
          update: (_, dashboardService, previous) => DashboardProvider(dashboardService),
        ),
      ],
      child: const MyApp(),
    ),
  );
}
