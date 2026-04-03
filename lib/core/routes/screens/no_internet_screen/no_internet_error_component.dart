import 'package:flutter/material.dart';
import 'package:reckit_flutter_task/core/extensions/ctx_extension.dart';
import 'package:reckit_flutter_task/core/styles/sizes.dart';
import 'package:reckit_flutter_task/core/utils/riverpod_framework.dart';

class NoInternetErrorComponent extends StatelessWidget {
  const NoInternetErrorComponent({super.key});

  @override
  Widget build(BuildContext context) {
    final tr = context.tr;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        // const DeliveryLoadingAnimation(),
        const SizedBox(height: Sizes.marginV32),
        Text(
          tr.noInternetConnection,
          // style: AppTextStyle.f20(context),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: Sizes.marginV12),
        Text(
          tr.pleaseCheckYourDeviceNetwork,
          // style: AppTextStyle.f14(context),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: Sizes.marginV32),
        HookConsumer(
          builder: (context, ref, child) {
            // final networkInfo = ref.watch(networkInfoProvider);
            //   final isLoading = useState<bool>(false);
            //
            //   Future<void> retryOnPressed() async {
            //     if (isLoading.value) return;
            //
            //     isLoading.value = true;
            //     await networkInfo.hasInternetConnection.then(
            //       (value) {
            //         if (value) {
            //           if (context.mounted) const SplashRoute().go(context);
            //         }
            //       },
            //     );
            //     isLoading.value = false;
            //   }
            //
            //   return CustomElevatedButton(
            //     onPressed: retryOnPressed,
            //     buttonColor: Theme.of(context).colorScheme.primary,
            //     child: Text(
            //       tr.retry.toUpperCase(),
            //       style: AppTextStyle.coloredElevatedButton(context),
            //     ),
            //   );

            return Text(
              tr.retry.toUpperCase(),
              // style: AppTextStyle.coloredElevatedButton(context),
            );
          },
        ),
      ],
    );
  }
}
