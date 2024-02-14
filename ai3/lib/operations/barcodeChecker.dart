import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

class BarcodeOp with ChangeNotifier {
  String content = "";
  Future<String> createPostFunction(String searchText,String context) async {
    String API_KEY = "AIzaSyAYxDd-lVyUmhSJyCoeRL5lJeEuHrk-nFU";
    content = "";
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
}
