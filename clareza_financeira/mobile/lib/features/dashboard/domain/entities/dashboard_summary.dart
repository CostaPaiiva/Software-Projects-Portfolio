import 'package:clareza_financeira/features/dashboard/domain/entities/category_expense.dart';
import 'package:clareza_financeira/features/dashboard/domain/entities/monthly_evolution.dart';
import 'package:clareza_financeira/features/transactions/domain/entities/transaction.dart';
import 'package:clareza_financeira/core/utils/json_parsers.dart';

class DashboardSummary {
  final double monthBalance;
  final double monthIncome;
  final double monthExpenses;
  final List<Transaction> latestTransactions;
  final List<CategoryExpense> expensesByCategory;
  final List<MonthlyEvolution> monthlyEvolution;

  DashboardSummary({
    required this.monthBalance,
    required this.monthIncome,
    required this.monthExpenses,
    required this.latestTransactions,
    required this.expensesByCategory,
    required this.monthlyEvolution,
  });

  factory DashboardSummary.fromJson(Map<String, dynamic> json) {
    final latestTransactionsJson =
        parseJsonMapList(json['latestTransactions'] ?? json['recentTransactions']);
    final expensesByCategoryJson = parseJsonMapList(json['expensesByCategory']);
    final monthlyEvolutionJson = parseJsonMapList(json['monthlyEvolution']);

    return DashboardSummary(
      monthBalance: parseJsonDouble(json['monthBalance'] ?? json['balance']),
      monthIncome: parseJsonDouble(json['monthIncome'] ?? json['totalIncome']),
      monthExpenses: parseJsonDouble(json['monthExpenses'] ?? json['totalExpense']),
      latestTransactions: latestTransactionsJson
          .map((item) => Transaction.fromJson(item))
          .toList(),
      expensesByCategory: expensesByCategoryJson
          .map((item) => CategoryExpense.fromJson(item))
          .toList(),
      monthlyEvolution: monthlyEvolutionJson
          .map((item) => MonthlyEvolution.fromJson(item))
          .toList(),
    );
  }
}
