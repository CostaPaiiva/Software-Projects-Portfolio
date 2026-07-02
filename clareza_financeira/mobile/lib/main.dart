import 'package:clareza_financeira/features/budgets/data/services/budget_service.dart';
import 'package:clareza_financeira/features/budgets/presentation/providers/budget_provider.dart';
import 'package:clareza_financeira/features/goals/data/services/goal_service.dart';
import 'package:clareza_financeira/features/goals/presentation/providers/goal_provider.dart';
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
import 'package:intl/date_symbol_data_local.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('pt_BR', null);

  runApp(
    MultiProvider(
      providers: [
        // Auth
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        Provider(create: (_) => AuthService()),
        
        // Categories
        ProxyProvider<AuthService, CategoryService>(
          update: (_, authService, __) => CategoryService(authService),
        ),
        ChangeNotifierProxyProvider<CategoryService, CategoryProvider>(
          create: (context) => CategoryProvider(context.read<CategoryService>()),
          update: (_, categoryService, previous) => CategoryProvider(categoryService),
        ),

        // Dashboard
        ProxyProvider<AuthService, DashboardService>(
          update: (_, authService, __) => DashboardService(authService),
        ),
        ChangeNotifierProxyProvider<DashboardService, DashboardProvider>(
          create: (context) => DashboardProvider(context.read<DashboardService>()),
          update: (_, dashboardService, previous) => DashboardProvider(dashboardService),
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

        // Budgets
        ProxyProvider<AuthService, BudgetService>(
          update: (_, authService, __) => BudgetService(authService),
        ),
        ChangeNotifierProxyProvider2<BudgetService, CategoryService, BudgetProvider>(
          create: (context) => BudgetProvider(
            context.read<BudgetService>(),
            context.read<CategoryService>(),
          ),
          update: (_, budgetService, categoryService, previous) => BudgetProvider(budgetService, categoryService),
        ),

        // Goals
        ProxyProvider<AuthService, GoalService>(
          update: (_, authService, __) => GoalService(authService),
        ),
        ChangeNotifierProxyProvider<GoalService, GoalProvider>(
          create: (context) => GoalProvider(context.read<GoalService>()),
          update: (_, goalService, previous) => GoalProvider(goalService),
        ),
      ],
      child: const MyApp(),
    ),
  );
}
