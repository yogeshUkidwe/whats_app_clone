import 'package:flutter/material.dart';
import 'package:whatssay/models/ChatModel.dart';

class AvatarCard extends StatelessWidget {
  late ChatModel chatModel;
  AvatarCard({required this.chatModel});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 23,
                child: CircleAvatar(
                  backgroundImage: NetworkImage(chatModel.icon),
                  backgroundColor: Colors.white12,
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: CircleAvatar(
                  backgroundColor: Colors.grey,
                  radius: 11,
                  child: Icon(
                    Icons.clear,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: 2,
          ),
          Text(
            chatModel.name,
            style: TextStyle(fontSize: 12),
          )
        ],
      ),
    );
  }
}
