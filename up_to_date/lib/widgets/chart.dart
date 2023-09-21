import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:up_to_date/theme/colors.dart';

import '../constants/dateFormats.dart';
import '../json/create_budget_json.dart';
import '../model/transaction.dart';

List<Color> gradientColors = [primary];

LineChartData mainData(List<Transaction> myList, BuildContext context) {
  List<FlSpot> dynamicSpots = [];
  for (int i = 0; i < myList.length; i++) {
    // Assuming your data source is myList and each element has x and y values
    double xValue = i.toDouble(); // Replace with your actual x value
    double yValue =i.toDouble(); // Replace with your actual y value
    dynamicSpots.add(FlSpot(xValue, yValue));
  }
  return LineChartData(
    gridData: FlGridData(
        show: true,
        drawHorizontalLine: true,
        getDrawingHorizontalLine: (value) {
          return FlLine(
            color: const Color(0xff37434d),
            strokeWidth: 0.1,
          );
        }),
    titlesData: FlTitlesData(
      show: true,
      bottomTitles: SideTitles(
        showTitles: true,
        reservedSize: 22,
        getTextStyles: (context, value) =>
            const TextStyle(color: Color(0xff68737d), fontSize: 12.0),
        getTitles: (value) {
          return '${dayMonthFormat.format(myList[value.toInt()].dateTime)}';
        },
        margin: 8,
      ),
      topTitles: SideTitles(
        showTitles: true,
        getTextStyles: (context, value) =>  TextStyle(
          color: Colors.red.shade400,
          fontSize: 12,
        ),
        getTitles: (value) {
          final list= Provider.of<UsersSheetsApi>(context, listen: false)
              .getListTransactionAsDate(myList[value.toInt()].dateTime);
          return '₹ ${Provider.of<UsersSheetsApi>(context, listen: false).getTotalBudgetCost(list).toString()}';
        },
        reservedSize: 28,
        margin: 12,
      ),
      leftTitles: SideTitles(
        showTitles: true,
        getTextStyles: (context, value) => const TextStyle(
          color: Color(0xff67727d),
          fontSize: 12,
        ),
        getTitles: (value) {
          switch (value.toInt()) {
            case 1:
              return '10k';
            case 3:
              return '50k';
            case 5:
              return '100k';
          }
          return '';
        },
        reservedSize: 28,
        margin: 12,
      ),
    ),
    borderData: FlBorderData(
      show: false,
    ),
    minX: 0,
    maxX: double.parse(myList.length.toString()) - 1,
    minY: 0,
    maxY: 6,
    lineBarsData: [
      LineChartBarData(
        spots:[],
        isCurved: true,
        colors: gradientColors,
        barWidth: 3,
        isStrokeCapRound: true,
        dotData: FlDotData(
          show: false,
        ),
      ),
    ],
  );
}
