import 'package:flutter/material.dart';
import 'package:whatssay/CustomUi/headOwnStatus.dart';

import '../CustomUi/avatoarCard.dart';
import '../models/ChatModel.dart';

class StatusPage extends StatefulWidget {
  late List<ChatModel> chatmodels;
  StatusPage({required this.chatmodels});
  @override
  State<StatusPage> createState() => _StatusPageState();
}

class _StatusPageState extends State<StatusPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            height: 48,
            child: FloatingActionButton(
              backgroundColor: Colors.blueGrey[100],
              onPressed: () {},
              child: Icon(
                Icons.edit,
                color: Colors.blueGrey[900],
              ),
            ),
          ),
          SizedBox(
            height: 13,
          ),
          FloatingActionButton(
            onPressed: () {},
            backgroundColor: Color(0xff128C7E),
            elevation: 5,
            child: Icon(Icons.camera_alt),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("Status",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                ),
                Icon(Icons.more_vert)
              ],
            ),
            Container(
                height: 75,
                color: Colors.white,
                child: ListView.builder(
                    itemCount: widget.chatmodels.length + 1,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      if (index == 0) {

                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Stack(
                                children: [
                                  CircleAvatar(
                                    radius: 23,
                                    child: CircleAvatar(
                                      backgroundImage: NetworkImage("https://scontent.fbom10-1.fna.fbcdn.net/v/t39.30808-6/422390449_7375592725833623_1864430437384362159_n.jpg?_nc_cat=109&ccb=1-7&_nc_sid=efb6e6&_nc_ohc=lhyIiE9ct8kAX-jQ4ua&_nc_ht=scontent.fbom10-1.fna&oh=00_AfDn5qJ9bDRzQIbDPpRLX-FNFgJF3iPWaWirMj71UQKyfg&oe=65D25CDE"),
                                      backgroundColor: Colors.white12,
                                    ),
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    right: 0,
                                    child: CircleAvatar(
                                      backgroundColor: Color(0xff128C7E),
                                      radius: 10,
                                      child: Icon(
                                        Icons.add,
                                        size: 20,
                                        color: Colors.white,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              SizedBox(
                                height: 2,
                              ),
                              Text(
                               "My status",
                                style: TextStyle(fontSize: 12),
                              )
                            ],
                          ),
                        );
                      } else {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Stack(
                                children: [
                                  CircleAvatar(
                                    radius: 23,
                                    child: CircleAvatar(
                                      backgroundImage: NetworkImage(
                                          widget.chatmodels[index - 1].icon),
                                      backgroundColor: Colors.white12,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 2,
                              ),
                              Text(
                                widget.chatmodels[index - 1].name
                                    .substring(0, 6),
                                style: TextStyle(fontSize: 12),
                              )
                            ],
                          ),
                        );
                      }
                    })),
          ],
        ),
      ),
    );
  }
}
