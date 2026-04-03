import 'package:flutter/material.dart';

// import 'package:reckit_flutter_task/features/app_init/presentation/screens/splash_screen.dart';

import '../../../../widgets/responsive_widgets/responsive_layouts.dart';
import '../../../utils/riverpod_framework.dart';
import 'no_internet_screen_compact.dart';

class NoInternetScreen extends HookConsumerWidget {
  static const path = '/NoInternetRoute';
  const NoInternetScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopScope(
      canPop: false,
      // onPopInvokedWithResult: (_, _) => context.go(SplashScreen.path),
      child: WindowClassLayout(
        compact: (_) =>
            OrientationLayout(portrait: (_) => const NoInternetScreenCompact()),
      ),
    );
  }
}
