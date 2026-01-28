// Domain Entity - Budget
class BudgetEntity {
  final String category;
  final double limit;

  const BudgetEntity({
    required this.category,
    required this.limit,
  });

  BudgetEntity copyWith({
    String? category,
    double? limit,
  }) {
    return BudgetEntity(
      category: category ?? this.category,
      limit: limit ?? this.limit,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BudgetEntity && other.category == category;
  }

  @override
  int get hashCode => category.hashCode;
}
