import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:reckit_flutter_task/core/routes/routes.dart';
import 'package:reckit_flutter_task/core/theme/utils/typography.dart';
import 'package:responsive_framework/responsive_framework.dart';

import 'core/config/constants.dart';
import 'core/helper/ui_helper.dart';
import 'core/language/l10n/app_localizations.dart';
import 'core/language/providers/language_provider.dart';
import 'core/routes/navigation_service.dart';
import 'core/theme/providers/current_app_theme_provider.dart';
import 'core/theme/utils/app_theme.dart';
import 'core/utils/riverpod_framework.dart';
import 'core/utils/scroll_behaviors.dart';

class MyApp extends HookConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);

    useOnPlatformBrightnessChange((previous, current) {
      ref.read(platformBrightnessProvider.notifier).update((_) => current);
    });

    final locale = ref.watch(languageProvider);

    ThemeData getAppThem(String fontFamily, BuildContext context) {
      // logPrint('fontFamily: $fontFamily');
      return getThemeData(fontFamily, context);
    }

    return ScreenUtilInit(
      designSize: const Size(1440, 905),
      minTextAdapt: true,
      splitScreenMode: true,
      ensureScreenSize: true,
      useInheritedMediaQuery: true,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: const TextScaler.linear(1.0), boldText: false),
          child: MaterialApp.router(
            debugShowCheckedModeBanner: false,
            restorationScopeId: 'app',
            title: AppConstants.appName,
            color: Theme.of(context).colorScheme.primary,
            themeMode: ThemeMode.light,
            theme: getAppThem(
              locale.value?.fontFamily ?? FontSizes.familyEnglish,
              context,
            ),
            scaffoldMessengerKey: scaffoldMessengerKey,
            routerConfig: router,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: locale.value?.locale,
            builder: (context, child) {
              return ScrollConfiguration(
                behavior: MainScrollBehavior(),
                child: GestureDetector(
                  onTap: NavigationService.removeFocus,
                  child: ResponsiveBreakpoints.builder(
                    child: child!,
                    breakpoints: const [
                      // 📱 Extra Small / Small Phones
                      Breakpoint(start: 0, end: 319, name: 'SMALL_PHONE'),

                      // 📱 Medium Phones
                      Breakpoint(start: 320, end: 429, name: 'MEDIUM_PHONE'),

                      // 📱 Phone on web
                      Breakpoint(start: 430, end: 599, name: PHONE),

                      // 📱 Mobile (iPhone, Android, etc.)
                      Breakpoint(start: 430, end: 599, name: MOBILE),

                      // 💻 Small Tablets (portrait iPads, small Android tablets)
                      Breakpoint(start: 600, end: 767, name: 'SMALL_TABLET'),

                      // 💻 Medium Tablets (standard iPads, landscape tablets)
                      Breakpoint(start: 768, end: 959, name: TABLET),

                      // 💻 Large Tablets (big iPads, small Chromebooks)
                      Breakpoint(start: 960, end: 1023, name: 'LARGE_TABLET'),

                      // 🖥 Small Desktop (low-res laptops)
                      Breakpoint(start: 1024, end: 1279, name: 'SMALL_DESKTOP'),

                      // 🖥 Standard Desktop (your base 1440px design)
                      Breakpoint(start: 1280, end: 1440, name: DESKTOP),

                      // 🖥💎 Large Desktop / 2K
                      Breakpoint(start: 1441, end: 1919, name: 'LARGE_DESKTOP'),

                      // 🖥🔹 4K and above
                      Breakpoint(start: 1920, end: double.infinity, name: '4K'),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
