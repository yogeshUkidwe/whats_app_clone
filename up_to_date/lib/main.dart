import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:up_to_date/json/create_budget_json.dart';
import 'package:up_to_date/pages/root.dart';

import 'json/mainMenuTrans.dart';

void main() async {
  runApp(MultiProvider(
    providers: [
      Provider(create: (_) => UsersSheetsApi()),Provider(create: (_) => MenuTransaction())
    ],
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RootApp(),
    ),
  ));
}
