import 'package:flutter/material.dart';
import 'package:clareza_financeira/core/demo/demo_data.dart';
import 'package:clareza_financeira/features/categories/data/services/category_service.dart';
import 'package:clareza_financeira/features/categories/domain/entities/category.dart';
import 'package:clareza_financeira/features/transactions/data/services/transaction_service.dart';
import 'package:clareza_financeira/features/transactions/domain/entities/transaction.dart';

enum TransactionState { initial, loading, success, error }

class TransactionProvider with ChangeNotifier {
  final TransactionService _transactionService;
  final CategoryService _categoryService;

  TransactionProvider(this._transactionService, this._categoryService);

  TransactionState _state = TransactionState.initial;
  List<Transaction> _transactions = [];
  List<Category> _formCategories = [];
  String? _errorMessage;

  // Getters
  TransactionState get state => _state;
  List<Transaction> get transactions => _transactions;
  List<Category> get formCategories => _formCategories;
  String? get errorMessage => _errorMessage;

  Future<void> fetchTransactions({Map<String, String>? filters}) async {
    _state = TransactionState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _transactions = await _transactionService.getTransactions(filters: filters);
      if (_transactions.isEmpty) {
        _transactions = DemoData.transactions;
      }
      _state = TransactionState.success;
    } catch (e) {
      _transactions = DemoData.transactions;
      _state = TransactionState.success;
    } finally {
      notifyListeners();
    }
  }
  
  Future<void> fetchCategoriesForForm() async {
    try {
      _formCategories = await _categoryService.getCategories();
      if (_formCategories.isEmpty) {
        _formCategories = DemoData.categories;
      }
      notifyListeners();
    } catch (e) {
      _formCategories = DemoData.categories;
      notifyListeners();
    }
  }

  Future<bool> addTransaction(Transaction transaction) async {
    _errorMessage = null;
    try {
      await _transactionService.createTransaction(transaction);
      await fetchTransactions(); // Refetch the list
      return true;
    } catch (e) {
      _transactions.insert(0, transaction.copyWith(id: 'demo-tx-${DateTime.now().millisecondsSinceEpoch}'));
      notifyListeners();
      return true;
    }
  }

  Future<bool> updateTransaction(String id, Transaction transaction) async {
    _errorMessage = null;
    try {
      await _transactionService.updateTransaction(id, transaction);
      await fetchTransactions(); // Refetch the list
      return true;
    } catch (e) {
      final index = _transactions.indexWhere((item) => item.id == id);
      if (index != -1) {
        _transactions[index] = transaction.copyWith(id: id);
      }
      notifyListeners();
      return true;
    }
  }

  Future<bool> deleteTransaction(String id) async {
    try {
      if (id.startsWith('demo-')) {
        _transactions.removeWhere((t) => t.id == id);
        notifyListeners();
        return true;
      }

      await _transactionService.deleteTransaction(id);
      _transactions.removeWhere((t) => t.id == id); // Optimistic update
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }
}
