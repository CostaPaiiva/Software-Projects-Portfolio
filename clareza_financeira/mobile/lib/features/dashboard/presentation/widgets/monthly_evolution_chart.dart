import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:clareza_financeira/core/utils/currency_formatter.dart';
import 'package:clareza_financeira/features/dashboard/domain/entities/monthly_evolution.dart';
import 'package:clareza_financeira/core/widgets/section_title.dart';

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
            color: Theme.of(context).colorScheme.primary, // Use primary color from theme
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
            const SectionTitle(title: 'Evolução Mensal'),
            const SizedBox(height: 24),
            if (evolution.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24.0),
                child: Center(child: Text('Dados insuficientes para exibir a evolução.')),
              )
            else
              AspectRatio(
                aspectRatio: 1.6, // Adjust aspect ratio for better look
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
                              // Use DateFormat to get abbreviated month names
                              return Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(
                                  DateFormat('MMM', 'pt_BR').format(DateTime(evolution[index].year, evolution[index].month)),
                                  style: const TextStyle(fontSize: 10),
                                ),
                              );
                            }
                            return const Text('');
                          },
                          reservedSize: 30,
                        ),
                      ),
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          reservedSize: 40,
                          getTitlesWidget: (value, meta) => Text(
                            CurrencyFormatter.format(value),
                            style: const TextStyle(fontSize: 10),
                          ),
                        ),
                      ),
                      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    ),
                    borderData: FlBorderData(show: false),
                    gridData: FlGridData(
                      show: true,
                      drawVerticalLine: false,
                      getDrawingHorizontalLine: (value) {
                        return const FlLine(
                          color: Colors.grey,
                          strokeWidth: 0.5,
                          dashArray: [5, 5],
                        );
                      },
                    ),
                    barTouchData: BarTouchData(
                      touchTooltipData: BarTouchTooltipData(
                        getTooltipItem: (group, groupIndex, rod, rodIndex) {
                          return BarTooltipItem(
                            CurrencyFormatter.format(rod.toY),
                            const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          );
                        },
                        tooltipBgColor: Theme.of(context).colorScheme.primary.withOpacity(0.8),
                        tooltipRoundedRadius: 8,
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
