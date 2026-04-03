import 'package:flutter/material.dart';
import 'package:reckit_flutter_task/core/extensions/ctx_extension.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';
import 'package:reckit_flutter_task/core/theme/utils/typography.dart';
// import 'package:reckit_flutter_task/features/home/presentation/screens/home_screen.dart';
import 'package:reckit_flutter_task/widgets/buttons/custom_elevated_button.dart';

class RouteErrorComponent extends StatelessWidget {
  const RouteErrorComponent({super.key, this.error});

  final String? error;

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text(
          error ?? tr.screenNotFound,
          style: AppTextStyle.headlineSmall.copyWith(
            fontWeight: FontSizes.fontWeightSemiBold,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: Sizes.marginV28),
        CustomElevatedButton(
          onPressed: () {
            // context.go(HomeScreen.path);
          },
          buttonColor: Theme.of(context).colorScheme.primary,
          child: Text(
            tr.goToHome,
            style: AppTextStyle.titleMedium.copyWith(
              color: Colors.white,
              fontWeight: FontSizes.fontWeightSemiBold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
