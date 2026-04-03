import 'package:flutter/material.dart';
import 'package:reckit_flutter_task/core/routes/screens/full_screen_scaffold.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';

import 'no_internet_error_component.dart';

class NoInternetScreenCompact extends StatelessWidget {
  const NoInternetScreenCompact({super.key});

  @override
  Widget build(BuildContext context) {
    return const FullScreenScaffold(
      body: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: Sizes.screenPaddingV16,
                horizontal: Sizes.screenPaddingH28,
              ),
              child: NoInternetErrorComponent(),
            ),
          ),
        ],
      ),
    );
  }
}
