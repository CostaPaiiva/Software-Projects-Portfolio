import 'dart:math' as math;

import 'package:clareza_financeira/core/utils/currency_formatter.dart';
import 'package:clareza_financeira/core/widgets/section_title.dart';
import 'package:clareza_financeira/features/dashboard/domain/entities/monthly_evolution.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class MonthlyEvolutionChart extends StatefulWidget {
  final List<MonthlyEvolution> evolution;

  const MonthlyEvolutionChart({super.key, required this.evolution});

  @override
  State<MonthlyEvolutionChart> createState() => _MonthlyEvolutionChartState();
}

class _MonthlyEvolutionChartState extends State<MonthlyEvolutionChart> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final highestValue = widget.evolution.isEmpty
        ? 0.0
        : widget.evolution
            .map((item) => item.totalAmount)
            .reduce(math.max);
    final lowestValue = widget.evolution.isEmpty
        ? 0.0
        : widget.evolution
            .map((item) => item.totalAmount)
            .reduce(math.min);
    final averageValue = widget.evolution.isEmpty
        ? 0.0
        : widget.evolution
                .fold<double>(0, (sum, item) => sum + item.totalAmount) /
            widget.evolution.length;

    final barGroups = List.generate(widget.evolution.length, (index) {
      final month = widget.evolution[index];
      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: month.totalAmount,
            color: theme.colorScheme.primary,
            width: 22,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
            backDrawRodData: BackgroundBarChartRodData(
              show: true,
              toY: highestValue <= 0 ? 1 : highestValue,
              color: theme.colorScheme.primary.withOpacity(0.08),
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
            const SectionTitle(title: 'Evolucao Mensal'),
            if (widget.evolution.isNotEmpty) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: _EvolutionMetric(
                      label: 'Maior',
                      value: CurrencyFormatter.format(highestValue),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _EvolutionMetric(
                      label: 'Media',
                      value: CurrencyFormatter.format(averageValue),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _EvolutionMetric(
                      label: 'Menor',
                      value: CurrencyFormatter.format(lowestValue),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 24),
            if (widget.evolution.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24.0),
                child: Center(
                  child: Text('Dados insuficientes para exibir a evolucao.'),
                ),
              )
            else
              Container(
                padding: const EdgeInsets.fromLTRB(8, 16, 12, 8),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.28),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 280,
                      child: Scrollbar(
                        controller: _scrollController,
                        thumbVisibility: widget.evolution.length > 4,
                        child: SingleChildScrollView(
                          controller: _scrollController,
                          scrollDirection: Axis.horizontal,
                          child: SizedBox(
                            width: math.max(320.0, widget.evolution.length * 88.0),
                            child: BarChart(
                              BarChartData(
                                minY: 0,
                                alignment: BarChartAlignment.spaceAround,
                                barGroups: barGroups,
                                titlesData: FlTitlesData(
                                  bottomTitles: AxisTitles(
                                    sideTitles: SideTitles(
                                      showTitles: true,
                                      getTitlesWidget: (value, meta) {
                                        final index = value.toInt();
                                        if (index >= 0 && index < widget.evolution.length) {
                                          final month = widget.evolution[index];
                                          return Padding(
                                            padding: const EdgeInsets.only(top: 10.0),
                                            child: Text(
                                              _formatMonthLabel(month.month),
                                              style: theme.textTheme.bodySmall?.copyWith(
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          );
                                        }
                                        return const SizedBox.shrink();
                                      },
                                      reservedSize: 34,
                                    ),
                                  ),
                                  leftTitles: AxisTitles(
                                    sideTitles: SideTitles(
                                      showTitles: true,
                                      reservedSize: 48,
                                      interval: _leftAxisInterval(highestValue),
                                      getTitlesWidget: (value, meta) => Padding(
                                        padding: const EdgeInsets.only(right: 8.0),
                                        child: Text(
                                          _formatCompactCurrency(value),
                                          style: theme.textTheme.bodySmall,
                                          textAlign: TextAlign.right,
                                        ),
                                      ),
                                    ),
                                  ),
                                  topTitles: const AxisTitles(
                                    sideTitles: SideTitles(showTitles: false),
                                  ),
                                  rightTitles: const AxisTitles(
                                    sideTitles: SideTitles(showTitles: false),
                                  ),
                                ),
                                borderData: FlBorderData(show: false),
                                gridData: FlGridData(
                                  show: true,
                                  drawVerticalLine: false,
                                  horizontalInterval: _leftAxisInterval(highestValue),
                                  getDrawingHorizontalLine: (value) {
                                    return FlLine(
                                      color: theme.dividerColor.withOpacity(0.35),
                                      strokeWidth: 1,
                                      dashArray: const [4, 4],
                                    );
                                  },
                                ),
                                barTouchData: BarTouchData(
                                  touchTooltipData: BarTouchTooltipData(
                                    getTooltipColor: (group) => theme.colorScheme.primary.withOpacity(0.92),
                                    tooltipPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                                      final month = widget.evolution[group.x.toInt()];
                                      return BarTooltipItem(
                                        '${_formatMonthLabel(month.month)}\n${CurrencyFormatter.format(rod.toY)}',
                                        const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          height: 1.4,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (widget.evolution.length > 4) ...[
                      const SizedBox(height: 10),
                      Text(
                        'Arraste para ver todos os meses',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.textTheme.bodySmall?.color?.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _formatMonthLabel(String month) {
    final normalized = month.trim();
    if (normalized.isEmpty) {
      return '';
    }

    if (normalized.length == 1) {
      return normalized.toUpperCase();
    }

    return normalized[0].toUpperCase() + normalized.substring(1).toLowerCase();
  }

  double _leftAxisInterval(double highestValue) {
    if (highestValue <= 0) {
      return 1;
    }

    return math.max(1, highestValue / 4);
  }

  String _formatCompactCurrency(double value) {
    if (value >= 1000000) {
      return 'R\$ ${(value / 1000000).toStringAsFixed(1)}M';
    }

    if (value >= 1000) {
      return 'R\$ ${(value / 1000).toStringAsFixed(1)}k';
    }

    return 'R\$ ${value.toStringAsFixed(0)}';
  }
}

class _EvolutionMetric extends StatelessWidget {
  final String label;
  final String value;

  const _EvolutionMetric({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.textTheme.bodySmall?.color?.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
