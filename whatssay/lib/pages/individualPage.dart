import 'package:flutter/material.dart';
import 'package:whatssay/CustomUi/ownMessageCard.dart';
import 'package:whatssay/models/ChatModel.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../CustomUi/replyCard.dart';
import '../methods/searchOperations.dart';

class IndividualPage extends StatefulWidget {
  ChatModel chatModel;
  ChatModel sourceChat;
  IndividualPage(this.chatModel,this.sourceChat);

  @override
  State<IndividualPage> createState() => _IndividualPageState();
}

class _IndividualPageState extends State<IndividualPage> {
  TextEditingController textEditingController = TextEditingController();
  late IO.Socket socket;
  bool sendButton = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    connect();
  }

  void connect() {
    socket = IO.io("https://192.168.1.8:5000", <String, dynamic>{
      "transports": ["websocket"],
      "autoConnect": false,
    });
    socket.connect();
    socket.emit("/test", "Hello world");
    socket.onConnect((data) => print("Connected"));
    print(socket.connected);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        titleSpacing: 0,
        leadingWidth: 90,
        leading: Row(children: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back),
          ),
          CircleAvatar(
            backgroundImage: NetworkImage(widget.chatModel.icon),
            backgroundColor: Colors.white12,
          )
        ]),
        backgroundColor: Color(0xff128C7E),
        title: InkWell(
          onTap: () {},
          child: Container(
            margin: EdgeInsets.all(6),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.chatModel.name,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  Text(
                    "last seen today at 12:05",
                    style: TextStyle(
                      fontSize: 13,
                    ),
                  )
                ]),
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.videocam)),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.call),
          ),
          PopupMenuButton(
              onSelected: (value) {},
              itemBuilder: (BuildContext context) {
                return [
                  PopupMenuItem(
                    child: Text('View contact'),
                    value: 'View contact',
                  ),
                  PopupMenuItem(
                    child: Text(
                      'Media,links and docs',
                    ),
                    value: 'Media,links and docs',
                  ),
                  PopupMenuItem(
                    child: Text(
                      'Search',
                    ),
                    value: 'Search',
                  ),
                  PopupMenuItem(
                    child: Text(
                      'Mute notifications',
                    ),
                    value: 'Mute notifications',
                  ),
                  PopupMenuItem(
                    child: Text(
                      'Starred message',
                    ),
                    value: 'Starred message',
                  ),
                  PopupMenuItem(
                    child: Text(
                      'Disappering messages',
                    ),
                    value: 'Disappering messages',
                  ),
                  PopupMenuItem(
                    child: Text(
                      'Wallpaper',
                    ),
                    value: 'Wallpaper',
                  )
                ];
              },
              icon: Icon(Icons.arrow_drop_down_outlined))
        ],
      ),
      body: Container(
        color: Colors.white30,
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Stack(
          children: [
            Container(
              height: MediaQuery.of(context).size.height - 140,
              child: ListView(
                shrinkWrap: true,
                children: [
                  OwnMessageCard(),
                  ReplyCard(),
                  OwnMessageCard(),
                  ReplyCard(),
                  OwnMessageCard(),
                  ReplyCard(),
                  OwnMessageCard(),
                  ReplyCard(),
                  OwnMessageCard(),
                  ReplyCard(),
                  OwnMessageCard(),
                  ReplyCard(),
                  OwnMessageCard(),
                  ReplyCard(),
                ],
              ),
            ),
            Align(
                alignment: Alignment.bottomCenter,
                child: Row(
                  children: [
                    Container(
                        width: MediaQuery.of(context).size.width - 55,
                        child: Card(
                            margin:
                                EdgeInsets.only(left: 2, right: 2, bottom: 8),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25)),
                            child: TextFormField(
                              textAlignVertical: TextAlignVertical.center,
                              keyboardType: TextInputType.multiline,
                              maxLines: 5,
                              minLines: 1,
                              onChanged: (value) {
                                if (value.length > 0) {
                                  setState(() {
                                    sendButton = true;
                                  });
                                } else {
                                  setState(() {
                                    sendButton = false;
                                  });
                                }
                              },
                              controller: textEditingController,
                              decoration: InputDecoration(
                                  hintText: "Type a message",
                                  border: InputBorder.none,
                                  prefix: IconButton(
                                    onPressed: () {},
                                    icon: Icon(Icons.emoji_emotions),
                                  ),
                                  suffix: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                          onPressed: () async {
                                            textEditingController
                                                .text = await Provider.of<
                                                        SearchOperation>(
                                                    context,
                                                    listen: false)
                                                .getResult(
                                                    textEditingController.text,
                                                    "real data only");
                                          },
                                          icon: Icon(
                                            Icons.auto_awesome,
                                            color: Colors.purple,
                                          )),
                                      IconButton(
                                          onPressed: () {
                                            showModalBottomSheet(
                                                context: context,
                                                backgroundColor:
                                                    Colors.transparent,
                                                builder: (builder) =>
                                                    buildAttach());
                                          },
                                          icon: Icon(Icons.attach_file)),
                                    ],
                                  ),
                                  contentPadding: EdgeInsets.all(5)),
                            ))),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: CircleAvatar(
                        child: IconButton(
                            icon: Icon(
                              sendButton ? Icons.send : Icons.mic,
                              color: Colors.white,
                            ),
                            onPressed: () {}),
                      ),
                    )
                  ],
                ))
          ],
        ),
      ),
    );
  }

  Widget buildAttach() {
    return Expanded(
      child: Container(
        width: MediaQuery.of(context).size.width,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconCreation(
                        Icons.insert_drive_file, Colors.indigo, "Document"),
                    SizedBox(
                      width: 40,
                    ),
                    IconCreation(Icons.camera_alt, Colors.pink, "Camera"),
                    SizedBox(
                      width: 40,
                    ),
                    IconCreation(Icons.insert_photo, Colors.purple, "Gallery"),
                  ],
                ),
                SizedBox(
                  height: 30,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconCreation(Icons.headset, Colors.orange, "Audio"),
                    SizedBox(
                      width: 40,
                    ),
                    IconCreation(Icons.location_pin, Colors.green, "Location"),
                    SizedBox(
                      width: 40,
                    ),
                    IconCreation(
                        Icons.currency_rupee_outlined, Colors.cyan, "Payment"),
                  ],
                ),
                SizedBox(
                  height: 30,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconCreation(Icons.person, Colors.blue, "Contacts"),
                    SizedBox(
                      width: 40,
                    ),
                    IconCreation(Icons.poll, Colors.cyan, "Poll"),
                    SizedBox(
                      width: 40,
                    ),
                    IconCreation(Icons.notifications, Colors.red, "Remainder"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget IconCreation(IconData icon, Color color, String text) {
    return InkWell(
      onTap: () {},
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: color,
            radius: 30,
            child: Icon(
              icon,
              size: 29,
              color: Colors.white,
            ),
          ),
          SizedBox(
            height: 5,
          ),
          Text(text)
        ],
      ),
    );
  }
}
