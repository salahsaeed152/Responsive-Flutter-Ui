import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:universal_platform/universal_platform.dart';

Future<T?> pushScreen<T>(BuildContext context, Widget screen) {
  return Navigator.of(context).push(
    UniversalPlatform.isIOS
        ? CupertinoPageRoute(builder: (context) => screen)
        : MaterialPageRoute(builder: (context) => screen),
  );
}

Future<T?> popThenPushScreen<T>(BuildContext context, Widget screen) {
  popScreen(context);
  return Navigator.of(context).push(
    UniversalPlatform.isIOS
        ? CupertinoPageRoute(builder: (context) => screen)
        : MaterialPageRoute(builder: (context) => screen),
  );
}

void popScreen<T>(BuildContext context, [T? result]) {
  return Navigator.of(context).pop(result);
}

CustomTransitionPage<Widget> buildPageWithSlideTransition({
  required Widget child,
  required GoRouterState state,
}) {
  return CustomTransitionPage(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 400),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0);
      const end = Offset.zero;
      const curve = Curves.easeOut;

      final tween = Tween(
        begin: begin,
        end: end,
      ).chain(CurveTween(curve: curve));

      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}
