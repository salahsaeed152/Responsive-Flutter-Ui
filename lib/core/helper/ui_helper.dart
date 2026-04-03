import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:reckit_flutter_task/core/extensions/ctx_extension.dart';

import '../../widgets/state_renderer/loading_widget.dart';
import '../theme/utils/app_colors.dart';
import '../theme/utils/typography.dart';

final scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();

class UIHelper {
  static Future<void> showLoadingDialog(BuildContext context) {
    return showAdaptiveDialog(
      context: context,
      builder: (context) => const LoadingWidget(),
    );
  }

  static Future<T?> showBottomSheet<T>(BuildContext context, Widget child) {
    return showModalBottomSheet(
      context: context,
      builder: (context) {
        return child;
      },
    );
  }

  static void showSnackBar(
    String message, {
    SnackBarAction? action,
    Color? bgColor,
  }) {
    final snackBar = SnackBar(
      content: Text(
        message,
        style: AppTextStyle.bodyLarge.copyWith(color: MyAppColors.background),
      ),
      backgroundColor: bgColor ?? MyAppColors.diamond,
      duration: const Duration(seconds: 1),
      action: action,
    );

    scaffoldMessengerKey.currentState!.showSnackBar(snackBar);
  }

  static void clearSnackBars() {
    scaffoldMessengerKey.currentState!.clearSnackBars();
  }

  static void hideSnackBar() {
    scaffoldMessengerKey.currentState!.hideCurrentSnackBar();
  }

  static void showToastMessage(
    String message, {
    ToastStatus? status,
    ToastGravity? gravity,
  }) {
    Fluttertoast.showToast(
      msg: message,
      fontSize: 12.sp,
      gravity: gravity ?? ToastGravity.BOTTOM,
      toastLength: Toast.LENGTH_LONG,
      backgroundColor: _getSnackBarColor(status ?? ToastStatus.success),
      textColor: MyAppColors.white,
    );
  }

  static Color _getSnackBarColor(ToastStatus status) {
    switch (status) {
      case ToastStatus.error:
        return MyAppColors.red;
      case ToastStatus.success:
        return MyAppColors.primary;
      case ToastStatus.warning:
        return MyAppColors.orange;
    }
  }

  static void dismissDialog(BuildContext context) {
    Navigator.of(context).pop();
  }

  static void dismissBottomSheet(BuildContext context) {
    Navigator.of(context).pop();
  }

  // Function to show a dialog
  static Future<bool> showLocationPermissionDialog({
    required BuildContext context,
  }) async {
    final tr = context.tr;
    return await showDialog<bool>(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text(
                'tr.locationPermissionRequired',
                style: AppTextStyle.bodyLarge.copyWith(
                  color: MyAppColors.primary,
                ),
              ),
              content: const Text(
                'tr.locationPermissionDescription',
                style: AppTextStyle.titleMedium,
              ),
              actions: <Widget>[
                TextButton(
                  child: Text(
                    tr.cancel,
                    style: AppTextStyle.titleSmall.copyWith(
                      color: MyAppColors.red,
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop(false);
                  },
                ),
                TextButton(
                  child: Text(
                    'tr.go_to_settings',
                    style: AppTextStyle.titleSmall.copyWith(color: Colors.blue),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop(true);
                  },
                ),
              ],
            );
          },
        ) ??
        false; // Default to false if the dialog is dismissed
  }
}

enum ToastStatus { error, success, warning }
