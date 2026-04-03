import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateHelper {
  DateHelper._();

  /// format date like  January 24, 2024
  static String yMMMMd(DateTime date, {required String local}) {
    return DateFormat.yMMMMd(local).format(date);
  }

  /// format date like  Jan 10, 2024
  static String yMMMd(DateTime date, {dynamic local}) {
    return DateFormat.yMMMd(local).format(date);
  }

  /// format date like  1/17/2024
  static String yMd(DateTime date, {dynamic local}) {
    return DateFormat.yMd(local).format(date);
  }

  /// format date like  1-17-2024
  static String date(DateTime date, {dynamic local}) {
    return DateFormat('yyyy-MM-dd', local).format(date);
  }

  /// format date like  12:00 AM
  static String hour(DateTime date) {
    return DateFormat.jmv().format(date);
  }

  /// format time like  12:00 AM
  static String formattedTime(String? date, {required String locale}) {
    try {
      if (date == null) {
        return '';
      }

      // Parse the input time string
      final DateTime time = DateFormat('HH:mm:ss').parse(date);

      // Format the time to the desired format
      final String formattedTime = DateFormat('h:mm a', locale).format(time);

      return formattedTime;
    } catch (e) {
      return date ?? '';
    }
  }

  /// H:i
  static String? formatTimeOfDay(TimeOfDay? timeOfDay) {
    if (timeOfDay == null) {
      return null;
    }

    return "${timeOfDay.hour.toString().padLeft(2, '0')}:${timeOfDay.minute.toString().padLeft(2, '0')}";
  }

  static DateTime? stringToDate(
    String dateString, {
    String format = 'yyyy-mm-dd',
  }) {
    try {
      return DateFormat(format).parse(dateString);
    } catch (e) {
      return null;
    }
  }

  static String? dateToString(DateTime? date) {
    try {
      if (date != null) {
        return '${date.year}/${date.month}/${date.day}';
      }
      return '';
    } catch (e) {
      return null;
    }
  }

  /// Returns a formatted string like:
  /// "5 Nights (Jan 16 - Jan 20, 2024)"
  static String getFormattedDuration(String start, String end) {
    final dateFormat = DateFormat('dd-MM-yyyy');
    final displayFormat = DateFormat('MMM d');
    final yearFormat = DateFormat('yyyy');

    final startDate = dateFormat.parse(start);
    final endDate = dateFormat.parse(end);
    final nights = endDate.difference(startDate).inDays;

    final startText = displayFormat.format(startDate);
    final endText = displayFormat.format(endDate);
    final yearText = yearFormat.format(endDate);

    return '$nights Nights ($startText - $endText, $yearText)';
  }
}
