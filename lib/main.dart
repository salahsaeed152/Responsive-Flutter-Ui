import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:logging/logging.dart';
import 'package:reckit_flutter_task/core/extensions/future_extensions.dart';
import 'package:reckit_flutter_task/core/storage/cache_helper.dart';
import 'package:reckit_flutter_task/core/theme/utils/app_theme.dart';
import 'package:reckit_flutter_task/firebase_options.dart';

import 'app.dart';
import 'core/providers/device_info_providers.dart';
import 'core/providers/provider_observers.dart';
import 'core/services/logger.dart';
import 'core/utils/riverpod_framework.dart';

part 'main_initializer.dart';

void main() async {
  final container = await _mainInitializer();
  runApp(UncontrolledProviderScope(container: container, child: const MyApp()));
}
