import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;
import 'package:up_to_date/model/transaction.dart';

/// Your google auth credentials
///
/// how to get credentials - https://medium.com/@a.marenkov/how-to-get-credentials-for-google-sheets-456b7e88c430
class UsersSheetsApi with ChangeNotifier {
  List<Transaction> transaction = [];
  List<DateTime> dateList = [];
  String content = "";
  String  subjectContent="";
  static const String URL =
      "https://script.google.com/macros/s/AKfycbzBXB06g_Lwux3LZB4z0Tsm5izXY0vd1BhMHoiWn0LV-lb4SrinYZzohBfPO44bO3GbhA/exec";
  static const STATUS_SUCCESS = "SUCCESS";
  String createBudgetLink =
      'https://script.google.com/macros/s/AKfycbw0GFt3qnggJBP8m6G1cjLDpOmFGcCehQ1LaPa95AlD2pqvg8BfKyQB4G4xPlmDKgm63w/exec';
  UsersSheetsApi();

  Future getTaskFromSheet() async {
    var rawData = await http.get(Uri.parse(
        "https://script.google.com/macros/s/AKfycbxGeNAshldgnot_Fc9sJ58DyvayY-YD-e_Dh6OwrA7Ccow6NlxSXGhAEkt-byF8i0dHkA/exec"));
    var jsonProspectList = convert.jsonDecode(rawData.body);
    // taskList = jsonProspectList.map((json) {
    //   print('heredaa');
    //   Task.fromJson(json);
    // });
    final List<Transaction> tempSevaList = [];
    jsonProspectList.forEach((element) {
      tempSevaList.add(Transaction.fromJson(element));
    });
    transaction = tempSevaList;
    transaction.sort((a, b) => b.dateTime.compareTo(a.dateTime));
  }

  List<Transaction> getCountForDateWiseSort(DateTime selectedDate) {
    final selectedDateOnly =
        DateTime(selectedDate.year, selectedDate.month, selectedDate.day);

    return transaction.where((element) {
      final elementDateOnly = DateTime(
          element.dateTime.year, element.dateTime.month, element.dateTime.day);
      return elementDateOnly.isAtSameMomentAs(selectedDateOnly) &&
          element.budgetType == "exp";
    }).toList();
  }

  List<String> getUniqueMonths() {
    Set<String> uniqueMonths = Set<String>();

    for (DateTime date in dateList) {
      String month =
          DateFormat.MMM().format(date); // Get the moonth in short format
      String year = DateFormat.y().format(date);
      DateFormat displayFormat = DateFormat('MMM yyyy');
      // Get the year

      uniqueMonths.add(DateFormat('MMM yyyy')
          .format(date)); // Combine month and year as a string
    }

    return uniqueMonths.toList();
  }
  Future<String> getResult(String searchText, String context) async {
    String API_KEY = "AIzaSyAYxDd-lVyUmhSJyCoeRL5lJeEuHrk-nFU";
     subjectContent = "";
    final String apiUrl =
        'https://generativelanguage.googleapis.com/v1beta3/models/chat-bison-001:generateMessage?key=${API_KEY}';
    final Map<String, String> headers = {
      'Content-Type': 'application/json',
    };

    final Map<String, dynamic> data = {
      "prompt": {
        "context": context,
        "examples": [],
        "messages": [
          {"content": searchText}
        ],
      },
      "temperature": 0.25,
      "top_k": 40,
      "top_p": 0.95,
      "candidate_count": 1,
    };

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: headers,
        body: jsonEncode(data),
      );

      if (response.statusCode == 200) {
        // Successful response, you can handle the response data here.
        print("Response: ${response.body}");

        final Map<String, dynamic> responseData = jsonDecode(response.body);
        final List<dynamic> responseMessages = responseData['candidates'];
        if (responseMessages.isNotEmpty) {
          subjectContent = responseMessages.first['content'];
          print("Response Content: $subjectContent");
          // You can display the content in your app as needed.
        } else {
          print("No message content found in response.");
        }
        notifyListeners();
      } else {
        // Handle error or non-200 status code here.
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      // Handle any exceptions that may occur during the request.
      print("Error: $e");
    }

    return subjectContent;
  }
  Future<String> createPostFunction(String searchText) async {
    String API_KEY = "AIzaSyAYxDd-lVyUmhSJyCoeRL5lJeEuHrk-nFU";
    content = "";
    final String apiUrl =
        'https://generativelanguage.googleapis.com/v1beta3/models/chat-bison-001:generateMessage?key=${API_KEY}';
    final Map<String, String> headers = {
      'Content-Type': 'application/json',
    };

    final Map<String, dynamic> data = {
      "prompt": {
        "context": "Anything",
        "examples": [],
        "messages": [
          {"content": searchText}
        ],
      },
      "temperature": 0.25,
      "top_k": 40,
      "top_p": 0.95,
      "candidate_count": 1,
    };

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: headers,
        body: jsonEncode(data),
      );

      if (response.statusCode == 200) {
        // Successful response, you can handle the response data here.
        print("Response: ${response.body}");

        final Map<String, dynamic> responseData = jsonDecode(response.body);
        final List<dynamic> responseMessages = responseData['candidates'];
        if (responseMessages.isNotEmpty) {
            content = responseMessages.first['content'];
          print("Response Content: $content");
          // You can display the content in your app as needed.
        } else {
          print("No message content found in response.");
        }
        notifyListeners();
      } else {
        // Handle error or non-200 status code here.
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      // Handle any exceptions that may occur during the request.
      print("Error: $e");
    }

    return content;
  }

  List<Transaction> getListTransactionAsMonth(DateTime selectedDate) {
    // Create a set to store unique dates
    final uniqueDates = <DateTime>{};

    return transaction.where((element) {
      final elementDateOnly = DateTime(
          element.dateTime.year, element.dateTime.month, element.dateTime.day);
      final selectedDateOnly =
          DateTime(selectedDate.year, selectedDate.month, element.dateTime.day);

      // Check if the date is unique
      if (uniqueDates.contains(elementDateOnly)) {
        return false;
      } else {
        uniqueDates.add(elementDateOnly);
        return elementDateOnly.isAtSameMomentAs(selectedDateOnly) &&
            element.budgetType == "exp";
      }
    }).toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  List<Transaction> getListTransactionAsDate(DateTime selectedDate) {
    final selectedDateOnly =
        DateTime(selectedDate.year, selectedDate.month, selectedDate.day);

    return transaction.where((element) {
      final elementDateOnly = DateTime(
          element.dateTime.year, element.dateTime.month, element.dateTime.day);
      return elementDateOnly.isAtSameMomentAs(selectedDateOnly) &&
          element.budgetType == "exp";
    }).toList();
  }

  double getTotalBudgetCost(List<Transaction> transactions) {
    return transactions.fold(0.0, (double total, Transaction transaction) {
      return total + double.parse(transaction.budgetCost);
    });
  }

  double getTotalBudgetCostForMonth(
      List<Transaction> transactions, int year, int month) {
    // Filter transactions for the specified year and month
    List<Transaction> filteredTransactions = transaction.where((transaction) {
      DateTime transactionDate = transaction.dateTime;
      return transactionDate.year == year &&
          transactionDate.month == month &&
          transaction.budgetType == "exp";
    }).toList();

    // Calculate the total budget cost for the filtered transactions
    double totalBudgetCost =
        filteredTransactions.fold(0.0, (double total, Transaction transaction) {
      return total + double.parse(transaction.budgetCost);
    });

    return totalBudgetCost;
  }

  Future<void> createBudget(Transaction transaction) async {
    // Create an instance of Transaction and populate it with data

    final response = await http.post(
      Uri.parse(createBudgetLink),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(transaction.toJson()), // Call toJson() on the instance
    );

    if (response.statusCode == 200) {
      // Budget created successfully
    } else {
      throw Exception('Failed to create budget');
    }
  }

  void submitForm(Transaction transaction) async {
    try {
      await http.get(Uri.parse(URL + transaction.toParams())).then((response) {
        // callback(convert.jsonDecode(response.body)['status']);
      });
    } catch (e) {
      print(e);
    }
  }
}

const List categories = [
  {"name": "Auto", "icon": "assets/images/auto.png"},
  {"name": "Bank", "icon": "assets/images/bank.png"},
  {"name": "Cash", "icon": "assets/images/cash.png"},
  {"name": "Charity", "icon": "assets/images/charity.png"},
  {"name": "Eating", "icon": "assets/images/eating.png"},
  {"name": "Gift", "icon": "assets/images/gift.png"},
  {"name": "Add", "icon": "assets/images/add.jpg"}
];
const gsDateBase = 2209161600 / 86400;
const gsDateFactor = 86400000;

double dateToGsheets(DateTime dateTime, {bool localTime = true}) {
  final offset = dateTime.millisecondsSinceEpoch / gsDateFactor;
  final shift = localTime ? dateTime.timeZoneOffset.inHours / 24 : 0;
  return gsDateBase + offset + shift;
}

DateTime dateFromGsheets(String value, {bool localTime = true}) {
  final date = double.tryParse(value ?? '');

  final millis = (date! - gsDateBase) * gsDateFactor;
  return DateTime.fromMillisecondsSinceEpoch(millis.toInt(), isUtc: localTime);
}
