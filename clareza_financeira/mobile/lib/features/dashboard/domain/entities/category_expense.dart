class CategoryExpense {
  final String categoryName;
  final double totalAmount;

  CategoryExpense({required this.categoryName, required this.totalAmount});

  factory CategoryExpense.fromJson(Map<String, dynamic> json) {
    final category = json['category'] as Map<String, dynamic>?;
    return CategoryExpense(
      categoryName: (json['categoryName'] ?? category?['name'] ?? 'Sem categoria') as String,
      totalAmount: ((json['totalAmount'] ?? json['total']) as num).toDouble(),
    );
  }
}

