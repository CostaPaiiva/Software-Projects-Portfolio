class CategoryExpense {
  final String categoryName;
  final double totalAmount;

  CategoryExpense({required this.categoryName, required this.totalAmount});

  factory CategoryExpense.fromJson(Map<String, dynamic> json) {
    return CategoryExpense(
      categoryName: json['categoryName'],
      totalAmount: (json['totalAmount'] as num).toDouble(),
    );
  }
}

