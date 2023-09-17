import 'package:flutter/material.dart';
import 'package:flutter_icons/flutter_icons.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:provider/provider.dart';
import 'package:up_to_date/json/create_budget_json.dart';
import 'package:up_to_date/theme/colors.dart';

import '../model/transaction.dart';

class CreateBudgetPage extends StatefulWidget {
  @override
  _CreateBudgetPageState createState() => _CreateBudgetPageState();
}

class _CreateBudgetPageState extends State<CreateBudgetPage> {
  int activeCategory = 0;
  List<bool> isSelected;
  TextEditingController _budgetName =
      TextEditingController(text: categories[0]['name']);
  TextEditingController _budgetCost = TextEditingController();
  FocusNode _donatorNameFocusNode = FocusNode();
  FocusNode _beginerNameFocusNode = FocusNode();
  @override
  void initState() {
    isSelected = [true, false];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: grey.withOpacity(0.05),
        ),
        backgroundColor: grey.withOpacity(0.05),
        body: getExpenseBody(),
      ),
    );
  }

  Widget getExpenseBody() {
    var size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(color: white, boxShadow: [
              BoxShadow(
                  color: grey.withOpacity(0.01),
                  spreadRadius: 10,
                  blurRadius: 3)
            ]),
            child: Padding(
              padding: const EdgeInsets.only(
                  top: 60, right: 20, left: 20, bottom: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Expense Transaction ",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: black),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      Transaction transaction = Transaction(
                          id: 11,
                          budgetName: _budgetName.text,
                          budgetCost: _budgetCost.text,
                          budgetType: "exp",
                          dateTime: DateTime.now(),
                          name: 'Yogesh Ukidwe');
                      Provider.of<UsersSheetsApi>(context, listen: false)
                          .createBudget(transaction);
                      final snackBar = SnackBar(
                        content: const Text('Transaction added'),
                        action: SnackBarAction(
                          label: 'Undo',
                          onPressed: () {
                            // Some code to undo the change.
                          },
                        ),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(snackBar);
                    },
                    icon: Icon(
                      Icons.save,
                      color: white,
                    ),
                    label: Text("Save"),
                  )
                ],
              ),
            ),
          ),
          SizedBox(
            height: 30,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ToggleButtons(
              borderColor: Colors.black,
              fillColor: Colors.blueGrey,
              borderWidth: 2,
              selectedBorderColor: Colors.black,
              selectedColor: Colors.white,
              borderRadius: BorderRadius.circular(0),
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Icon(
                        Icons.monetization_on_sharp,
                        color: Colors.green,
                      ),
                      Text(
                        'Expanse',
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Icon(
                        Icons.monetization_on_sharp,
                        color: Colors.red,
                      ),
                      Text(
                        'Income',
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ],
              onPressed: (int index) {
                setState(() {
                  for (int i = 0; i < isSelected.length; i++) {
                    isSelected[i] = i == index;
                  }
                });
              },
              isSelected: isSelected,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Budget name ",
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: black.withOpacity(0.6))),
                TextField(
                  controller: _budgetName,
                  cursorColor: black,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                      border: InputBorder.none, hintText: "Enter Name"),
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: size.width - 140,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Enter amount",
                              style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: black.withOpacity(0.6))),
                          TypeAheadFormField(
                            textFieldConfiguration: TextFieldConfiguration(
                                focusNode: _beginerNameFocusNode,
                                onSubmitted: (_) {
                                  FocusScope.of(context)
                                      .requestFocus(_donatorNameFocusNode);
                                },
                                controller: _budgetName,
                                decoration: InputDecoration(
                                  labelText: 'Enter/Select title of name',
                                  border: InputBorder.none,
                                )),
                            suggestionsCallback: (pattern) {
                              // return UsersSheetsApi.getBeginnerNameSuggestions(
                              //     pattern);
                            },
                            itemBuilder: (context, suggestion) {
                              return ListTile(
                                title: Text(suggestion.toString()),
                              );
                            },
                            transitionBuilder:
                                (context, suggestionsBox, controller) {
                              return suggestionsBox;
                            },
                            onSuggestionSelected: (suggestion) {
                              _budgetName.text = suggestion.toString();
                            },
                            validator: (value) {
                              if (value.isEmpty) {
                                return 'please Select/Enter Donor name';
                              }
                            },
                          ),
                          TextField(
                            controller: _budgetCost,
                            cursorColor: black,
                            style: TextStyle(
                                fontSize: 17, fontWeight: FontWeight.bold),
                            decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "Enter Budget Cost"),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 15,
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget getIncomeBody() {
    var size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(color: white, boxShadow: [
              BoxShadow(
                  color: grey.withOpacity(0.01),
                  spreadRadius: 10,
                  blurRadius: 3)
            ]),
            child: Padding(
              padding: const EdgeInsets.only(
                  top: 60, right: 20, left: 20, bottom: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Income Transaction ",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: black),
                  ),
                  Icon(AntDesign.search1)
                ],
              ),
            ),
          ),
          SizedBox(
            height: 30,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Text(
              "Choose Category",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: black.withOpacity(0.5)),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
                children: List.generate(categories.length, (index) {
              return GestureDetector(
                onDoubleTap: () {},
                onTap: () {
                  setState(() {
                    activeCategory = index;
                    _budgetName.text = categories[index]['name'];
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.only(left: 10, top: 20),
                  child: Container(
                    margin: EdgeInsets.only(left: 10),
                    width: 150,
                    height: 170,
                    decoration: BoxDecoration(
                        border: Border.all(
                            color: activeCategory == index
                                ? primary
                                : Colors.transparent,
                            width: activeCategory == index ? 2 : 0),
                        borderRadius: BorderRadius.circular(12),
                        color: white,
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
                              shape: BoxShape.circle,
                              color: grey.withOpacity(0.15),
                            ),
                            child: Image.asset(
                              categories[index]['icon'],
                              width: 30,
                              height: 30,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Text(
                            categories[index]['name'],
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 20),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              );
            })),
          ),
          SizedBox(
            height: 50,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Budget name ",
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: black.withOpacity(0.6))),
                TextField(
                  controller: _budgetName,
                  cursorColor: black,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                      border: InputBorder.none, hintText: "Enter Budget Name"),
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: size.width - 140,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Enter amount",
                              style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: black.withOpacity(0.6))),
                          TextField(
                            controller: _budgetCost,
                            cursorColor: black,
                            style: TextStyle(
                                fontSize: 17, fontWeight: FontWeight.bold),
                            decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "Enter Budget Cost"),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 15,
                    ),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                          color: primary,
                          borderRadius: BorderRadius.circular(15)),
                      child: IconButton(
                        onPressed: () {
                          Transaction transaction = Transaction(
                              id: 11,
                              budgetName: _budgetName.text,
                              budgetCost: _budgetCost.text,
                              budgetType: "inc",
                              dateTime: DateTime.now());
                          Provider.of<UsersSheetsApi>(context, listen: false)
                              .submitForm(transaction);
                          // UsersSheetsApi.insertTransaction(
                          //     _budgetName.text, _budgetCost.text, 'inc');
                          final snackBar = SnackBar(
                            content: const Text('Transaction added'),
                            action: SnackBarAction(
                              label: 'Undo',
                              onPressed: () {
                                // Some code to undo the change.
                              },
                            ),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        },
                        icon: Icon(
                          Icons.arrow_forward,
                          color: white,
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget getWorkBody() {
    var size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(color: white, boxShadow: [
              BoxShadow(
                  color: grey.withOpacity(0.01),
                  spreadRadius: 10,
                  blurRadius: 3)
            ]),
            child: Padding(
              padding: const EdgeInsets.only(
                  top: 60, right: 20, left: 20, bottom: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Create Transaction",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: black),
                  ),
                  Icon(AntDesign.search1)
                ],
              ),
            ),
          ),
          SizedBox(
            height: 30,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Text(
              "Choose Category",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: black.withOpacity(0.5)),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
                children: List.generate(categories.length, (index) {
              return GestureDetector(
                onDoubleTap: () {},
                onTap: () {
                  setState(() {
                    activeCategory = index;
                    _budgetName.text = categories[index]['name'];
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.only(left: 10, top: 20),
                  child: Container(
                    margin: EdgeInsets.only(left: 10),
                    width: 150,
                    height: 170,
                    decoration: BoxDecoration(
                        border: Border.all(
                            color: activeCategory == index
                                ? primary
                                : Colors.transparent,
                            width: activeCategory == index ? 2 : 0),
                        borderRadius: BorderRadius.circular(12),
                        color: white,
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
                              shape: BoxShape.circle,
                              color: grey.withOpacity(0.15),
                            ),
                            child: Image.asset(
                              categories[index]['icon'],
                              width: 30,
                              height: 30,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Text(
                            categories[index]['name'],
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 20),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              );
            })),
          ),
          SizedBox(
            height: 50,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Budget name ",
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: black.withOpacity(0.6))),
                TextField(
                  controller: _budgetName,
                  cursorColor: black,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  decoration: InputDecoration(
                      border: InputBorder.none, hintText: "Enter Budget Name"),
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: size.width - 140,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Enter amount",
                              style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: black.withOpacity(0.6))),
                          TextField(
                            controller: _budgetCost,
                            cursorColor: black,
                            style: TextStyle(
                                fontSize: 17, fontWeight: FontWeight.bold),
                            decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: "Enter Budget Cost"),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 15,
                    ),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                          color: primary,
                          borderRadius: BorderRadius.circular(15)),
                      child: IconButton(
                        onPressed: () {
                          final snackBar = SnackBar(
                            content: const Text('Transaction added'),
                            action: SnackBarAction(
                              label: 'Undo',
                              onPressed: () {
                                // Some code to undo the change.
                              },
                            ),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        },
                        icon: Icon(
                          Icons.arrow_forward,
                          color: white,
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

const gsDateBase = 2209161600 / 86400;
const gsDateFactor = 86400000;

double dateToGsheets(DateTime dateTime, {bool localTime = true}) {
  final offset = dateTime.millisecondsSinceEpoch / gsDateFactor;
  final shift = localTime ? dateTime.timeZoneOffset.inHours / 24 : 0;
  return gsDateBase + offset + shift;
}

DateTime dateFromGsheets(String value, {bool localTime = true}) {
  final date = double.tryParse(value ?? '');
  if (date == null) return null;
  final millis = (date - gsDateBase) * gsDateFactor;
  return DateTime.fromMillisecondsSinceEpoch(millis.toInt(), isUtc: localTime);
}
