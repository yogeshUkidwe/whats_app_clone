import 'package:flutter/material.dart';
import 'package:whatssay/pages/cameraScreen.dart';
class CameraPage extends StatefulWidget {


  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  @override
  Widget build(BuildContext context) {
    return CameraScreen();
  }
}
