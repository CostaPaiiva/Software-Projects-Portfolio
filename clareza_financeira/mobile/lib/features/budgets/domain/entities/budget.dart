import 'package:clareza_financeira/features/categories/domain/entities/category.dart';
import 'package:clareza_financeira/core/utils/json_parsers.dart';

class Budget {
  final String id;
  final double limitAmount;
  final double spentAmount;
  final int month;
  final int year;
  final String categoryId;
  final Category? category;

  Budget({
    required this.id,
    required this.limitAmount,
    required this.spentAmount,
    required this.month,
    required this.year,
    required this.categoryId,
    this.category,
  });

  double get remainingAmount => limitAmount - spentAmount;
  double get percentageUsed => (spentAmount / limitAmount).clamp(0.0, 1.0);

  factory Budget.fromJson(Map<String, dynamic> json) {
    return Budget(
      id: parseJsonString(json['id']),
      limitAmount: parseJsonDouble(json['limitAmount']),
      spentAmount: parseJsonDouble(json['spentAmount']),
      month: parseJsonInt(json['month']),
      year: parseJsonInt(json['year']),
      categoryId: parseJsonString(json['categoryId']),
      category: json['category'] != null ? Category.fromJson(json['category']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'limitAmount': limitAmount,
      'month': month,
      'year': year,
      if (categoryId.isNotEmpty) 'categoryId': categoryId,
    };
  }
}
