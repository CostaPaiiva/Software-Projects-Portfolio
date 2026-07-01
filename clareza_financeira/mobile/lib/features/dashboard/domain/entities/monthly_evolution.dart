class MonthlyEvolution {
  final String month;
  final double totalAmount;

  MonthlyEvolution({required this.month, required this.totalAmount});

  factory MonthlyEvolution.fromJson(Map<String, dynamic> json) {
    return MonthlyEvolution(
      month: json['month'],
      totalAmount: ((json['totalAmount'] ?? json['balance']) as num).toDouble(),
    );
  }
}

