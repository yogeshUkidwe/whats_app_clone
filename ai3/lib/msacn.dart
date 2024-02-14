import 'package:ai3/painter/barcode_detector.dart';
import 'package:ai3/view/detectorView.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:share/share.dart';
import 'package:google_mlkit_barcode_scanning/google_mlkit_barcode_scanning.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'operations/barcodeChecker.dart';

class BarcodeScannerView extends StatefulWidget {
  @override
  State<BarcodeScannerView> createState() => _BarcodeScannerViewState();
}

class _BarcodeScannerViewState extends State<BarcodeScannerView> {
  final BarcodeScanner _barcodeScanner = BarcodeScanner();
  bool _canProcess = true;
  bool _isBusy = false;
  CustomPaint? _customPaint;
  String? _text;
  late Size size;
  String textResult = "";
  var _cameraLensDirection = CameraLensDirection.back;

  final barcodeScanner = BarcodeScanner(formats: [BarcodeFormat.all]);
  @override
  void dispose() {
    _canProcess = false;
    _barcodeScanner.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size;
    return DetectorView(
      title: 'Barcode Scanner',
      customPaint: _customPaint,
      text: _text,
      onImage: _processImage,
      initialCameraLensDirection: _cameraLensDirection,
      onCameraLensDirectionChanged: (value) => _cameraLensDirection = value,
    );
  }

  Future<void> _processImage(InputImage inputImage) async {
    if (!_canProcess) return;
    if (_isBusy) return;
    _isBusy = true;

    final barcodes = await _barcodeScanner.processImage(inputImage);
    if (inputImage.metadata?.size != null &&
        inputImage.metadata?.rotation != null) {
      final painter = BarcodeDetectorPainter(
        barcodes,
        inputImage.metadata!.size,
        inputImage.metadata!.rotation,
        _cameraLensDirection,
      );
      if (barcodes.isNotEmpty) {
        var text = "";
        setState(() {
          _customPaint = CustomPaint(painter: painter);
        });

        for (final barcode in barcodes) {
          text += '${barcode.rawValue}';
        }
        await showDialogue(context, text);
        _customPaint = null;
      }
    } else {
      String text = 'Barcodes found: ${barcodes.length}\n\n';

      for (final barcode in barcodes) {
        text += '${barcode.rawValue}\n\n';
      }

      _text = text;
      // textResult = await Provider.of<BarcodeOp>(context, listen: false)
      //     .createPostFunction(text);

      // Show the dialog

      // TODO: set _customPaint to draw boundingRect on top of image
      _customPaint = null;
    }
    _isBusy = false;
  }

  Future<bool> showDialogue(BuildContext context, String barcodeN) async {
    await Provider.of<BarcodeOp>(context, listen: false).createPostFunction(
        barcodeN, "Check QR code/link/other data Safe Or Not, Give Details");

    try {
      return await showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: Container(
              padding: EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors
                    .purple.shade100, // Set a light attractive background color
                borderRadius: BorderRadius.circular(16.0),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 10.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          'Security Check',
                          style: TextStyle(
                            fontSize: 24.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.black, // Set text color
                          ),
                        ),
                        Icon(
                          Icons.security,
                          size: 60.0,
                          color: Colors.black, // Set icon color
                        ),
                      ],
                    ),
                    SizedBox(height: 10.0),
                    GestureDetector(
                      onTap: () {
                        // Define the URL you want to open
                        launchUrl(Uri.parse(barcodeN));
                        // Use launch function from the url_launcher package to open the URL
                      },
                      child: Text(
                        barcodeN,
                        style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.w700,
                          color: Colors.blue,
                          decoration: TextDecoration
                              .underline, // Add underline to indicate it's clickable
                        ),
                      ),
                    ),
                    SizedBox(height: 10.0),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        Provider.of<BarcodeOp>(context, listen: false).content,
                        style: TextStyle(
                          fontSize: 16.0,
                          color: Colors.black, // Set text color
                        ),
                      ),
                    ),
                    SizedBox(height: 10.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            launchUrl(Uri.parse(barcodeN));
                          },
                          child: Text(
                            'Open',
                            style: TextStyle(color: Colors.white),
                          ),
                          style: ElevatedButton.styleFrom(
                            primary: Colors.green,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pop(false);
                          },
                          child: Text(
                            'Cancel',
                            style: TextStyle(color: Colors.white),
                          ),
                          style: ElevatedButton.styleFrom(
                            primary: Colors.red,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () {
                            Share.share(
                                '${barcodeN}  \n \n \t About Info:- \n \n ${Provider.of<BarcodeOp>(context, listen: false).content}');
                          },
                          icon: Icon(Icons.share, color: Colors.white),
                          label: Text(
                            'Share',
                            style: TextStyle(color: Colors.white),
                          ),
                          style: ElevatedButton.styleFrom(
                            primary: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    } catch (e) {
      print('Error in showDialogue: $e');
      return false;
    }
  }
}
