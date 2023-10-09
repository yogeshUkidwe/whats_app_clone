class MainMenuModel {
  String id;
  String name;
  String totalBudget;
  String budgetAmount;
  String imageLink;

  MainMenuModel(
      {required this.id,
      required this.name,
      required this.totalBudget,
      required this.budgetAmount,
      required this.imageLink});

  // Convert a Budget object to a JSON Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'totalBudget': totalBudget,
      'budgetAmount': budgetAmount,
      'imageLink': imageLink
    };
  }

  // Create a Budget object from a JSON Map
  factory MainMenuModel.fromJson(Map<String, dynamic> json) {
    return MainMenuModel(
      id:  "${json['id']}",
      name: "${json['name']}",
      totalBudget: "${json['totalBudget']}",
      budgetAmount: "${json['budgetAmount']}",
      imageLink: "${json['imageLink']}",
    );
  }
}
