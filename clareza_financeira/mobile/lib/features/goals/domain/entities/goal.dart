import 'package:clareza_financeira/core/utils/json_parsers.dart';

class Goal {
  final String id;
  final String name;
  final double targetAmount;
  final double currentAmount;
  final DateTime? targetDate;

  Goal({
    required this.id,
    required this.name,
    required this.targetAmount,
    required this.currentAmount,
    this.targetDate,
  });

  Goal copyWith({
    String? id,
    String? name,
    double? targetAmount,
    double? currentAmount,
    DateTime? targetDate,
  }) {
    return Goal(
      id: id ?? this.id,
      name: name ?? this.name,
      targetAmount: targetAmount ?? this.targetAmount,
      currentAmount: currentAmount ?? this.currentAmount,
      targetDate: targetDate ?? this.targetDate,
    );
  }

  double get progress => (currentAmount / targetAmount).clamp(0.0, 1.0);
  double get remainingAmount => targetAmount - currentAmount;

  factory Goal.fromJson(Map<String, dynamic> json) {
    return Goal(
      id: parseJsonString(json['id']),
      name: parseJsonString(json['name'] ?? json['title']),
      targetAmount: parseJsonDouble(json['targetAmount']),
      currentAmount: parseJsonDouble(json['currentAmount']),
      targetDate: parseJsonDate(json['targetDate'] ?? json['deadline']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': name,
      'targetAmount': targetAmount,
      'currentAmount': currentAmount,
      if (targetDate != null) 'deadline': targetDate!.toIso8601String(),
    };
  }
}
