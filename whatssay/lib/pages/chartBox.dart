import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:whatssay/methods/searchOperations.dart';


class ChatScreen extends StatefulWidget {
  @override
  State createState() => ChatScreenState();
}

class ChatScreenState extends State<ChatScreen> {
  final List<String> messages = [];
  String textOnly = "";
  final TextEditingController messageController = TextEditingController();
  bool isLoading = false;

  void _handleSubmittedMessage() async {
    final messageText = messageController.text;
    if (messageText.isNotEmpty) {
      setState(() {
        messages.add(messageText);
        messageController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: <Widget>[
          Container(
            decoration: BoxDecoration(color: Theme.of(context).cardColor),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: messageController,
                    onSubmitted: (text) async {
                      setState(() {
                        isLoading = true;
                      });
                      textOnly = await Provider.of<SearchOperation>(context, listen: false)
                          .getResult(text,"real data only");
                      setState(() {
                        isLoading = false;
                      });
                      print(textOnly);
                    },
                    decoration:
                    InputDecoration.collapsed(hintText: 'Search here'),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: () async {
                    setState(() {
                      isLoading = true;
                    });
                    textOnly =
                    await Provider.of<SearchOperation>(context, listen: false)
                        .createPostFunction(messageController.text);
                    setState(() {
                      isLoading = false;
                    });
                  },
                ),
              ],
            ),
          ),
          if (isLoading)
            CircularProgressIndicator() // Display a loading indicator
          else
            Divider(),
          Consumer<SearchOperation>(builder: (context, MyBooking, child) {
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                Provider.of<SearchOperation>(context, listen: false).content,
                style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black),
              ),
            );
          })
        ],
      ),
    );
  }
}
