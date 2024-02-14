import 'package:flutter/material.dart';

import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:share_plus/share_plus.dart';
import 'package:up_to_date/theme/colors.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  TextEditingController _email =
      TextEditingController(text: 'Yogeshukidwe@gmail.com');
  TextEditingController _dateOfBirth =
      TextEditingController(text: '11/11/1911');
  TextEditingController _password =
      TextEditingController(text: 'Yogeshukidwe@gmail.com');
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: grey.withOpacity(0.05),
      body: getBody(),
    );
  }

  Widget getBody() {
    var size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: size.width,
            decoration: BoxDecoration(color: white, boxShadow: [
              BoxShadow(
                  color: grey.withOpacity(0.01),
                  spreadRadius: 10,
                  blurRadius: 3),
            ]),
            child: Padding(
              padding: const EdgeInsets.only(
                  top: 60, right: 20, left: 20, bottom: 25),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Profile',
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: black),
                      ),
                      IconButton(
                          onPressed: () async {
                            final result = await Share.shareXFiles([
                              XFile(
                                  r"C:\Users\yoges\Downloads\Kurkure-Bhel-or-Chaat-1.jpg"),
                              XFile(
                                  r"C:\Users\yoges\Downloads\Kurkure-Bhel-or-Chaat-1.jpg")
                            ]);

                            if (result.status == ShareResultStatus.dismissed) {
                              print('Did you not like the pictures?');
                            }
                          },
                          icon: Icon(Icons.share))
                    ],
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  Row(
                    children: [
                      Container(
                        width: (size.width - 40) * 0.4,
                        child: Container(
                          child: Stack(
                            children: [
                              RotatedBox(
                                child: CircularPercentIndicator(
                                  backgroundColor: grey.withOpacity(0.3),
                                  circularStrokeCap: CircularStrokeCap.round,
                                  radius: 110.0,
                                  lineWidth: 6.0,
                                  percent: 0.60,
                                ),
                                quarterTurns: -2,
                              ),
                              // Positioned(
                              //   top: 12,
                              //   left: 12,
                              //   child: Container(
                              //     width: 85,
                              //     height: 85,
                              //     decoration: BoxDecoration(
                              //         shape: BoxShape.circle,
                              //         image: DecorationImage(
                              //             image: NetworkImage(
                              //                 'https://scontent.fbom10-1.fna.fbcdn.net/v/t1.6435-9/121833295_3637244156335184_111632800667234623_n.jpg?_nc_cat=101&ccb=1-5&_nc_sid=09cbfe&_nc_ohc=Eg34SAFg1VgAX9F0nme&_nc_ht=scontent.fbom10-1.fna&oh=0c9a01146c39285d6e85c796c385be88&oe=6181B554'),
                              //             fit: BoxFit.cover)),
                              //   ),
                              // )
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: (size.width - 40) * 0.6,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                              'Yogesh Ukidwe',
                              style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: black),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                              'Credit score: 68.51',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: black.withOpacity(0.4)),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  Container(
                    width: size.width,
                    decoration: BoxDecoration(
                        color: primary,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                              color: grey.withOpacity(0.01),
                              spreadRadius: 10,
                              blurRadius: 3)
                        ]),
                    child: Padding(
                      padding: const EdgeInsets.only(
                          left: 20, right: 20, top: 25, bottom: 25),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Dombivali Nagrik Sahakari',
                                style: TextStyle(
                                    fontSize: 12,
                                    color: white,
                                    fontWeight: FontWeight.w500),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Text(
                                '\$ 112',
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: white),
                              ),
                            ],
                          ),
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.white)),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Text(
                                'Update',
                                style: TextStyle(color: white),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          SizedBox(
            height: 50,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Email",
                  style: TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w600, color: grey),
                ),
                TextField(
                  controller: _email,
                  cursorColor: black,
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 17, color: black),
                  decoration: InputDecoration(border: InputBorder.none),
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  "Date Of Birth",
                  style: TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w600, color: grey),
                ),
                TextField(
                  controller: _dateOfBirth,
                  cursorColor: black,
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 17, color: black),
                  decoration: InputDecoration(border: InputBorder.none),
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  "Password",
                  style: TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w600, color: grey),
                ),
                TextField(
                  controller: _dateOfBirth,
                  obscureText: true,
                  cursorColor: black,
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 17, color: black),
                  decoration: InputDecoration(border: InputBorder.none),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
