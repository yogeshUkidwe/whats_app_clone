import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:up_to_date/json/create_budget_json.dart';
import 'package:up_to_date/json/daily_json.dart';
import 'package:up_to_date/json/day_month.dart';
import 'package:up_to_date/model/transaction.dart';
import 'package:up_to_date/theme/colors.dart';
import 'package:marquee/marquee.dart';
import 'ChatScreen.dart';

class DailyPage extends StatefulWidget {
  @override
  _DailyPageState createState() => _DailyPageState();
}

class _DailyPageState extends State<DailyPage>
    with SingleTickerProviderStateMixin {
  var totalAmount = 0;
  int activeDay = DateTime.now().day;

  List<Transaction> costList = [];

  late List _selectedEvents;
  late TabController _tabController;
  int _currentIndex = 0;
  @override
  void initState() {

    List.generate(1000, (index) {
      final now = DateTime.now();

      final date = now.subtract(Duration(days: index));
      costList = Provider.of<UsersSheetsApi>(context, listen: false)
          .getListTransactionAsDate(date);
      if (costList.isNotEmpty) {
        Provider.of<UsersSheetsApi>(context, listen: false)
            .dateList
            .add(costList[0].dateTime);
      }
    });

    costList = [];
    // TODO: implement initState
    _tabController = TabController(
        length:
            Provider.of<UsersSheetsApi>(context, listen: false).dateList.length,
        initialIndex: _currentIndex,
        vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(color: white, boxShadow: [
            BoxShadow(
              color: grey.withOpacity(0.01),
              spreadRadius: 10,
              blurRadius: 3,
            )
          ]),
          child: Padding(
            padding: EdgeInsets.only(top: 60, right: 20, bottom: 25, left: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      "Daily Transaction ",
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
              ],
            ),
          ),
        ),
        SizedBox(
          height: 30,
        ),
        Container(
          width: size.width * 0.9,
          color: Colors
              .purple.shade100, // Customize the color of the tab bar if needed
          child: Row(
            children: [
              IconButton(
                icon: Icon(Icons.arrow_back),
                onPressed: _previousDay,
              ),
              Expanded(
                child: TabBar(
                  indicatorColor: Colors.black, labelColor: Colors.black,
                  labelStyle: TextStyle(fontWeight: FontWeight.w600),
                  isScrollable: true, // Make the tab bar scrollable
                  controller: _tabController,
                  tabs: List.generate(
                      Provider.of<UsersSheetsApi>(context, listen: false)
                          .dateList
                          .length, (index) {
                    final now = DateTime.now();
                    final date =
                        Provider.of<UsersSheetsApi>(context, listen: false)
                            .dateList[index];
                    final dayOfWeek =
                        DateFormat.E().format(date); // Get the day of the week
                    final dayOfMonth =
                        DateFormat.d().format(date); // Get the day of the month
                    final month = DateFormat.MMM()
                        .format(date); // Get the month abbreviation

                    return Tab(
                      text: "$dayOfWeek, $dayOfMonth $month",
                    );
                  }),
                ),
              ),
              IconButton(
                icon: Icon(Icons.arrow_forward),
                onPressed: _nextDay,
              ),
            ],
          ),
        ),
        SizedBox(
          height: 15,
        ),
        SizedBox(
          height: 10,
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: List.generate(
                Provider.of<UsersSheetsApi>(context, listen: false)
                    .dateList
                    .length, (index) {
              final now1 = DateTime.now();
              final date1 = Provider.of<UsersSheetsApi>(context, listen: false)
                  .dateList[index];
              costList = [];
              costList = Provider.of<UsersSheetsApi>(context, listen: false)
                  .getListTransactionAsDate(date1);
              var monylytotalgetTotal =
                  Provider.of<UsersSheetsApi>(context, listen: false)
                      .getTotalBudgetCostForMonth([], date1.year, date1.month);
              if (costList.isNotEmpty) {
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: RichText(
                                text: TextSpan(
                                  style: DefaultTextStyle.of(context).style,
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'Month :- ',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    TextSpan(
                                      text: monylytotalgetTotal.toString(),
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: RichText(
                                text: TextSpan(
                                  style: DefaultTextStyle.of(context).style,
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: 'Total :- ',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    TextSpan(
                                      text: Provider.of<UsersSheetsApi>(context,
                                              listen: false)
                                          .getTotalBudgetCost(costList)
                                          .toString(),
                                      style: TextStyle(
                                        color: Colors.blue,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ]),
                      Padding(
                          padding: const EdgeInsets.only(left: 20, right: 20),
                          child: Column(
                              children: List.generate(costList.length, (index) {
                            return Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      width: (size.width - 40) * 0.7,
                                      child: Row(
                                        children: [
                                          Container(
                                              width: 50,
                                              height: 50,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: costList[index]
                                                            .budgetType ==
                                                        "exp"
                                                    ? red.withOpacity(0.2)
                                                    : Colors.green
                                                        .withOpacity(0.2),
                                              ),
                                              child: CircleAvatar(
                                                radius: 30.0,
                                                backgroundImage: NetworkImage(
                                                    "${costList[index].imageUrl}"),
                                                backgroundColor:
                                                    Colors.transparent,
                                              )),
                                          SizedBox(width: 15),
                                          Container(
                                            width: (size.width - 90) * 0.5,
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  costList[index].budgetName,
                                                  style: TextStyle(
                                                      fontSize: 15,
                                                      color: black,
                                                      fontWeight:
                                                          FontWeight.w500),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                SizedBox(height: 5),
                                                Text(
                                                  DateFormat('dd-MM-yyyy')
                                                      .format(costList[index]
                                                          .dateTime),
                                                  style: TextStyle(
                                                      fontSize: 12,
                                                      color: black
                                                          .withOpacity(0.5),
                                                      fontWeight:
                                                          FontWeight.w400),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    Container(
                                      width: (size.width - 40) * 0.3,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Text(
                                            costList[index].budgetCost,
                                            style: TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 15,
                                                color: costList[index]
                                                            .budgetType ==
                                                        "exp"
                                                    ? Colors.red
                                                    : Colors.green),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.only(left: 65, top: 8),
                                  child: Divider(
                                    thickness: 0.8,
                                  ),
                                )
                              ],
                            );
                          }))),
                      SizedBox(
                        height: 20,
                      ),
                    ],
                  ),
                );
              } else {
                return Container();
              }
            }),
          ),
        ),
      ],
    );
  }

  getBody() {
    var size = MediaQuery.of(context).size;

    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(color: white, boxShadow: [
              BoxShadow(
                color: grey.withOpacity(0.01),
                spreadRadius: 10,
                blurRadius: 3,
              )
            ]),
            child: Padding(
              padding:
                  EdgeInsets.only(top: 60, right: 20, bottom: 25, left: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        "Daily Transaction ",
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: black),
                      ),
                      Icon(Icons.search)
                    ],
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(right: 80),
                          child: Text(
                            "Total",
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: black.withOpacity(0.4)),
                          ),
                        ),
                        Spacer(),
                        Text(
                          "0",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: black),
                        )
                      ])
                ],
              ),
            ),
          ),
          SizedBox(
            height: 30,
          ),
          Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: Column(
                  children: List.generate(costList.length, (index) {
                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: (size.width - 40) * 0.7,
                          child: Row(
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: costList[index].budgetType == "exp"
                                      ? red.withOpacity(0.2)
                                      : Colors.green.withOpacity(0.2),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.search,
                                  ),
                                ),
                              ),
                              SizedBox(width: 15),
                              Container(
                                width: (size.width - 90) * 0.5,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      costList[index].budgetName,
                                      style: TextStyle(
                                          fontSize: 15,
                                          color: black,
                                          fontWeight: FontWeight.w500),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      DateFormat('dd-MM-yyyy')
                                          .format(costList[index].dateTime),
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: black.withOpacity(0.5),
                                          fontWeight: FontWeight.w400),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        Container(
                          width: (size.width - 40) * 0.3,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                costList[index].budgetCost,
                                style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                    color: costList[index].budgetType == "exp"
                                        ? Colors.red
                                        : Colors.green),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 65, top: 8),
                      child: Divider(
                        thickness: 0.8,
                      ),
                    )
                  ],
                );
              }))),
          SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }

  void _nextDay() {
    if (_currentIndex < 364) {
      setState(() {
        _currentIndex++;
        _tabController.animateTo(_currentIndex);
      });
    }
  }

  void _previousDay() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
        _tabController.animateTo(_currentIndex);
      });
    }
  }
}
