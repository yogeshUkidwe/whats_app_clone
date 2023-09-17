import 'dart:convert';

import 'package:aifusion/models/subDomain.dart';

class AIMaindomain {
  final String id;
  final String menuName;
  final String link;
  final String imageLink;
  final String menuType;
  bool isExpanded;
  List<subMenuItem> subMenuList;

  AIMaindomain(
      {required this.id,
        required this.menuName,
        required this.link,
        required this.imageLink,
        required this.menuType,
        required this.isExpanded,
        required this.subMenuList});

  factory AIMaindomain.fromJson(Map<String, dynamic> json) {

    return AIMaindomain(
        id: "${json['id']}",
        menuName: "${json['menuName']}",
        link: "${json['link']}",
        imageLink: "${json['imageLink']}",
        menuType: "${json['menuType']}",
        isExpanded: false,
        subMenuList: []);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'menuName': menuName,
      'link': link,
      'imageLink': imageLink,
      'menuType': menuType,
      "isExpanded": isExpanded,
      'subMenuList': subMenuList
    };
  }
}
