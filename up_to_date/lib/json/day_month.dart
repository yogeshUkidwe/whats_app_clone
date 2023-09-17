import 'dart:core';

import 'package:intl/intl.dart';

DateFormat formatter = DateFormat('yyyy-MM-dd');
var todays = formatter.format(DateTime.now());
List days = [
  {"label": "Sun", "day": "28"},
  {"label": "Mon", "day": "10"},
  {"label": "Tue", "day": "30"},
  {"label": "Wed", "day": "1"},
  {"label": "Thu", "day": "2"},
  {"label": "Fri", "day": "3"},
  {"label": "Sat", "day": "4"},
];

