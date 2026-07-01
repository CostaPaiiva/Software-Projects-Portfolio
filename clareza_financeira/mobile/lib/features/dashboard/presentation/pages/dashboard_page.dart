import 'package:clareza_financeira/core/utils/currency_formatter.dart';
import 'package:clareza_financeira/features/auth/presentation/providers/auth_provider.dart';
import 'package:clareza_financeira/features/dashboard/domain/entities/dashboard_summary.dart';
import 'package:clareza_financeira/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:clareza_financeira/features/dashboard/presentation/widgets/empty_state.dart';
import 'package:clareza_financeira/features/dashboard/presentation/widgets/error_display.dart';
import 'package:clareza_financeira/features/dashboard/presentation/widgets/expenses_chart.dart';
import 'package:clareza_financeira/features/dashboard/presentation/widgets/insights_section.dart';
import 'package:clareza_financeira/features/dashboard/presentation/widgets/latest_transactions_list.dart';
import 'package:clareza_financeira/features/dashboard/presentation/widgets/monthly_evolution_chart.dart';
import 'package:clareza_financeira/features/dashboard/presentation/widgets/summary_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
    return Scaffold(
      appBar: AppBar(toolbarHeight: 0, elevation: 0),
      body: Consumer<DashboardProvider>(
        builder: (context, provider, child) {
          switch (provider.state) {
            case DashboardState.loading:
            case DashboardState.initial:
              return const Center(child: CircularProgressIndicator());
            case DashboardState.error:
              return ErrorDisplay(
                message: provider.errorMessage ?? 'Ocorreu um erro ao carregar os dados.',
                onRetry: _fetchData,
              );
            case DashboardState.success:
              final summary = provider.summary;
              if (summary == null ||
                  (summary.latestTransactions.isEmpty &&
                      summary.monthIncome == 0 &&
                      summary.monthExpenses == 0)) {
                return EmptyState(onRetry: _fetchData);
              }
              return RefreshIndicator(
                onRefresh: _fetchData,
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  children: [
                    _Header(),
                    const SizedBox(height: 24),
                    _SummaryCardsRow(summary: summary),
                    const SizedBox(height: 32),
                    ExpensesChart(expenses: summary.expensesByCategory),
                    const SizedBox(height: 24),
                    MonthlyEvolutionChart(evolution: summary.monthlyEvolution),
                    const SizedBox(height: 24),
                    LatestTransactionsList(transactions: summary.latestTransactions),
                    const SizedBox(height: 24),
                    InsightsSection(insights: provider.insights),
                    const SizedBox(height: 24),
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
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final authUser = Provider.of<AuthProvider>(context).user;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ola, ${authUser?.name ?? ''}!',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                'Bem-vindo de volta.',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
          CircleAvatar(child: Text(authUser?.name.substring(0, 1) ?? '')),
        ],
      ),
    );
  }
}

class _SummaryCardsRow extends StatelessWidget {
  final DashboardSummary summary;
  const _SummaryCardsRow({required this.summary});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey[200]!),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Saldo do mes', style: Theme.of(context).textTheme.titleMedium),
                Text(
                  CurrencyFormatter.format(summary.monthBalance),
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: summary.monthBalance >= 0 ? Colors.green.shade700 : Colors.red.shade700,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            SummaryCard(
              title: 'Receitas',
              value: CurrencyFormatter.format(summary.monthIncome),
              icon: Icons.arrow_upward_rounded,
              color: Colors.green,
            ),
            const SizedBox(width: 16),
            SummaryCard(
              title: 'Despesas',
              value: CurrencyFormatter.format(summary.monthExpenses),
              icon: Icons.arrow_downward_rounded,
              color: Colors.red,
            ),
          ],
        ),
      ],
    );
  }
}
