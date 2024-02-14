import 'package:flutter/material.dart';
import 'package:whatssay/models/ChatModel.dart';

class ButtonCard extends StatefulWidget {
late IconData icon;
late String name;
ButtonCard(this.icon,this.name);


  @override
  State<ButtonCard> createState() => _ContactCardState();
}

class _ContactCardState extends State<ButtonCard> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.green,
          radius: 23,
          child: Icon(widget.icon,color: Colors.white),
        ),
        title: Text(
          widget.name,
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
