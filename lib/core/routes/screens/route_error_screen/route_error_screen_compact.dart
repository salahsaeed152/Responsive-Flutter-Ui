import 'package:flutter/material.dart';
import 'package:reckit_flutter_task/core/routes/screens/full_screen_scaffold.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';

import 'route_error_component.dart';

class ErrorScreenCompact extends StatelessWidget {
  const ErrorScreenCompact({super.key, this.error});

  final String? error;

  @override
  Widget build(BuildContext context) {
    return FullScreenScaffold(
      body: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: Sizes.screenPaddingV16,
                horizontal: Sizes.screenPaddingH28,
              ),
              child: RouteErrorComponent(error: error),
            ),
          ),
        ],
      ),
    );
  }
}
