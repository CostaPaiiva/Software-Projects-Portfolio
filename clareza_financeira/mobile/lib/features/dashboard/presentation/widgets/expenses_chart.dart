import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:clareza_financeira/features/dashboard/domain/entities/category_expense.dart';
import 'package:clareza_financeira/core/utils/currency_formatter.dart';

class ExpensesChart extends StatelessWidget {
  final List<CategoryExpense> expenses;
  const ExpensesChart({super.key, required this.expenses});

  // A list of colors for the chart sections
  static const List<Color> _chartColors = [
    Colors.blue, Colors.red, Colors.green, Colors.orange, Colors.purple,
    Colors.yellow, Colors.cyan, Colors.brown, Colors.pink, Colors.teal,
  ];

  @override
  Widget build(BuildContext context) {
    // Sort expenses descending to show largest first
    final sortedExpenses = List<CategoryExpense>.from(expenses)
      ..sort((a, b) => b.totalAmount.compareTo(a.totalAmount));

    final total = sortedExpenses.fold<double>(0, (sum, item) => sum + item.totalAmount);
    
    final chartSections = List.generate(sortedExpenses.length, (index) {
      final expense = sortedExpenses[index];
      final percentage = (expense.totalAmount / total) * 100;
      return PieChartSectionData(
        color: _chartColors[index % _chartColors.length],
        value: expense.totalAmount,
        title: '${percentage.toStringAsFixed(1)}%',
        radius: 50,
        titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
      );
    });

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Despesas por Categoria', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 24),
            if (expenses.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24.0),
                child: Center(child: Text('Nenhuma despesa registrada no período.')),
              )
            else
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: PieChart(
                        PieChartData(
                          sections: chartSections,
                          centerSpaceRadius: 30,
                          sectionsSpace: 2,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 3,
                    child: _ChartLegend(expenses: sortedExpenses),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _ChartLegend extends StatelessWidget {
  final List<CategoryExpense> expenses;
  const _ChartLegend({required this.expenses});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: expenses.length,
      itemBuilder: (context, index) {
        final expense = expenses[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Row(
            children: [
              Container(
                width: 12,
                height: 12,
                color: ExpensesChart._chartColors[index % ExpensesChart._chartColors.length],
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(expense.categoryName, overflow: TextOverflow.ellipsis),
                    Text(
                      CurrencyFormatter.format(expense.totalAmount),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

