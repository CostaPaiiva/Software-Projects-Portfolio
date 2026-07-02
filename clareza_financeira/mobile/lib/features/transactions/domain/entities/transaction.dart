import 'package:clareza_financeira/features/categories/domain/entities/category.dart';
import 'package:clareza_financeira/core/utils/json_parsers.dart';

enum TransactionType { income, expense }

class Transaction {
  final String id;
  final String description;
  final double amount;
  final DateTime date;
  final TransactionType type;
  final String categoryId;
  final Category? category; // Can be null if not populated

  Transaction({
    required this.id,
    required this.description,
    required this.amount,
    required this.date,
    required this.type,
    required this.categoryId,
    this.category,
  });

  Transaction copyWith({
    String? id,
    String? description,
    double? amount,
    DateTime? date,
    TransactionType? type,
    String? categoryId,
    Category? category,
  }) {
    return Transaction(
      id: id ?? this.id,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      type: type ?? this.type,
      categoryId: categoryId ?? this.categoryId,
      category: category ?? this.category,
    );
  }

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: parseJsonString(json['id']),
      description: parseJsonString(json['description'] ?? json['title']),
      amount: parseJsonDouble(json['amount']),
      date: parseJsonDate(json['date'] ?? json['transactionDate']) ?? DateTime.now(),
      type: parseJsonString(json['type']).toLowerCase() == 'income'
          ? TransactionType.income
          : TransactionType.expense,
      categoryId: parseJsonString(json['categoryId']),
      category: json['category'] != null ? Category.fromJson(json['category']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': description,
      'description': description,
      'amount': amount,
      'transactionDate': date.toIso8601String(),
      'type': type == TransactionType.income ? 'INCOME' : 'EXPENSE',
      if (categoryId.isNotEmpty && !categoryId.startsWith('demo-')) 'categoryId': categoryId,
    };
  }
}

