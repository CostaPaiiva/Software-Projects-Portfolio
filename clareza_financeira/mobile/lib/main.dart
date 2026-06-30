import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:clareza_financeira/app.dart';
import 'package:clareza_financeira/features/auth/data/services/auth_service.dart';
import 'package:clareza_financeira/features/auth/presentation/providers/auth_provider.dart';
import 'package:clareza_financeira/features/categories/data/services/category_service.dart';
import 'package:clareza_financeira/features/categories/presentation/providers/category_provider.dart';
import 'package:clareza_financeira/features/dashboard/data/services/dashboard_service.dart';
import 'package:clareza_financeira/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:clareza_financeira/features/transactions/data/services/transaction_service.dart';
import 'package:clareza_financeira/features/transactions/presentation/providers/transaction_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        // Auth
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        Provider(create: (_) => AuthService()),
        
        // Dashboard
        ProxyProvider<AuthService, DashboardService>(
          update: (_, authService, __) => DashboardService(authService),
        ),
        ChangeNotifierProxyProvider<DashboardService, DashboardProvider>(
          create: (context) => DashboardProvider(context.read<DashboardService>()),
          update: (_, dashboardService, previous) => DashboardProvider(dashboardService),
        ),

        // Categories
        ProxyProvider<AuthService, CategoryService>(
          update: (_, authService, __) => CategoryService(authService),
        ),
        ChangeNotifierProxyProvider<CategoryService, CategoryProvider>(
          create: (context) => CategoryProvider(context.read<CategoryService>()),
          update: (_, categoryService, previous) => CategoryProvider(categoryService),
        ),

        // Transactions
        ProxyProvider<AuthService, TransactionService>(
          update: (_, authService, __) => TransactionService(authService),
        ),
        ChangeNotifierProxyProvider2<TransactionService, CategoryService, TransactionProvider>(
          create: (context) => TransactionProvider(
            context.read<TransactionService>(),
            context.read<CategoryService>(),
          ),
          update: (_, transactionService, categoryService, previous) => TransactionProvider(transactionService, categoryService),
        ),
      ],
      child: const MyApp(),
    ),
  );
}
