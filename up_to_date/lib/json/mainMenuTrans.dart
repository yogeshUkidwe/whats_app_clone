import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:up_to_date/model/subMenuModel.dart';
import 'dart:convert' as convert;

import '../model/mainMenuModel.dart';

class MenuTransaction with ChangeNotifier {
  List<MainMenuModel> mainMenuList = [];
  List<SubMenuModel> subMenuList = [];

  Future getMainMenuFromSheet() async {
    var rawData = await http.get(Uri.parse(
        "https://script.google.com/macros/s/AKfycbyMH4aKDj_PGbIc6Ny4Yt-BrDecxs6Y1G-D3jyr_lFww5ahhJSjv7SqYohoRbLyfX13Nw/exec"));
    var jsonProspectList = convert.jsonDecode(rawData.body);
    // taskList = jsonProspectList.map((json) {
    //   print('heredaa');
    //   Task.fromJson(json);
    // });
    final List<MainMenuModel> tempSevaList = [];
    jsonProspectList.forEach((element) {
      tempSevaList.add(MainMenuModel.fromJson(element));
    });
    mainMenuList = tempSevaList;
  }

  Future getSubMenuFromSheet() async {
    var rawData = await http.get(Uri.parse(
        "https://script.google.com/macros/s/AKfycbx265BghzsyEgjWzxPPTAA_tcNwVbe78BVKT4pqKZLcPg42fXmd5k8b_y6unSWPIlrtiQ/exec"));
    var jsonProspectList = convert.jsonDecode(rawData.body);
    // taskList = jsonProspectList.map((json) {
    //   print('heredaa');
    //   Task.fromJson(json);
    // });
    final List<SubMenuModel> tempSevaList = [];
    jsonProspectList.forEach((element) {
      tempSevaList.add(SubMenuModel.fromJson(element));
    });
    subMenuList = tempSevaList;
  }
}
