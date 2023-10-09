class Transaction {
  int id;
  DateTime dateTime;
  String budgetName;
  String budgetCost;
  String budgetType;
  String name;
  String imageUrl;
  String userName;

  Transaction(
      {required this.id,
      required this.dateTime,
      required this.budgetName,
      required this.budgetCost,
      required this.budgetType,
      required this.name,
      required this.imageUrl,
      required this.userName});
  factory Transaction.fromJson(dynamic json) {
    return Transaction(
        id: int.parse("${json['id']}"),
        dateTime: DateTime.parse("${json['Date']}"),
        budgetName: "${json['Budget Name']}",
        budgetCost: "${json['Budget Amount']}",
        budgetType: "${json['Budget Type']}",
        name: "${json['Name']}",
        imageUrl: "${json['imageUrl']}",
        userName: "${json['userName']}");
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
