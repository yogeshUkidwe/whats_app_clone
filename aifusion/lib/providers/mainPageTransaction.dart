import 'package:flutter/material.dart';

import '../models/AIMaindomain.dart';
import '../models/subDomain.dart';
class MainPageTransaction with ChangeNotifier {
  List<subMenuItem> subMenuList = [];
  List<AIMaindomain> menuList = [];
  Future<void> fetchMenuItems() async {
    final response = await http.get(Uri.parse(
        "https://script.google.com/macros/s/AKfycbxR5wHCLpuqMxOPdUgnZSf2AKVQg0jzSRt4Vsgv12MMNOagvBFkacSyVg8j7TAzCBWBLQ/exec"));
    var jsonProspectList = convert.jsonDecode(response.body);

    if (response.statusCode == 200) {
      final List<MenuItemAffiliate> tempSevaList = [];
      jsonProspectList.forEach((element) {
        tempSevaList.add(MenuItemAffiliate.fromJson(element));
      });

      for (var mainMenu in tempSevaList) {
        mainMenu.subMenuList = [];
        for (var subMenu in subMenuList) {
          if (mainMenu.id == subMenu.menuId) {
            mainMenu.subMenuList.add(subMenu);
          }
        }
      }
      menuList = tempSevaList;
    } else {
      throw Exception('Failed to load menu items');
    }
  }
  void setExpanded(int index) {
    menuList[index].isExpanded = !menuList[index].isExpanded;
    notifyListeners();
  }

}