class SubMenuModel {
  String id;
  String mainId;
  String main;
  String subName;
  String imageLink;

  SubMenuModel({required this.id, required this.mainId, required this.main, required this.subName, required this.imageLink});

  // Convert a Budget object to a JSON Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'mainId': mainId,
      'main': main,
      'subName': subName,
      'imageLink': imageLink
    };
  }

  // Create a Budget object from a JSON Map
  factory SubMenuModel.fromJson(Map<String, dynamic> json) {
    return SubMenuModel(
        id: "${json['id']}",
        mainId: "${json['id']}",
        main: "${json['main']}",
        subName: "${json['subName']}",
        imageLink: "${json['imageLink']}");
  }
}
