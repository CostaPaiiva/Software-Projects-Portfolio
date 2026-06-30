import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:clareza_financeira/core/utils/currency_formatter.dart';
import 'package:clareza_financeira/features/dashboard/domain/entities/monthly_evolution.dart';

class MonthlyEvolutionChart extends StatelessWidget {
  final List<MonthlyEvolution> evolution;
  const MonthlyEvolutionChart({super.key, required this.evolution});

  @override
  Widget build(BuildContext context) {
    final barGroups = List.generate(evolution.length, (index) {
      final month = evolution[index];
      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: month.totalAmount,
            color: Theme.of(context).primaryColor,
            width: 16,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(4),
              topRight: Radius.circular(4),
            ),
          ),
        ],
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
            Text('Evolução Mensal', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 24),
            if (evolution.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24.0),
                child: Center(child: Text('Dados insuficientes para exibir a evolução.')),
              )
            else
              SizedBox(
                height: 150,
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    barGroups: barGroups,
                    titlesData: FlTitlesData(
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            final index = value.toInt();
                            if (index >= 0 && index < evolution.length) {
                              return Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(evolution[index].month, style: const TextStyle(fontSize: 10)),
                              );
                            }
                            return const Text('');
                          },
                          reservedSize: 30,
                        ),
                      ),
                      leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    ),
                    borderData: FlBorderData(show: false),
                    gridData: const FlGridData(show: false),
                    barTouchData: BarTouchData(
                      touchTooltipData: BarTouchTooltipData(
                        getTooltipItem: (group, groupIndex, rod, rodIndex) {
                          return BarTooltipItem(
                            CurrencyFormatter.format(rod.toY),
                            const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

