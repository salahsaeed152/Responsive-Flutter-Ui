import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:reckit_flutter_task/core/config/logs.dart';
import 'package:reckit_flutter_task/core/helper/ui_helper.dart';
import 'package:universal_platform/universal_platform.dart';

class AppPermissions {
  static Future<bool> locationPermissionRequest() async {
    final isGranted = await Permission.location.request().isGranted;
    if (!isGranted) {
      final check = await [Permission.location].request();

      if (check.values.contains(PermissionStatus.denied) ||
          check.values.contains(PermissionStatus.permanentlyDenied)) {
        final req = await [Permission.location].request();

        if (req.values.contains(PermissionStatus.denied) ||
            req.values.contains(PermissionStatus.permanentlyDenied)) {
          await openAppSettings();
        }
      }

      return false;
    }
    return true;
  }

  static Future<bool> locationAlwaysPermissionRequest({
    required BuildContext context,
  }) async {
    logPrint('locationAlwaysPermissionRequest');

    // Check if permission is granted
    final isGranted = await Permission.locationAlways.request().isGranted;
    if (!isGranted) {
      final check = await [Permission.locationAlways].request();

      if (check.values.contains(PermissionStatus.denied) ||
          check.values.contains(PermissionStatus.permanentlyDenied)) {
        if (!context.mounted) return false;
        // Show a dialog explaining the need for permission
        final bool shouldOpenSettings =
            await UIHelper.showLocationPermissionDialog(context: context);

        if (shouldOpenSettings) {
          final req = await [Permission.locationAlways].request();

          if (req.values.contains(PermissionStatus.denied) ||
              req.values.contains(PermissionStatus.permanentlyDenied)) {
            await openAppSettings(); // Open app settings if permission is denied again
          }
        }
      }

      return false;
    }
    return true;
  }

  static Future<bool> storageAndPhotosPermissionRequest() async {
    bool isGranted = false;

    if (UniversalPlatform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      if (androidInfo.version.sdkInt <= 32) {
        isGranted = await Permission.storage.request().isGranted;
      } else {
        isGranted = await Permission.photos.request().isGranted;
      }
    }

    if (!isGranted) {
      await [Permission.mediaLibrary].request();
      return false;
    }

    return true;
  }

  static Future<bool> requestStoragePermission() async {
    try {
      final permissionStatus = await Permission.manageExternalStorage.request();
      if (permissionStatus.isGranted) {
        // Permission is already granted.
        logPrint('Permission is already granted');
        return true;
      } else if (permissionStatus.isDenied) {
        // We didn't ask for permission yet or the permission has been denied before but not permanently.
        logPrint('Permission is denied');
        return false;
      } else if (permissionStatus.isPermanentlyDenied) {
        // Permission is permanently denied.
        logPrint('Permission is permanently denied');

        return false;
      } else {
        // Permission is already granted.
        logPrint('Permission is already granted');
        return true;
      }
    } catch (e) {
      return false;
    }
  }

  static Future<bool> requestStoragePermission1({
    required BuildContext context,
  }) async {
    // final tr = context.tr;
    try {
      final permissionStatus = await Permission.manageExternalStorage.request();

      if (permissionStatus.isDenied || permissionStatus.isPermanentlyDenied) {
        final PermissionStatus req = await Permission.manageExternalStorage
            .request();

        if (req == PermissionStatus.denied ||
            req == PermissionStatus.permanentlyDenied) {
          // We didn't ask for permission yet or the permission has been denied before but not permanently.
          logPrint('Permission is denied.');

          UIHelper.showSnackBar(
            'tr.storage_disabled',
            action: SnackBarAction(
              label: 'tr.ok',
              onPressed: () async {
                await openAppSettings();
              },
            ),
          );

          return false;
        } else {
          return true;
        }
      } else {
        return true;
      }
    } catch (e) {
      UIHelper.showToastMessage(e.toString(), status: ToastStatus.error);
      return false;
    }
  }

  ///TODO don't forget to handel  this
  static Future<bool> storagePermission() async {
    final DeviceInfoPlugin info = DeviceInfoPlugin();
    final AndroidDeviceInfo androidInfo = await info.androidInfo;
    logPrint('releaseVersion : ${androidInfo.version.release}');

    final int androidVersion = int.parse(androidInfo.version.release);
    bool havePermission = false;

    // Here you can use android api level
    // like android api level 33 = android 13
    // This way you can also find out how to request storage permission

    if (androidVersion >= 13) {
      final request = await [
        Permission.videos,
        Permission.photos,
        //..... as needed
      ].request();

      havePermission = request.values.every(
        (status) => status == PermissionStatus.granted,
      );
    } else {
      final status = await Permission.storage.request();
      havePermission = status.isGranted;
    }

    if (!havePermission) {
      // if no permission then open app-setting
      await openAppSettings();
    }

    return havePermission;
  }

  static Future<bool> requestCameraPermission({
    required BuildContext context,
  }) async {
    // final tr = context.tr;
    try {
      final permissionStatus = await Permission.camera.request();

      if (permissionStatus.isDenied || permissionStatus.isPermanentlyDenied) {
        final PermissionStatus req = await Permission.camera.request();

        if (req == PermissionStatus.denied ||
            req == PermissionStatus.permanentlyDenied) {
          // We didn't ask for permission yet or the permission has been denied before but not permanently.
          logPrint('Permission is denied.');

          UIHelper.showSnackBar(
            'tr.camera_disabled',
            action: SnackBarAction(
              label: 'tr.ok',
              onPressed: () async {
                await openAppSettings();
              },
            ),
          );

          return false;
        } else {
          return true;
        }
      } else {
        return true;
      }
    } catch (e) {
      UIHelper.showToastMessage(e.toString(), status: ToastStatus.error);
      return false;
    }
  }

  static Future<bool> requestNotificationPolicy() async {
    final isGranted = await Permission.accessNotificationPolicy
        .request()
        .isGranted;
    if (!isGranted) {
      final check = await [Permission.accessNotificationPolicy].request();

      if (check.values.contains(PermissionStatus.denied) ||
          check.values.contains(PermissionStatus.permanentlyDenied)) {
        final req = await [Permission.accessNotificationPolicy].request();

        if (req.values.contains(PermissionStatus.denied) ||
            req.values.contains(PermissionStatus.permanentlyDenied)) {
          openAppSettings();
        }
      }

      return false;
    }
    return true;
  }
}
