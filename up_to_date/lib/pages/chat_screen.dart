import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../Bloc/OrderListBloc/new_order/new_order_bloc.dart';
import '../../Bloc/OrderListBloc/new_order/new_order_state.dart';
import '../../Bloc/generative_AI_operation.dart';
import '../../Constant/theme_colors.dart';
import '../../Model/chatModel/MessageModel.dart';

import '../../Model/chatModel/userModel.dart';
import '../../Model/chatModel/userModel.dart';
import '../OrderListScreen/order_list_screen.dart';
import 'chat_component/ownMessageCard.dart';
import 'chat_component/replyCard.dart';

class IndividualPage extends StatefulWidget {
  const IndividualPage();

  @override
  _IndividualPageState createState() => _IndividualPageState();
}

class _IndividualPageState extends State<IndividualPage> {
  List<MessageModel> messages = [];
  TextEditingController textEditingController = TextEditingController();
  ScrollController _scrollController = ScrollController();
  bool sendButton = false;
  File? _image;
  GenerativeModel model = GenerativeModel(
    model: 'gemini-1.5-flash-latest',
    apiKey: "AIzaSyAYxDd-lVyUmhSJyCoeRL5lJeEuHrk-nFU",
  );
  final UserModel chatModel = UserModel(
    00,
    name: "Waayu AI Assistant",
    imgUrl:
        "https://play-lh.googleusercontent.com/bFOCjfJ142DqBEHkdzjh4Tg3Agop_9pAQyCIH0eAQosfjCciMV4_7K5o4udueapvq0k=s75-rw",
    upiId: "+91 99609 62740",
  );
  @override
  void initState() {
    super.initState();
    // Initialize socket or other resources here
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  void dispose() {
    textEditingController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void sendMessage(String message, int targetId) {
    setMessage("source", message);
    // Uncomment and configure socket emission as needed
    // socket.emit("message", {"message": message, "targetId": targetId});
  }

  Future<void> setMessage(String type, String message) async {
    MessageModel messageModel = MessageModel(
        type: type,
        message: message,
        time: DateFormat('HH:mm').format(DateTime.now()),
        isImage: false);

    setState(() {
      messages.add(messageModel);
    });
    final orders = context.read<OrderBloc>().state.orders;
    String modelString =
        orders.map((order) => jsonEncode(order.toJson())).toList().join(',');
    print("Yogi experience ${modelString}");

    String prompt = """
Please read the provided order data and respond to the specific query. Summarize only the relevant order information clearly and concisely. Avoid including any special characters like '*'. Ensure the response is structured, professional, and presented in a readable format as an AI assistant, tailored to the user's needs. Remove unrelated order details and focus on the specific information being asked for.

Order data: ${modelString} query  ${message}
""";

    // Call AI service to generate content
    String answer = await Provider.of<GenerativeAIOperation>(
      context,
      listen: false,
    ).getResult(
      prompt,
      "",
    );
    answer = answer.replaceAll("*", "");
    answer +=
        "\n\n${chatModel.name} for more details contact on yogeshukidwe@desteksolutions.com\n";
    answer.replaceAll("*", " ");
    print("my Answer ${answer}");
    MessageModel replyMessage = MessageModel(
        type: "target",
        message: answer,
        time: DateFormat('HH:mm').format(DateTime.now()),
        isImage: false);

    setState(() {
      messages.add(replyMessage);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: buildAppBar(),
      body: Column(
        children: [
          buildProfileHeader(),
          Expanded(child: buildMessageList()),
          buildMessageInput(),
        ],
      ),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      elevation: 0.0,
      titleSpacing: 0,
      leadingWidth: 90,
      leading: Row(children: [
        IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.black),
        ),
        CircleAvatar(
          backgroundImage: NetworkImage(chatModel.imgUrl),
          backgroundColor: Colors.white12,
        )
      ]),
      backgroundColor: Colors.blue.shade50,
      title: InkWell(
        onTap: () {},
        child: Container(
          margin: EdgeInsets.all(6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                chatModel.name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildProfileHeader() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20),
      child: Center(
        child: Column(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(chatModel.imgUrl),
              backgroundColor: Colors.white12,
              radius: 40,
            ),
            SizedBox(height: 8),
            Text(
              chatModel.name,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: 18,
              ),
            ),
            Text(
              chatModel.upiId,
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
            // Text(
            //   'Joined ${DateFormat('MMMM yyyy').format(DateTime.parse(chatModel.joinedOn))}',
            //   style: TextStyle(fontSize: 16, color: Colors.black),
            // ),
          ],
        ),
      ),
    );
  }

  Widget buildMessageList() {
    return ListView.builder(
      controller: _scrollController,
      itemCount: messages.length + 1,
      itemBuilder: (context, index) {
        if (index == messages.length) {
          return SizedBox(height: 70); // Spacing at the end
        }
        if (messages[index].type == "source") {
          return OwnMessageCard(
            msg: messages[index].message,
            time: messages[index].time,
            // Fix this line by using proper isImage
          );
        } else {
          return ReplyCard(
            msg: messages[index].message,
            time: messages[index].time,
            image: _image != null ? _image!.readAsBytesSync() : null,
            isImage: messages[index].isImage,
          );
        }
      },
    );
  }

  Widget buildMessageInput() {
    return BlocListener<OrderBloc, OrderState>(
      listener: (context, state) {
        if (state.isError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('An error occurred')),
          );
        }
        if (state.isCancelling) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
                builder: (context) => OrderListScreen(activeIndex: 1)),
          );
        }
        if (state.isAccepting) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
                builder: (context) => OrderListScreen(activeIndex: 0)),
          );
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        color: Colors.white,
        child: Row(
          children: [
            // Camera Icon Button for Image Input
            IconButton(
              icon: Icon(Icons.camera_alt_outlined),
              onPressed: () async {
                await _processImageAndGenerateAIContent(context);
              },
              color: ThemeColors.primaryColor,
            ),

            // TextField for Input Messages
            Expanded(
              child: TextField(
                controller: textEditingController,
                maxLines: null,
                decoration: InputDecoration(
                  hintText: "Message",
                  border: InputBorder.none,
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // AI Auto-suggest button for prompts
                      IconButton(
                        onPressed: () async {
                          final aiResponse =
                              await Provider.of<GenerativeAIOperation>(
                            context,
                            listen: false,
                          ).getResult(
                            textEditingController.text,
                            "convert into like proper prompt question",
                          );
                          textEditingController.text = aiResponse;
                        },
                        icon: Icon(Icons.auto_awesome, color: Colors.purple),
                      ),
                    ],
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    sendButton = value.isNotEmpty;
                  });
                },
              ),
            ),

            // Send Button for Messages
            Visibility(
              visible: sendButton,
              child: CircleAvatar(
                backgroundColor: Theme.of(context).primaryColor,
                child: IconButton(
                  icon: Icon(Icons.send, color: Colors.white),
                  onPressed: () {
                    if (sendButton) {
                      sendMessage(textEditingController.text, chatModel.id);
                      textEditingController.clear();
                      setState(() {
                        sendButton = false;
                      });
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _processImageAndGenerateAIContent(BuildContext context) async {
    await _pickImage();

    if (_image != null) {
      // Read image bytes
      final imageBytes = await _image!.readAsBytes();
      final imageParts = [DataPart('image/jpeg', imageBytes)];

      // Convert orders to JSON string
      final orders = context.read<OrderBloc>().state.orders;
      String modelString =
          orders.map((order) => jsonEncode(order.toJson())).join(',');
      print("Yogi experience ${modelString}");
      // Call AI service to generate content
      final aiResponse = await Provider.of<GenerativeAIOperation>(
        context,
        listen: false,
      ).getResult(
        modelString + " All queries regarding same",
        "",
      );

      // Create message with image and generated content
      String answer =
          aiResponse + "\n\nVirtual assistant of Being student Org.";
      MessageModel replyMessage = MessageModel(
        type: "target",
        message: answer,
        time: DateFormat('HH:mm').format(DateTime.now()),
        isImage: true,
      );

      // Add the reply message to the messages list and update UI
      setState(() {
        messages.add(replyMessage);
      });

      // Print the response for debugging
      print(aiResponse);
    } else {
      // Handle case when no image is selected
      print('No image selected.');
    }
  }

  Widget buildAttachRow(List<AttachOption> options) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: options.map((option) => buildAttachIcon(option)).toList(),
    );
  }

  Widget buildAttachIcon(AttachOption option) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: option.color,
          radius: 30,
          child: Icon(option.icon, size: 29, color: Colors.white),
        ),
        SizedBox(height: 5),
        Text(option.text),
      ],
    );
  }
}

class AttachOption {
  final IconData icon;
  final Color color;
  final String text;

  AttachOption({
    required this.icon,
    required this.color,
    required this.text,
  });
}
