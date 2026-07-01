import 'package:clareza_financeira/features/dashboard/domain/entities/category_expense.dart';
import 'package:clareza_financeira/features/dashboard/domain/entities/monthly_evolution.dart';
import 'package:clareza_financeira/features/transactions/domain/entities/transaction.dart';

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
        (json['latestTransactions'] ?? json['recentTransactions'] ?? []) as List;

    return DashboardSummary(
      monthBalance: ((json['monthBalance'] ?? json['balance']) as num).toDouble(),
      monthIncome: ((json['monthIncome'] ?? json['totalIncome']) as num).toDouble(),
      monthExpenses: ((json['monthExpenses'] ?? json['totalExpense']) as num).toDouble(),
      latestTransactions: latestTransactionsJson
          .map((item) => Transaction.fromJson(item))
          .toList(),
      expensesByCategory: (json['expensesByCategory'] as List)
          .map((item) => CategoryExpense.fromJson(item))
          .toList(),
      monthlyEvolution: (json['monthlyEvolution'] as List)
          .map((item) => MonthlyEvolution.fromJson(item))
          .toList(),
    );
  }
}
