import 'package:flutter/material.dart';
import 'package:whatssay/CustomUi/buttonCard.dart';
import 'package:whatssay/CustomUi/contactCard.dart';
import 'package:whatssay/pages/createGroup.dart';

import '../models/ChatModel.dart';

class SelectContacts extends StatefulWidget {
  @override
  State<SelectContacts> createState() => _SelectContextState();
}

class _SelectContextState extends State<SelectContacts> {
  @override
  Widget build(BuildContext context) {
    List<ChatModel> contactList = [
      ChatModel(
          name: "APJ Kalam",
          icon:
              "https://static.wixstatic.com/media/a27d24_7421bfb005ae4d03af3038dbac0969d2~mv2.jpg/v1/fill/w_640,h_472,al_c,q_80,usm_0.66_1.00_0.01,enc_auto/a27d24_7421bfb005ae4d03af3038dbac0969d2~mv2.jpg",
          isGroup: false,
          time: "15:10",
          currentMessage: "perseverance",
          status: "Work hard, hard and hard",
          id: 5),
      ChatModel(
          name: "Atal Bihari Vajpayee",
          icon:
              "https://static.abplive.com/wp-content/uploads/sites/2/2019/05/30120645/ATALBIHARI.jpg",
          isGroup: false,
          time: "02:50",
          currentMessage:
              "Victory and defeat are a part of life, which are to be viewed with equanimity",
          status:
              "Our nuclear weapons are meant purely as a deterrent against nuclear adventure by an adversary.",
          id: 5),
      ChatModel(
          name: "Dr Manmohan singh",
          icon:
              "https://upload.wikimedia.org/wikipedia/commons/f/f1/Official_Portrait_of_the_Prime_Minister_Dr._Manmohan_Singh.jpg",
          isGroup: false,
          time: "02:50",
          currentMessage:
              "Unity and secularism will be the motto of the government. We can't afford divisive polity in India.",
          status:
              "Unity and secularism will be the motto of the government. We can't afford divisive polity in India.",
          id: 5),
      ChatModel(
          name: "Jan Koum",
          icon:
              "https://m.wsj.net/video/20130416/atd041613kournfull/atd041613kournfull_640x360.jpg",
          isGroup: false,
          time: "02:50",
          currentMessage:
              "Communication is at the very core of our society. That’s what makes us human",
          status:
              "Communication is at the very core of our society. That’s what makes us human",
          id: 5),
      ChatModel(
          name: "Kumar Vishwas",
          icon:
              "https://vaniprakashan.com/uploads/author_image/author_1693.jpg",
          isGroup: false,
          time: "02:50",
          currentMessage:
              '''कोई दीवाना कहता है, कोई पागल समझाता है,मगर धरती की बेचैनी को बस बादल समझता है।''',
          status:
              '''कोई दीवाना कहता है, कोई पागल समझाता है,मगर धरती की बेचैनी को बस बादल समझता है।''',
          id: 5),
      ChatModel(
          name: "Sushma Swaraj",
          icon:
              "https://upload.wikimedia.org/wikipedia/commons/6/66/Secretary_Tillerson_is_Greeted_by_Indian_Minister_of_External_Affairs_Swaraj_%2824074726498%29_%28cropped%29.jpg",
          isGroup: false,
          time: "15:10",
          currentMessage:
              "History proves that those who seed extremist ideologies reap a bitter harvest",
          status:
              "History proves that those who seed extremist ideologies reap a bitter harvest",
          id: 5),
      ChatModel(
          name: "Vinayak Savarkar",
          icon:
              "https://akm-img-a-in.tosshub.com/sites/visualstory/wp/2023/05/cropped-veer_savarkar-5.jpg",
          isGroup: false,
          time: "15:10",
          currentMessage:
              "Oh, Motherland, sacrifice for you is like life; living without you is death.",
          status: "Work hard, hard and hard",
          id: 5),
      ChatModel(
          name: "Flutter Developers",
          icon:
              "https://akm-img-a-in.tosshub.com/sites/visualstory/wp/2023/05/cropped-veer_savarkar-5.jpg",
          isGroup: true,
          time: "15:10",
          currentMessage: "It’s not a bug; it’s an undocumented feature.",
          status: "Work hard, hard and hard",
          id: 5)
    ];
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xff128C7E),
          title: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Select Contact",
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
              ),
              Text(
                "1111 Contacts",
                style: TextStyle(fontSize: 13),
              )
            ],
          ),
          actions: [
            IconButton(onPressed: () {}, icon: Icon(Icons.search)),
            PopupMenuButton(
                onSelected: (value) {},
                itemBuilder: (BuildContext context) {
                  return [
                    PopupMenuItem(
                      child: Text('Invite a friend'),
                      value: 'Invite a friend',
                    ),
                    PopupMenuItem(
                      child: Text(
                        'Refresh',
                      ),
                      value: 'Refresh',
                    ),
                    PopupMenuItem(
                      child: Text(
                        'Contacts',
                      ),
                      value: 'Contacts',
                    ),
                    PopupMenuItem(
                      child: Text(
                        'Help',
                      ),
                      value: 'Help',
                    ),
                  ];
                },
                icon: Icon(Icons.more_vert))
          ],
        ),
        body: ListView.builder(
            itemCount: contactList.length + 3,
            itemBuilder: (context, index) {
              if (index == 0) {
                return InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (builder) => CreateGroup()));
                    },
                    child: ButtonCard(Icons.people, "New group"));
              } else if (index == 1) {
                return InkWell(
                  child: ButtonCard(
                    Icons.person_add,
                    "New contact",
                  ),
                  onTap: () {},
                );
              } else if (index == 2) {
                return Column(
                  children: [
                    InkWell(
                        child: ButtonCard(Icons.groups, "New community"),
                        onTap: () {}),
                    Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                    text: 'Contacts on Whats App :-',
                                    style:
                                        TextStyle(fontWeight: FontWeight.w500)),
                                TextSpan(
                                  text: '0999',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green),
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ],
                );
              }

              return ContactCard(contact: contactList[index - 3]);
            }));
  }
}
