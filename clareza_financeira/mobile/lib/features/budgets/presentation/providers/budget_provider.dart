import 'package:flutter/material.dart';
import 'package:clareza_financeira/features/budgets/data/services/budget_service.dart';
import 'package:clareza_financeira/features/budgets/domain/entities/budget.dart';
import 'package:clareza_financeira/features/categories/data/services/category_service.dart';
import 'package:clareza_financeira/features/categories/domain/entities/category.dart';

enum BudgetState { initial, loading, success, error }

class BudgetProvider with ChangeNotifier {
  final BudgetService _budgetService;
  final CategoryService _categoryService;

  BudgetProvider(this._budgetService, this._categoryService);

  BudgetState _state = BudgetState.initial;
  List<Budget> _budgets = [];
  List<Category> _expenseCategories = [];
  String? _errorMessage;

  // Getters
  BudgetState get state => _state;
  List<Budget> get budgets => _budgets;
  List<Category> get expenseCategories => _expenseCategories;
  String? get errorMessage => _errorMessage;

  Future<void> fetchBudgets({required int month, required int year}) async {
    _state = BudgetState.loading;
    _errorMessage = null;
    notifyListeners();
    try {
      _budgets = await _budgetService.getBudgets(month, year);
      _state = BudgetState.success;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = BudgetState.error;
    } finally {
      notifyListeners();
    }
  }

  Future<void> fetchCategoriesForForm() async {
    try {
      final allCategories = await _categoryService.getCategories();
      _expenseCategories = allCategories.where((c) => c.type == CategoryType.expense).toList();
      notifyListeners();
    } catch (e) {
      // Silently fail or log
    }
  }
  
  Future<bool> addBudget(Budget budget) async {
    _errorMessage = null;
    try {
      await _budgetService.createBudget(budget);
      await fetchBudgets(month: budget.month, year: budget.year);
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateBudget(String id, Budget budget) async {
    _errorMessage = null;
    try {
      await _budgetService.updateBudget(id, budget);
      await fetchBudgets(month: budget.month, year: budget.year);
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteBudget(Budget budget) async {
    try {
      await _budgetService.deleteBudget(budget.id);
      _budgets.removeWhere((b) => b.id == budget.id);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
       notifyListeners();
      return false;
    }
  }
}
