import 'package:clareza_financeira/core/utils/json_parsers.dart';

class MonthlyEvolution {
  final String month;
  final double totalAmount;

  MonthlyEvolution({required this.month, required this.totalAmount});

  factory MonthlyEvolution.fromJson(Map<String, dynamic> json) {
    return MonthlyEvolution(
      month: parseJsonString(json['month']),
      totalAmount: parseJsonDouble(json['totalAmount'] ?? json['balance']),
    );
  }
}

