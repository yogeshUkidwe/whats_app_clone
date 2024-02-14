import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:up_to_date/pages/budget_pages.dart';
import 'package:up_to_date/pages/create_budget_page.dart';
import 'package:up_to_date/pages/dailyPage.dart';
import 'package:up_to_date/pages/profile_page.dart';
import 'package:up_to_date/pages/state_page.dart';
import 'package:up_to_date/theme/colors.dart';

import '../json/create_budget_json.dart';
import '../json/mainMenuTrans.dart';
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:up_to_date/pages/budget_pages.dart';
import 'package:up_to_date/pages/create_budget_page.dart';
import 'package:up_to_date/pages/dailyPage.dart';
import 'package:up_to_date/pages/profile_page.dart';
import 'package:up_to_date/pages/state_page.dart';
import 'package:up_to_date/theme/colors.dart';

import '../json/create_budget_json.dart';
import '../json/mainMenuTrans.dart';
// Add comments to explain the purpose of the following code
class RootApp extends StatefulWidget {
  @override
  _RootAppState createState() => _RootAppState();
}

class _RootAppState extends State<RootApp> {
  int pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        // Add comments to explain the purpose of fetching data
        future: fetchData(),
        builder: (context, dataSnapshot) {
          if (dataSnapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else {
            if (dataSnapshot.error != null) {
              return Center(child: Text('An error occurred'));
            } else {
              return getBody();
            }
          }
        },
      ),
      bottomNavigationBar: getFooter(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setTabs(4),
        child: Icon(Icons.add, size: 25),
        backgroundColor: primary,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Future<void> fetchData() async {
    await Provider.of<UsersSheetsApi>(context, listen: false)
        .getTaskFromSheet()
        .then((value) {
      Provider.of<MenuTransaction>(context, listen: false)
          .getMainMenuFromSheet();
      Provider.of<MenuTransaction>(context, listen: false)
          .getSubMenuFromSheet();
      return Provider.of<UsersSheetsApi>(context, listen: false).getResult(
          "",
          "Money");
    });
  }

  Widget getBody() {
    return IndexedStack(
      index: pageIndex,
      children: [
        DailyPage(),
        StatsPage(),
        BudgetPage(),
        ProfilePage(),
        CreateBudgetPage(),
      ],
    );
  }

  Widget getFooter() {
    List<IconData> iconItems = [
      Icons.today,
      Icons.calendar_month_sharp,
      Icons.auto_graph,
      Icons.person,
    ];
    return AnimatedBottomNavigationBar(
      activeColor: primary,
      splashColor: secondary,
      inactiveColor: Colors.black.withOpacity(0.5),
      icons: iconItems,
      activeIndex: pageIndex,
      gapLocation: GapLocation.center,
      notchSmoothness: NotchSmoothness.softEdge,
      leftCornerRadius: 10,
      iconSize: 25,
      rightCornerRadius: 10,
      onTap: setTabs,
    );
  }

  void setTabs(int index) {
    setState(() {
      pageIndex = index;
    });
  }
}


