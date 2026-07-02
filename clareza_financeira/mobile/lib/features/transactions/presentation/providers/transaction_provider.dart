import 'package:flutter/material.dart';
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
      _state = TransactionState.success;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = TransactionState.error;
    } finally {
      notifyListeners();
    }
  }
  
  Future<void> fetchCategoriesForForm() async {
    try {
      _formCategories = await _categoryService.getCategories();
      notifyListeners();
    } catch (e) {
      // Handle error silently or log it, as this is for a form dropdown
    }
  }

  Future<bool> addTransaction(Transaction transaction) async {
    _errorMessage = null;
    try {
      await _transactionService.createTransaction(transaction);
      await fetchTransactions(); // Refetch the list
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateTransaction(String id, Transaction transaction) async {
    _errorMessage = null;
    try {
      await _transactionService.updateTransaction(id, transaction);
      await fetchTransactions(); // Refetch the list
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteTransaction(String id) async {
    try {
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
