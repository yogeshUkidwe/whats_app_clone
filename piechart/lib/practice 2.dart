import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/gestures.dart';



class PieChartPage extends StatefulWidget {
  @override
  _PieChartPageState createState() => _PieChartPageState();
}

class _PieChartPageState extends State<PieChartPage> {
  int touchedIndex = -1;

  List<PieChartSectionData> showingSections() {
    return [
      PieChartSectionData(
        value: 40,
        color: Colors.blue,
      ),
      PieChartSectionData(
        value: 30,
        color: Colors.green,
      ),
      PieChartSectionData(
        value: 15,
        color: Colors.orange,
      ),
      PieChartSectionData(
        value: 15,
        color: Colors.red,
      ),
    ];
  }

  void _showAlertDialog(int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Section $index'),
          content: Text('This is an alert message.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _showDoubleTapDialog(int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Double Tap'),
          content: Text('You double-tapped on Section $index.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onDoubleTap: () {

            touchedIndex = -1; // Reset touchedIndex on double-tap

        },
        child: PieChart(
          PieChartData(
            sectionsSpace: 0,
            centerSpaceRadius: 40,
            sections: showingSections().asMap().entries.map((entry) {
              final index = entry.key;
              final section = entry.value;
              return PieChartSectionData(
                value: section.value.toDouble(),
                color: section.color,
                title: 'Section ${index + 1}',
                titleStyle: TextStyle(fontSize: 14, color: const Color(0xffffffff)),
              );
            }).toList(),
            pieTouchData: PieTouchData(
              touchCallback: (FlTouchEvent event, pieTouchResponse) {

                  if (pieTouchResponse?.touchedSection != null) {
                    final index = pieTouchResponse?.touchedSection!.touchedSectionIndex;
                    if (index != touchedIndex) {

                        touchedIndex = index!;

                      _showAlertDialog(index);
                    } else {
                      _showDoubleTapDialog(index!);
                    }
                  }
                }

            ),
          ),
        ),
      ),
    );
  }
}
