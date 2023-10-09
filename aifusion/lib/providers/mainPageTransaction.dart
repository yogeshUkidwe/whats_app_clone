import 'package:flutter/material.dart';
import 'dart:convert' as convert;
import 'package:http/http.dart' as http;
import '../models/AIMaindomain.dart';
import '../models/subDomain.dart';
class MainPageTransaction with ChangeNotifier {
  List<subMenuItem> subMenuList = [];
  List<AIMaindomain> menuList = [];
  Future<void> fetchSubMenuItems() async {
    final response = await http.get(Uri.parse(
        "https://script.google.com/macros/s/AKfycbxIvFhXGmSIWRY4H4EBcEvGMXDMMgB5vDT-MAxS1k1Yv3HHnNjfw-825Yd90wih-Wsf/exec"));
    var jsonProspectList = convert.jsonDecode(response.body);

    if (response.statusCode == 200) {
      final List<subMenuItem> tempSevaList = [];
      jsonProspectList.forEach((element) {
        tempSevaList.add(subMenuItem.fromJson(element));
      });


      subMenuList = tempSevaList;
      print(subMenuList.length);
    } else {
      throw Exception('Failed to load menu items');
    }
  }
  Future<void> fetchMenuItems() async {
    final response = await http.get(Uri.parse(
        "https://script.google.com/macros/s/AKfycbzdCBgDJXgZitn4gJyP4crBHzzcoZblu4tNeOCWI_wXWz1G8vvJV1mOwydzCoQpTjAT/exec"));
    var jsonProspectList = convert.jsonDecode(response.body);

    if (response.statusCode == 200) {
      final List<AIMaindomain> tempSevaList = [];
      jsonProspectList.forEach((element) {
        tempSevaList.add(AIMaindomain.fromJson(element));
      });

      for (var mainMenu in tempSevaList) {
        mainMenu.subMenuList = [];
        for (var subMenu in subMenuList) {


          if (mainMenu.id == subMenu.menuId) {
            print(subMenu.menuId);
            mainMenu.subMenuList.add(subMenu);
          }
        }
      }
      menuList = tempSevaList;
      print(menuList.length);
    } else {
      throw Exception('Failed to load menu items');
    }
  }
  void setExpanded(int index) {
    print(index);
    menuList[index].isExpanded = !menuList[index].isExpanded;
    notifyListeners();
  }

}