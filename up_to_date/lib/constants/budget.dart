class Budget {
  String id;
  String name;
  double totalBudget;
  double budgetAmount;

  Budget({
    required this.id,
    required this.name,
    required this.totalBudget,
    required this.budgetAmount,
  });

  // Convert a Budget object to a JSON Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'totalBudget': totalBudget,
      'budgetAmount': budgetAmount,
    };
  }

  // Create a Budget object from a JSON Map
  factory Budget.fromJson(Map<String, dynamic> json) {
    return Budget(
      id: json['id'],
      name: json['name'],
      totalBudget: json['totalBudget'],
      budgetAmount: json['budgetAmount'],
    );
  }
}
