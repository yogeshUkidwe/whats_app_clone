class subMenuItem {
  final String id;
  final String menuId;
  final bool recommended;
  final String subMenuName;
  final String link;
  final String imageLink;
  final String mainMenu;

  subMenuItem(
      {required this.id,
        required this.menuId,
        required this.recommended,
        required this.subMenuName,
        required this.link,
        required this.imageLink,
        required this.mainMenu});

  factory subMenuItem.fromJson(Map<String, dynamic> json) {
    return subMenuItem(
        id: "${json['id']}",
        menuId: "${json['menuId']}",
        recommended: false,
        subMenuName: "${json['subMenuName']}",
        link: "${json['link']}",
        imageLink: "${json['imageLink']}",
        mainMenu: "${json['mainMenu']}");
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'menuId': menuId,
      'recommended': recommended,
      'subMenuName': subMenuName,
      'link': link,
      'imageLink': imageLink,
      'mainMenu': mainMenu
    };
  }
}
