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

  Budget copyWith({
    String? id,
    double? limitAmount,
    double? spentAmount,
    int? month,
    int? year,
    String? categoryId,
    Category? category,
  }) {
    return Budget(
      id: id ?? this.id,
      limitAmount: limitAmount ?? this.limitAmount,
      spentAmount: spentAmount ?? this.spentAmount,
      month: month ?? this.month,
      year: year ?? this.year,
      categoryId: categoryId ?? this.categoryId,
      category: category ?? this.category,
    );
  }

  double get remainingAmount => limitAmount - spentAmount;
  double get percentageUsed {
    if (limitAmount <= 0) {
      return 0.0;
    }

    return (spentAmount / limitAmount).clamp(0.0, 1.0);
  }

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
      if (categoryId.isNotEmpty && !categoryId.startsWith('demo-')) 'categoryId': categoryId,
    };
  }
}
