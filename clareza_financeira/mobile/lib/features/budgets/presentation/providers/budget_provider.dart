import 'package:flutter/material.dart';
import 'package:clareza_financeira/core/demo/demo_data.dart';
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
      if (_budgets.isEmpty) {
        _budgets = DemoData.budgets;
      }
      _state = BudgetState.success;
    } catch (e) {
      _budgets = DemoData.budgets;
      _state = BudgetState.success;
    } finally {
      notifyListeners();
    }
  }

  Future<void> fetchCategoriesForForm() async {
    try {
      final allCategories = await _categoryService.getCategories();
      _expenseCategories = allCategories.where((c) => c.type == CategoryType.expense).toList();
      if (_expenseCategories.isEmpty) {
        _expenseCategories = DemoData.categories.where((c) => c.type == CategoryType.expense).toList();
      }
      notifyListeners();
    } catch (e) {
      _expenseCategories = DemoData.categories.where((c) => c.type == CategoryType.expense).toList();
      notifyListeners();
    }
  }
  
  Future<bool> addBudget(Budget budget) async {
    _errorMessage = null;
    try {
      await _budgetService.createBudget(budget);
      await fetchBudgets(month: budget.month, year: budget.year);
      return true;
    } catch (e) {
      _budgets.add(budget.copyWith(id: 'demo-budget-${DateTime.now().millisecondsSinceEpoch}'));
      notifyListeners();
      return true;
    }
  }

  Future<bool> updateBudget(String id, Budget budget) async {
    _errorMessage = null;
    try {
      if (id.startsWith('demo-')) {
        final index = _budgets.indexWhere((item) => item.id == id);
        if (index != -1) {
          _budgets[index] = budget.copyWith(id: id);
        }
        notifyListeners();
        return true;
      }

      await _budgetService.updateBudget(id, budget);
      await fetchBudgets(month: budget.month, year: budget.year);
      return true;
    } catch (e) {
      final index = _budgets.indexWhere((item) => item.id == id);
      if (index != -1) {
        _budgets[index] = budget.copyWith(id: id);
      }
      notifyListeners();
      return true;
    }
  }

  Future<bool> deleteBudget(Budget budget) async {
    try {
      if (budget.id.startsWith('demo-')) {
        _budgets.removeWhere((b) => b.id == budget.id);
        notifyListeners();
        return true;
      }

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
