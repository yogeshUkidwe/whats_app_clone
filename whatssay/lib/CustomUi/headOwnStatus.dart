import 'package:flutter/material.dart';

class HeadOwnStatus extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Stack(
        children: [
          CircleAvatar(
            radius: 27,
            backgroundColor: Colors.white,
            backgroundImage: NetworkImage(
                "https://scontent.fbom10-1.fna.fbcdn.net/v/t39.30808-6/422390449_7375592725833623_1864430437384362159_n.jpg?_nc_cat=109&ccb=1-7&_nc_sid=efb6e6&_nc_ohc=lhyIiE9ct8kAX-jQ4ua&_nc_ht=scontent.fbom10-1.fna&oh=00_AfDn5qJ9bDRzQIbDPpRLX-FNFgJF3iPWaWirMj71UQKyfg&oe=65D25CDE"),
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
    );
  }
}
