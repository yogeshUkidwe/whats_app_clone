import 'package:flutter/material.dart';
import 'package:whatssay/models/ChatModel.dart';

class ContactCard extends StatefulWidget {
  late final ChatModel contact;
  ContactCard({required this.contact});
  @override
  State<ContactCard> createState() => _ContactCardState();
}

class _ContactCardState extends State<ContactCard> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        ListTile(
          leading: Container(
            height: 53,
            width: 50,
            child: Stack(
              children: [
                CircleAvatar(
                  radius: 23,
                  child: CircleAvatar(
                    backgroundImage: NetworkImage(widget.contact.icon),
                    backgroundColor: Colors.white12,
                  ),
                ),
                widget.contact.select
                    ? Positioned(
                        bottom: 4,
                        right: 5,
                        child: CircleAvatar(
                          backgroundColor: Colors.teal,
                          radius: 11,
                          child: Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      )
                    : Container()
              ],
            ),
          ),
          title: Text(
            widget.contact.name,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            widget.contact.status,
            style: TextStyle(fontSize: 13),
          ),
        )
      ],
    );
  }
}
