import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:whatssay/models/ChatModel.dart';
import 'package:whatssay/pages/individualPage.dart';

class CustomCard extends StatelessWidget {
  ChatModel chatModel;
  ChatModel sourceChat;
  CustomCard(this.chatModel,this.sourceChat);
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => IndividualPage(chatModel,sourceChat)));
      },
      child: Column(
        children: [
          Container(
            child: ListTile(
              leading: !chatModel.isGroup
                  ? CircleAvatar(
                      backgroundImage: NetworkImage(chatModel.icon),
                      backgroundColor: Colors.white12,
                      radius: 30,
                    )
                  : CircleAvatar(
                      child: Icon(Icons.groups, color: Colors.black54),
                      backgroundColor: Colors.black12,
                      radius: 30,
                    ),
              title: Text(chatModel.name,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              trailing: Text(chatModel.time),
              subtitle: Row(
                children: [
                  Icon(Icons.done_all),
                  SizedBox(
                    width: 3,
                  ),
                  Expanded(
                      child: Text(
                    chatModel.currentMessage,
                    maxLines: 1,
                  ))
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20, left: 80),
            child: Divider(
              thickness: 1,
            ),
          )
        ],
      ),
    );
  }
}
