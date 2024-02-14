import 'package:flutter/material.dart';
import 'package:whatssay/models/ChatModel.dart';
import 'package:whatssay/pages/selectContact.dart';

import 'cameraScreen.dart';
import 'chats_screen.dart';

class HomeScreen extends StatefulWidget {
  late List<ChatModel> chatmodels;
  late ChatModel sourceChat;
  HomeScreen(this.chatmodels, this.sourceChat);
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _controller;
  @override
  void initState() {
    // TODO: implement initState
    _controller = TabController(length: 4, vsync: this, initialIndex: 0);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Row(children: [
            Text('ChatsApp'),
            PopupMenuButton(
                onSelected: (value) {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (builder) => SelectContacts()));
                },
                itemBuilder: (BuildContext context) {
                  return [
                    PopupMenuItem(
                      child: Text('New Group'),
                      value: 'New Group',
                    ),
                    PopupMenuItem(
                      child: Text(
                        'New Broadcast',
                      ),
                      value: 'New Broadcast',
                    ),
                    PopupMenuItem(
                      child: Text(
                        'ChatsApp web',
                      ),
                      value: 'ChatsApp web',
                    ),
                    PopupMenuItem(
                      child: Text(
                        'Starred message',
                      ),
                      value: 'Starred message',
                    ),
                    PopupMenuItem(
                      child: Text(
                        'Starred message',
                      ),
                      value: 'Starred message',
                    )
                  ];
                },
                icon: Icon(Icons.arrow_drop_down_outlined))
          ]),
          actions: [
            IconButton(onPressed: () {}, icon: Icon(Icons.camera_alt_outlined)),
            IconButton(onPressed: () {}, icon: Icon(Icons.search_rounded)),
            CircleAvatar(
              backgroundImage: NetworkImage(
                  "https://4.bp.blogspot.com/-Jx21kNqFSTU/UXemtqPhZCI/AAAAAAAAh74/BMGSzpU6F48/s1600/funny-cat-pictures-047-001.jpg"),
              backgroundColor: Colors.white12,
            )
          ],
          backgroundColor: Color(0xff128C7E),
          bottom: TabBar(tabs: [
            Tab(
              icon: Icon(Icons.people),
            ),
            Tab(
              text: 'Chats',
            ),
            Tab(
              text: 'Updates',
            ),
            Tab(
              text: 'Calls',
            )
          ], controller: _controller),
        ),
        body: TabBarView(
          controller: _controller,
          children: [
            Text('Calls'),
            ChatPage(chatmodels: widget.chatmodels,sourceChat: widget.sourceChat,),
            Text('Updates'),
            CameraScreen(),
          ],
        ));
  }
}
