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
      'categoryId': categoryId.isEmpty ? null : categoryId,
    };
  }
}

