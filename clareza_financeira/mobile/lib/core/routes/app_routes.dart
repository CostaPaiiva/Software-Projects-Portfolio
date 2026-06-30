import 'package:clareza_financeira/features/coming_soon/presentation/pages/coming_soon_page.dart';
import 'package:clareza_financeira/features/budgets/domain/entities/budget.dart';
import 'package:clareza_financeira/features/budgets/presentation/pages/budget_form_page.dart';
import 'package:clareza_financeira/features/budgets/presentation/pages/budgets_page.dart';
import 'package:clareza_financeira/features/categories/domain/entities/category.dart';
import 'package:clareza_financeira/features/categories/presentation/pages/categories_page.dart';
import 'package:clareza_financeira/features/categories/presentation/pages/category_form_page.dart';
import 'package:clareza_financeira/features/goals/domain/entities/goal.dart';
import 'package:clareza_financeira/features/goals/presentation/pages/goal_form_page.dart';
import 'package:clareza_financeira/features/transactions/domain/entities/transaction.dart';
import 'package:clareza_financeira/features/transactions/presentation/pages/transaction_form_page.dart';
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
  static const String categories = '/categories';
  static const String categoryForm = '/category-form';
  static const String transactionForm = '/transaction-form';
  static const String budgets = '/budgets';
  static const String budgetForm = '/budget-form';
  static const String goalForm = '/goal-form';
  static const String comingSoon = '/coming-soon';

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
      case categories:
        return MaterialPageRoute(builder: (_) => const CategoriesPage());
      case categoryForm:
         final category = settings.arguments as Category?;
         return MaterialPageRoute(builder: (_) => CategoryFormPage(category: category));
      case transactionForm:
        final transaction = settings.arguments as Transaction?;
        return MaterialPageRoute(builder: (_) => TransactionFormPage(transaction: transaction));
      case budgets:
        return MaterialPageRoute(builder: (_) => const BudgetsPage());
      case budgetForm:
        final budget = settings.arguments as Budget?;
        return MaterialPageRoute(builder: (_) => BudgetFormPage(budget: budget));
      case goalForm:
        final goal = settings.arguments as Goal?;
        return MaterialPageRoute(builder: (_) => GoalFormPage(goal: goal));
      case comingSoon:
        return MaterialPageRoute(builder: (_) => const ComingSoonPage());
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

