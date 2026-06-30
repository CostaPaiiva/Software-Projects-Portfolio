import 'package:clareza_financeira/features/categories/domain/entities/category.dart';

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
      id: json['id'],
      limitAmount: (json['limitAmount'] as num).toDouble(),
      spentAmount: (json['spentAmount'] as num).toDouble(),
      month: json['month'],
      year: json['year'],
      categoryId: json['categoryId'],
      category: json['category'] != null ? Category.fromJson(json['category']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'limitAmount': limitAmount,
      'month': month,
      'year': year,
      'categoryId': categoryId,
    };
  }
}