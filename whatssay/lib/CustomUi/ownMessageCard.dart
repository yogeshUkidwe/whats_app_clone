import 'package:flutter/material.dart';

class OwnMessageCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: ConstrainedBox(
        constraints:
            BoxConstraints(maxWidth: MediaQuery.of(context).size.width - 45),
        child: Card(
          elevation: 1,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          margin: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          color: Color(0XFFDCf8c6),
          child: Stack(children: [
            Padding(
              padding: const EdgeInsets.only(
                  left: 10.0, right: 60, top: 10, bottom: 20),
              child: Text(
                "Hey",
                style: TextStyle(fontSize: 16),
              ),
            ),
            Positioned(
              bottom: 4,
              right: 10,
              child: Row(
                children: [
                  Text(
                    "20:50",
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                  SizedBox(width: 5,),
                  Icon(Icons.done_all,size: 20,)
                ],
              ),
            )
          ]),
        ),
      ),
    );
  }
}
