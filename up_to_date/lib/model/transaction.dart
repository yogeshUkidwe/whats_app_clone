class Transaction {
  int id;
  DateTime dateTime;
  String budgetName;
  String budgetCost;
  String budgetType;
  String name;

  Transaction(
      {this.id,
      this.dateTime,
      this.budgetName,
      this.budgetCost,
      this.budgetType,
      this.name});
  factory Transaction.fromJson(dynamic json) {
    return Transaction(
        id: int.parse("${json['id']}"),
        dateTime: DateTime.parse("${json['Date']}"),
        budgetName: "${json['Budget Name']}",
        budgetCost: "${json['Budget Amount']}",
        budgetType: "${json['Budget Type']}",
        name: "${json['Name']}");
  }
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      'Date': dateTime.toIso8601String(),
      'Budget Name': budgetName,
      'Budget Amount': budgetCost,
      'Budget Type': budgetType,
      'Name': name
    };
  }

  String toParams() =>
      "?id=$id&Date=$dateTime&Budget Name=$budgetName&Budget Amount=$budgetCost&Budget Type=$budgetType";
}
