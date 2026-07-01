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

  double get progress => (currentAmount / targetAmount).clamp(0.0, 1.0);
  double get remainingAmount => targetAmount - currentAmount;

  factory Goal.fromJson(Map<String, dynamic> json) {
    return Goal(
      id: json['id'],
      name: (json['name'] ?? json['title']) as String,
      targetAmount: (json['targetAmount'] as num).toDouble(),
      currentAmount: (json['currentAmount'] as num).toDouble(),
      targetDate: json['targetDate'] != null
          ? DateTime.parse(json['targetDate'])
          : json['deadline'] != null
              ? DateTime.parse(json['deadline'])
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': name,
      'targetAmount': targetAmount,
      'currentAmount': currentAmount,
      'deadline': targetDate?.toIso8601String(),
    };
  }
}
