import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
  DefaultFirebaseOptions._();

  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const String _firebaseProjectId = String.fromEnvironment(
    'FIREBASE_PROJECT_ID',
  );
  static const String _firebaseMessagingSenderId = String.fromEnvironment(
    'FIREBASE_MESSAGING_SENDER_ID',
  );
  static const String _firebaseStorageBucket = String.fromEnvironment(
    'FIREBASE_STORAGE_BUCKET',
  );

  static const String _androidApiKey = String.fromEnvironment(
    'FIREBASE_ANDROID_API_KEY',
  );
  static const String _androidAppId = String.fromEnvironment(
    'FIREBASE_ANDROID_APP_ID',
  );

  static const String _iosApiKey = String.fromEnvironment(
    'FIREBASE_IOS_API_KEY',
  );
  static const String _iosAppId = String.fromEnvironment('FIREBASE_IOS_APP_ID');
  static const String _iosBundleId = String.fromEnvironment(
    'FIREBASE_IOS_BUNDLE_ID',
  );

  static const String _webApiKey = String.fromEnvironment(
    'FIREBASE_WEB_API_KEY',
  );
  static const String _webAppId = String.fromEnvironment('FIREBASE_WEB_APP_ID');
  static const String _webAuthDomain = String.fromEnvironment(
    'FIREBASE_WEB_AUTH_DOMAIN',
  );
  static const String _webMeasurementId = String.fromEnvironment(
    'FIREBASE_WEB_MEASUREMENT_ID',
  );

  static const String _windowsApiKey = String.fromEnvironment(
    'FIREBASE_WINDOWS_API_KEY',
  );
  static const String _windowsAppId = String.fromEnvironment(
    'FIREBASE_WINDOWS_APP_ID',
  );
  static const String _windowsAuthDomain = String.fromEnvironment(
    'FIREBASE_WINDOWS_AUTH_DOMAIN',
  );
  static const String _windowsMeasurementId = String.fromEnvironment(
    'FIREBASE_WINDOWS_MEASUREMENT_ID',
  );

  static FirebaseOptions get android => FirebaseOptions(
    apiKey: _require('FIREBASE_ANDROID_API_KEY', _androidApiKey),
    appId: _require('FIREBASE_ANDROID_APP_ID', _androidAppId),
    messagingSenderId: _require(
      'FIREBASE_MESSAGING_SENDER_ID',
      _firebaseMessagingSenderId,
    ),
    projectId: _require('FIREBASE_PROJECT_ID', _firebaseProjectId),
    storageBucket: _require('FIREBASE_STORAGE_BUCKET', _firebaseStorageBucket),
  );

  static FirebaseOptions get ios => FirebaseOptions(
    apiKey: _require('FIREBASE_IOS_API_KEY', _iosApiKey),
    appId: _require('FIREBASE_IOS_APP_ID', _iosAppId),
    messagingSenderId: _require(
      'FIREBASE_MESSAGING_SENDER_ID',
      _firebaseMessagingSenderId,
    ),
    projectId: _require('FIREBASE_PROJECT_ID', _firebaseProjectId),
    storageBucket: _require('FIREBASE_STORAGE_BUCKET', _firebaseStorageBucket),
    iosBundleId: _require('FIREBASE_IOS_BUNDLE_ID', _iosBundleId),
  );

  static FirebaseOptions get web => FirebaseOptions(
    apiKey: _require('FIREBASE_WEB_API_KEY', _webApiKey),
    appId: _require('FIREBASE_WEB_APP_ID', _webAppId),
    messagingSenderId: _require(
      'FIREBASE_MESSAGING_SENDER_ID',
      _firebaseMessagingSenderId,
    ),
    projectId: _require('FIREBASE_PROJECT_ID', _firebaseProjectId),
    authDomain: _require('FIREBASE_WEB_AUTH_DOMAIN', _webAuthDomain),
    storageBucket: _require('FIREBASE_STORAGE_BUCKET', _firebaseStorageBucket),
    measurementId: _require('FIREBASE_WEB_MEASUREMENT_ID', _webMeasurementId),
  );

  static FirebaseOptions get macos => FirebaseOptions(
    apiKey: _require('FIREBASE_IOS_API_KEY', _iosApiKey),
    appId: _require('FIREBASE_IOS_APP_ID', _iosAppId),
    messagingSenderId: _require(
      'FIREBASE_MESSAGING_SENDER_ID',
      _firebaseMessagingSenderId,
    ),
    projectId: _require('FIREBASE_PROJECT_ID', _firebaseProjectId),
    storageBucket: _require('FIREBASE_STORAGE_BUCKET', _firebaseStorageBucket),
    iosBundleId: _require('FIREBASE_IOS_BUNDLE_ID', _iosBundleId),
  );

  static FirebaseOptions get windows => FirebaseOptions(
    apiKey: _require('FIREBASE_WINDOWS_API_KEY', _windowsApiKey),
    appId: _require('FIREBASE_WINDOWS_APP_ID', _windowsAppId),
    messagingSenderId: _require(
      'FIREBASE_MESSAGING_SENDER_ID',
      _firebaseMessagingSenderId,
    ),
    projectId: _require('FIREBASE_PROJECT_ID', _firebaseProjectId),
    authDomain: _require('FIREBASE_WINDOWS_AUTH_DOMAIN', _windowsAuthDomain),
    storageBucket: _require('FIREBASE_STORAGE_BUCKET', _firebaseStorageBucket),
    measurementId: _require(
      'FIREBASE_WINDOWS_MEASUREMENT_ID',
      _windowsMeasurementId,
    ),
  );

  static String _require(String key, String value) {
    if (value.isNotEmpty) return value;
    throw UnsupportedError(
      'Missing required Firebase config "$key". '
      'Provide it with --dart-define=$key=YOUR_VALUE.',
    );
  }
}
