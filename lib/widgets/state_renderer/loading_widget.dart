import 'package:flutter/material.dart';
import 'package:universal_platform/universal_platform.dart';

void showLoading(BuildContext context) {
  showAdaptiveDialog(
    context: context,
    builder: (context) => const Dialog(
      backgroundColor: Colors.transparent,
      child: LoadingWidget(),
    ),
  );
}

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Transform.scale(
        scale: UniversalPlatform.isIOS ? 2 : 1,
        child: CircularProgressIndicator.adaptive(
          valueColor: AlwaysStoppedAnimation(
            Theme.of(context).colorScheme.primary,
          ),
          backgroundColor: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
