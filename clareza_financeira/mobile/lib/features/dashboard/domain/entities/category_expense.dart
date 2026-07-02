import 'package:clareza_financeira/core/utils/json_parsers.dart';

class CategoryExpense {
  final String categoryName;
  final double totalAmount;

  CategoryExpense({required this.categoryName, required this.totalAmount});

  factory CategoryExpense.fromJson(Map<String, dynamic> json) {
    final category = json['category'] as Map<String, dynamic>?;
    return CategoryExpense(
      categoryName: parseJsonString(json['categoryName'] ?? category?['name'], fallback: 'Sem categoria'),
      totalAmount: parseJsonDouble(json['totalAmount'] ?? json['total']),
    );
  }
}

