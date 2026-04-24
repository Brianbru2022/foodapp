import 'package:intl/intl.dart';

class UkFormatters {
  static final DateFormat _date = DateFormat('dd MMM yyyy');
  static final DateFormat _time = DateFormat('HH:mm');

  static String shortDate(DateTime dateTime) => _date.format(dateTime);
  static String shortTime(DateTime dateTime) => _time.format(dateTime);
  static String wholeNumber(num value) => value.toStringAsFixed(0);
}
