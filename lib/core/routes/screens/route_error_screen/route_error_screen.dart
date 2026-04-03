import 'package:flutter/material.dart';
import 'package:reckit_flutter_task/core/extensions/app_error_extension.dart';

// import 'package:reckit_flutter_task/features/app_init/presentation/screens/splash_screen.dart';

import '../../../../widgets/responsive_widgets/responsive_layouts.dart';
import '../../../utils/riverpod_framework.dart';
import 'route_error_screen_compact.dart';

class RouteErrorScreen extends HookConsumerWidget {
  const RouteErrorScreen(this.error, {super.key});

  final Exception? error;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopScope(
      canPop: false,
      // onPopInvokedWithResult: (_, _) => context.go(SplashScreen.path),
      child: WindowClassLayout(
        compact: (_) => OrientationLayout(
          portrait: (_) =>
              ErrorScreenCompact(error: error?.errorMessage(context)),
        ),
      ),
    );
  }
}
