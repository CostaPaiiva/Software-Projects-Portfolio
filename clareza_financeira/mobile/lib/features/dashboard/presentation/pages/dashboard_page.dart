import 'package:clareza_financeira/core/utils/currency_formatter.dart';
import 'package:clareza_financeira/features/auth/presentation/providers/auth_provider.dart';
import 'package:clareza_financeira/features/dashboard/domain/entities/dashboard_summary.dart';
import 'package:clareza_financeira/features/dashboard/presentation/widgets/empty_state.dart';
import 'package:clareza_financeira/features/dashboard/presentation/widgets/error_display.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:clareza_financeira/features/dashboard/presentation/providers/dashboard_provider.dart';

import '../widgets/summary_card.dart';
import '../widgets/expenses_chart.dart';
import '../widgets/monthly_evolution_chart.dart';
import '../widgets/latest_transactions_list.dart';
import '../widgets/insights_section.dart';


class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchData();
    });
  }

  Future<void> _fetchData() async {
    await Provider.of<DashboardProvider>(context, listen: false).fetchDashboardData();
  }

  @override
  Widget build(BuildContext context) {
    final authUser = Provider.of<AuthProvider>(context).user;

    return Scaffold(
      appBar: AppBar(
        title: Text('Olá, ${authUser?.name ?? ''}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Provider.of<AuthProvider>(context, listen: false).logout();
            },
            tooltip: 'Sair',
          ),
        ],
      ),
      body: Consumer<DashboardProvider>(
        builder: (context, provider, child) {
          switch (provider.state) {
            case DashboardState.loading:
            case DashboardState.initial:
              return const Center(child: CircularProgressIndicator());
            case DashboardState.error:
              return ErrorDisplay(
                message: provider.errorMessage ?? "Ocorreu um erro ao carregar os dados.",
                onRetry: _fetchData,
              );
            case DashboardState.success:
              final summary = provider.summary;
              if (summary == null || (summary.latestTransactions.isEmpty && summary.monthBalance == 0)) {
                return EmptyState(onRetry: _fetchData);
              }
              // Main dashboard layout
              return RefreshIndicator(
                onRefresh: _fetchData,
                child: ListView(
                  padding: const EdgeInsets.all(16.0),
                  children: [
                    _buildSummaryCards(context, summary),
                    const SizedBox(height: 24),
                    ExpensesChart(expenses: summary.expensesByCategory),
                    const SizedBox(height: 24),
                    MonthlyEvolutionChart(evolution: summary.monthlyEvolution),
                    const SizedBox(height: 24),
                    LatestTransactionsList(transactions: summary.latestTransactions),
                    const SizedBox(height: 24),
                    InsightsSection(insights: provider.insights),
                  ],
                ),
              );
            default:
              return const Center(child: Text('Algo deu errado.'));
          }
        },
      ),
    );
  }

  Widget _buildSummaryCards(BuildContext context, DashboardSummary summary) {
    return Row(
      children: [
        SummaryCard(
          title: 'Receitas',
          value: CurrencyFormatter.format(summary.monthIncome),
          icon: Icons.arrow_upward,
          color: Colors.green,
        ),
        const SizedBox(width: 16),
        SummaryCard(
          title: 'Despesas',
          value: CurrencyFormatter.format(summary.monthExpenses),
          icon: Icons.arrow_downward,
          color: Colors.red,
        ),
      ],
    );
  }
}
