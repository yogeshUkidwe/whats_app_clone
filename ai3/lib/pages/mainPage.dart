import 'package:flutter/material.dart';

import '../msacn.dart';

class MainScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Fraud Prevention App'),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.blue, Colors.teal],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              buildButton("Fraud Checker QR", Icons.qr_code, () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => BarcodeScannerView(),
                ));
              }),
              buildButton("Fraud Message Checker", Icons.message, () {
                // Add functionality for Fraud Message
              }),
              buildButton("Fraud Job Checker", Icons.work, () {
                // Add functionality for Fraud Job
              }),
              buildButton("Fraud Context Checker", Icons.analytics, () {
                // Add functionality for Fraud Context
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildButton(String text, IconData iconData, VoidCallback onPressed) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          primary: Colors.white,
          onPrimary: Colors.blue,
          padding: EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(iconData, size: 40),
            SizedBox(height: 10),
            Text(
              text,
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
