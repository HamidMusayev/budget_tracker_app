import '../../domain/entities/budget_entity.dart';

// Data Model - Separation of Concerns
class BudgetModel {
  final String category;
  final double limit;

  const BudgetModel({
    required this.category,
    required this.limit,
  });

  // Factory constructor from domain entity
  factory BudgetModel.fromEntity(BudgetEntity entity) {
    return BudgetModel(
      category: entity.category,
      limit: entity.limit,
    );
  }

  // Convert to domain entity
  BudgetEntity toEntity() {
    return BudgetEntity(
      category: category,
      limit: limit,
    );
  }

  // JSON serialization
  Map<String, dynamic> toJson() => {
        'category': category,
        'limit': limit,
      };

  factory BudgetModel.fromJson(Map<String, dynamic> json) {
    return BudgetModel(
      category: json['category'] as String,
      limit: (json['limit'] as num).toDouble(),
    );
  }
}
