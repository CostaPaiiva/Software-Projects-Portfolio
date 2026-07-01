import 'package:clareza_financeira/features/categories/domain/entities/category.dart';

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

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      description: (json['description'] ?? json['title'] ?? '') as String,
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse((json['date'] ?? json['transactionDate']) as String),
      type: (json['type'] as String).toLowerCase() == 'income'
          ? TransactionType.income
          : TransactionType.expense,
      categoryId: (json['categoryId'] ?? '') as String,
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
      'categoryId': categoryId.isEmpty ? null : categoryId,
    };
  }
}

