import 'package:flutter/material.dart';
import 'package:clareza_financeira/core/demo/demo_data.dart';
import 'package:clareza_financeira/features/dashboard/data/services/dashboard_service.dart';
import 'package:clareza_financeira/features/dashboard/domain/entities/dashboard_summary.dart';
import 'package:clareza_financeira/features/insights/domain/entities/insight.dart';

enum DashboardState { initial, loading, success, error }

class DashboardProvider with ChangeNotifier {
  final DashboardService _dashboardService;

  DashboardProvider(this._dashboardService);

  DashboardState _state = DashboardState.initial;
  DashboardSummary? _summary;
  List<Insight> _insights = [];
  String? _errorMessage;

  // Getters
  DashboardState get state => _state;
  DashboardSummary? get summary => _summary;
  List<Insight> get insights => _insights;
  String? get errorMessage => _errorMessage;

  Future<void> fetchDashboardData() async {
    _state = DashboardState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _summary = await _dashboardService.getSummary();
      _state = DashboardState.success;
      notifyListeners();
      
      try {
        _insights = await _dashboardService.getInsights();
        if (_insights.isEmpty) {
          _insights = DemoData.insights;
        }
        notifyListeners();
      } catch (_) {
        _insights = DemoData.insights;
        notifyListeners();
      }
    } catch (e) {
      _summary = DemoData.dashboardSummary;
      _insights = DemoData.insights;
      _state = DashboardState.success;
    } finally {
      notifyListeners();
    }
  }
}
