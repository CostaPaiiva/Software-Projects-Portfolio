import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:clareza_financeira/core/utils/currency_formatter.dart';
import 'package:clareza_financeira/features/dashboard/domain/entities/category_expense.dart';
import 'package:clareza_financeira/core/widgets/section_title.dart';

class ExpensesChart extends StatefulWidget {
  final List<CategoryExpense> expenses;
  const ExpensesChart({super.key, required this.expenses});

  @override
  State<ExpensesChart> createState() => _ExpensesChartState();
}

class _ExpensesChartState extends State<ExpensesChart> {
  int touchedIndex = -1;

  // A list of colors for the chart sections
  static const List<Color> _chartColors = [
    Colors.blue, Colors.red, Colors.green, Colors.orange, Colors.purple,
    Colors.yellow, Colors.cyan, Colors.brown, Colors.pink, Colors.teal,
  ];

  @override
  Widget build(BuildContext context) {
    // Sort expenses descending to show largest first
    final sortedExpenses = List<CategoryExpense>.from(widget.expenses)
      ..sort((a, b) => b.totalAmount.compareTo(a.totalAmount));

    final total = sortedExpenses.fold<double>(0, (sum, item) => sum + item.totalAmount);
    
    final chartSections = List.generate(sortedExpenses.length, (index) {
      final isTouched = index == touchedIndex;
      final fontSize = isTouched ? 16.0 : 12.0;
      final radius = isTouched ? 60.0 : 50.0;
      final expense = sortedExpenses[index];
      final percentage = (expense.totalAmount / total) * 100;

      return PieChartSectionData(
        color: _chartColors[index % _chartColors.length],
        value: expense.totalAmount,
        title: '${percentage.toStringAsFixed(1)}%',
        radius: radius,
        titleStyle: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          shadows: isTouched ? [const Shadow(color: Colors.black, blurRadius: 2)] : [],
        ),
      );
    });

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey[200]!),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionTitle(title: 'Despesas por Categoria'),
            const SizedBox(height: 24),
            if (widget.expenses.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24.0),
                child: Center(child: Text('Nenhuma despesa registrada no período.')),
              )
            else
              AspectRatio(
                aspectRatio: 1.5, // Adjust aspect ratio to fit both chart and legend
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12, right: 2),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: PieChart(
                            PieChartData(
                              pieTouchData: PieTouchData(
                                touchCallback: (FlTouchEvent event, pieTouchResponse) {
                                  setState(() {
                                    if (!event.isInterestedForInteractions ||
                                        pieTouchResponse == null ||
                                        pieTouchResponse.touchedSection == null) {
                                      touchedIndex = -1;
                                      return;
                                    }
                                    touchedIndex = pieTouchResponse.touchedSection!.touchedSectionIndex;
                                  });
                                },
                              ),
                              sections: chartSections,
                              centerSpaceRadius: 32,
                              sectionsSpace: 2,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      flex: 3,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: _ChartLegend(expenses: sortedExpenses),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ChartLegend extends StatefulWidget {
  final List<CategoryExpense> expenses;
  const _ChartLegend({required this.expenses});

  @override
  State<_ChartLegend> createState() => _ChartLegendState();
}

class _ChartLegendState extends State<_ChartLegend> {
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: _controller,
      thumbVisibility: widget.expenses.length > 3,
      child: ListView.builder(
        controller: _controller,
        itemCount: widget.expenses.length,
        itemBuilder: (context, index) {
          final expense = widget.expenses[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6.0),
            child: Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _ExpensesChartState._chartColors[index % _ExpensesChartState._chartColors.length],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        expense.categoryName,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      Text(
                        CurrencyFormatter.format(expense.totalAmount),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
