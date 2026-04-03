import 'dart:io';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:reckit_flutter_task/core/config/logs.dart';

void closeKeyboard() {
  FocusManager.instance.primaryFocus?.unfocus();
}

void dismissDialog(BuildContext context) {
  if (Navigator.of(context).canPop()) {
    Navigator.of(context).pop();
  }
}

File cleanPathToFile(String path) {
  final uri = Uri.parse(path);

  // Only normalize the path part, keeping scheme and host intact
  final cleanedUri = uri.replace(path: uri.pathSegments.join('/'));
  return File(cleanedUri.toString());
}

String translateIntNumbers({required int number, required bool isRtl}) {
  try {
    String output = '';

    if (isRtl) {
      const String arabicNumbers = '٠١٢٣٤٥٦٧٨٩';

      final String input = number.toString();

      for (int i = 0; i < input.length; i++) {
        final int digit = int.parse(input[i]);
        output += arabicNumbers[digit];
      }
    } else {
      output = '$number';
    }
    // log('translateIntNumbers: $output');
    return output;
  } catch (e) {
    logPrint(e.toString());
    return '0';
  }
}

String translateDoubleNumbers({required num number, required String locale}) {
  final NumberFormat numberFormat = NumberFormat.decimalPatternDigits(
    locale: locale,
    decimalDigits: 1,
  );

  final String output = numberFormat.format(number);

  // printLog('lang: $lang => input: $number => output: $output');

  return output;
}
