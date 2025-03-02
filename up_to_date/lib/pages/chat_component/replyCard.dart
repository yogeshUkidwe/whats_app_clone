import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ReplyCard extends StatelessWidget {
  final String msg;
  final String time;
  final Uint8List? image;
  bool isImage; // Optional image parameter

  ReplyCard(
      {required this.msg,
      required this.time,
      this.image,
      required this.isImage});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints:
            BoxConstraints(maxWidth: MediaQuery.of(context).size.width - 45),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          color: Colors.white,
          margin: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (image != null)
                Visibility(
                  visible: isImage,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.memory(image!, fit: BoxFit.cover),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 10.0, right: 60, top: 10, bottom: 20),
                child: Text(
                  msg,
                  style: TextStyle(fontSize: 16),
                ),
              ),
              Positioned(
                bottom: 4,
                right: 10,
                child: Text(
                  time,
                  style: TextStyle(fontSize: 13, color: Colors.grey),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
