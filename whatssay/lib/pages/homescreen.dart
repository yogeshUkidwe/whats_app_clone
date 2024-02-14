import 'package:flutter/material.dart';
import 'package:whatssay/models/ChatModel.dart';
import 'package:whatssay/pages/selectContact.dart';
import 'package:whatssay/pages/statusPage.dart';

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
    _controller = TabController(length: 4, vsync: this, initialIndex: 1);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Row(children: [
            Text('ChatsApp'),

          ]),
          actions: [
            IconButton(onPressed: () {}, icon: Icon(Icons.camera_alt_outlined)),
            IconButton(onPressed: () {}, icon: Icon(Icons.search_rounded)),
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
                icon: Icon(Icons.more_vert))
          ],
          backgroundColor: Color(0xff128C7E),
          bottom: TabBar(
            tabs: [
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
            ],
            controller: _controller,
          ),
        ),
        body: TabBarView(
          controller: _controller,
          children: [
            Text('Calls'),
            ChatPage(
              chatmodels: widget.chatmodels,
              sourceChat: widget.sourceChat,
            ),
            StatusPage(chatmodels: widget.chatmodels),
            CameraScreen(),
          ],
        ));
  }
}
