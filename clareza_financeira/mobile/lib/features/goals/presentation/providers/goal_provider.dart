import 'package:flutter/material.dart';
import 'package:clareza_financeira/features/goals/data/services/goal_service.dart';
import 'package:clareza_financeira/features/goals/domain/entities/goal.dart';

enum GoalState { initial, loading, success, error }

class GoalProvider with ChangeNotifier {
  final GoalService _goalService;

  GoalProvider(this._goalService);

  GoalState _state = GoalState.initial;
  List<Goal> _goals = [];
  String? _errorMessage;

  // Getters
  GoalState get state => _state;
  List<Goal> get goals => _goals;
  String? get errorMessage => _errorMessage;

  Future<void> fetchGoals() async {
    _state = GoalState.loading;
    _errorMessage = null;
    notifyListeners();
    try {
      _goals = await _goalService.getGoals();
      _state = GoalState.success;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = GoalState.error;
    } finally {
      notifyListeners();
    }
  }
  
  Future<bool> addGoal(Goal goal) async {
    _errorMessage = null;
    try {
      await _goalService.createGoal(goal);
      await fetchGoals();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateGoal(String id, Goal goal) async {
    _errorMessage = null;
    try {
      await _goalService.updateGoal(id, goal);
      await fetchGoals();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteGoal(String id) async {
    try {
      await _goalService.deleteGoal(id);
      _goals.removeWhere((g) => g.id == id);
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
      return false;
    }
  }
}
