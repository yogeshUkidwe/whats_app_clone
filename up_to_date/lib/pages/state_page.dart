import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:up_to_date/json/day_month.dart';
import 'package:up_to_date/theme/colors.dart';
import 'package:up_to_date/widgets/chart.dart';

import '../constants/dateFormats.dart';
import '../json/create_budget_json.dart';
import '../model/transaction.dart';
import 'ChatScreen.dart';

class StatsPage extends StatefulWidget {
  @override
  _StatsPageState createState() => _StatsPageState();
}

class _StatsPageState extends State<StatsPage>
    with SingleTickerProviderStateMixin {
  int activeMonth = 4;
  late TabController _tabController;
  int _currentIndex = 0;
  List<Transaction> costList = [];
  List<String> uniqueMonths = [];

  @override
  void initState() {
    uniqueMonths =
        Provider.of<UsersSheetsApi>(context, listen: false).getUniqueMonths();
    _tabController = TabController(
        length: uniqueMonths.length, initialIndex: _currentIndex, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;

    return Column(
      children: <Widget>[
        Container(
          decoration: BoxDecoration(color: white, boxShadow: [
            BoxShadow(
                color: grey.withOpacity(0.01), spreadRadius: 10, blurRadius: 3)
          ]),
          child: Padding(
            padding:
                const EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 25),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Stats',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: black),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return SizedBox(
                              height: size.height * 0.8,
                              width: size.width * 0.8,
                              child: AlertDialog(
                                title: Text('Search Box'),
                                content: StatefulBuilder(
                                  builder: (BuildContext context,
                                      StateSetter setState) {
                                    return ChatScreen();
                                  },
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: Text('Open Chat'),
                    )
                  ],
                ),
                SizedBox(
                  height: 25,
                ),
                Container(
                  width: size.width * 0.9,
                  color: Colors.green
                      .shade50, // Customize the color of the tab bar if needed
                  child: TabBar(
                    indicatorColor: Colors.black, labelColor: Colors.black,
                    labelStyle: TextStyle(fontWeight: FontWeight.w600),
                    isScrollable: true, // Make the tab bar scrollable
                    controller: _tabController,
                    tabs: List.generate(uniqueMonths.length, (index) {
                      return Tab(
                        text: "${uniqueMonths[index]}",
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: List.generate(uniqueMonths.length, (index) {
              costList = [];
              costList = Provider.of<UsersSheetsApi>(context, listen: false)
                  .getListTransactionAsMonth(
                      dateTimeMonthYear.parseLoose(uniqueMonths[index]));
              var monylytotalgetTotal = Provider.of<UsersSheetsApi>(context,
                      listen: false)
                  .getTotalBudgetCostForMonth([],
                      dateTimeMonthYear.parseLoose(uniqueMonths[index]).year,
                      dateTimeMonthYear.parseLoose(uniqueMonths[index]).month);
              return SingleChildScrollView(
                  child: Column(
                children: [
                  SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20),
                    child: Container(
                      width: double.infinity,
                      height: 250,
                      decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                                color: grey.withOpacity(0.01),
                                spreadRadius: 10,
                                blurRadius: 3)
                          ]),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Stack(children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 10.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Net Balance",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                      color: black.withOpacity(0.5)),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Container(
                                width: size.width - 20,
                                height: 150,
                                child: LineChart(mainData(costList, context)),
                              ),
                            ),
                          )
                        ]),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Wrap(spacing: 20, children: [
                    Container(
                      width: (size.width - 60) / 2,
                      height: 170,
                      decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                                color: grey.withOpacity(0.01),
                                spreadRadius: 10,
                                blurRadius: 3)
                          ]),
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 25.0, right: 25, top: 20, bottom: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                  color: Colors.green, shape: BoxShape.circle),
                              child: Center(
                                child: Icon(
                                  Icons.arrow_downward,
                                  color: white,
                                ),
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Income",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 24,
                                      color: black.withOpacity(0.5)),
                                ),
                                SizedBox(
                                  height: 8,
                                ),
                                Text(
                                  '₹ xxxx',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    Container(
                      width: (size.width - 60) / 2,
                      height: 170,
                      decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                                color: grey.withOpacity(0.01),
                                spreadRadius: 10,
                                blurRadius: 3)
                          ]),
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 25.0, right: 25, top: 20, bottom: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                  color: Colors.red, shape: BoxShape.circle),
                              child: Center(
                                child: Icon(
                                  Icons.arrow_upward,
                                  color: white,
                                ),
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Expense",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 24,
                                      color: black.withOpacity(0.5)),
                                ),
                                SizedBox(
                                  height: 8,
                                ),
                                Text(
                                  '₹ ${monylytotalgetTotal.toString()}',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ])
                ],
              ));
            }),
          ),
        ),
      ],
    );
  }
}
