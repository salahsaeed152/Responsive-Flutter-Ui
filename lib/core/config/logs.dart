import 'dart:developer';

import 'package:flutter/foundation.dart';

void logPrint(String message, {String name = ''}) {
  if (kDebugMode) {
    log(message.toString(), name: name);
  }
}

///

// class AppRouterObserver extends AutoRouterObserver {
//   @override
//   void didPush(Route route, Route? previousRoute) {
//     logPrint('New route pushed: ${route.settings.name}');
//   }
//
//   // only override to observer tab routes
//   @override
//   void didInitTabRoute(TabPageRoute route, TabPageRoute? previousRoute) {
//     logPrint('Tab route visited: ${route.name}');
//   }
//
//   @override
//   void didChangeTabRoute(TabPageRoute route, TabPageRoute previousRoute) {
//     logPrint('Tab route re-visited: ${route.name}');
//   }
//
//   @override
//   void didReplace({Route? newRoute, Route? oldRoute}) {
//     logPrint(
//       'route ${oldRoute?.settings.name}  replaced with : ${newRoute?.settings.name}',
//     );
//     super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
//   }
//
//   @override
//   void didPop(Route route, Route? previousRoute) {
//     logPrint('Pop ${route.settings.name}');
//     super.didPop(route, previousRoute);
//   }
// }
