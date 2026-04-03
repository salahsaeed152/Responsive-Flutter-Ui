part of '../../../main.dart';

Future<ProviderContainer> _mainInitializer() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    usePathUrlStrategy();
  }
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await _setupScreenUtil();
  _setupLogger();
  await _initFirebase();
  await CacheHelper().init();

  final container = ProviderContainer(
    observers: [ProviderLogger(), ProviderCrashlytics()],
  );
  // Warming-up androidDeviceInfoProvider to be used synchronously at AppTheme to setup the navigation bar
  // behavior for older Android versions without flickering (of the navigation bar) when app starts.
  await container.read(androidDeviceInfoProvider.future).suppressError();
  // Warming-up sharedPrefsAsyncProvider to be used synchronously at theme/locale. Not warming-up this
  // at splashServicesWarmup as theme/locale is used early at SplashScreen (avoid theme/locale flickering).
  // await container.read(sharedPrefsAsyncProvider.future).suppressError();

  // This Prevent closing native splash screen until we finish warming-up custom splash images.
  // App layout will be built but not displayed.
  widgetsBinding.deferFirstFrame();
  widgetsBinding.addPostFrameCallback((_) async {
    // Run any function you want to wait for before showing app layout.

    // When the native splash screen is fullscreen, iOS will not automatically show the notification
    // bar when the app loads. To show it, setEnabledSystemUIMode has to be explicitly set:
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

    // Set the system UI overlay style to match the app theme.
    SystemChrome.setSystemUIOverlayStyle(systemUIOverlayStyle);

    // Closes splash screen, and show the app layout.
    widgetsBinding.allowFirstFrame();
  });

  return container;
}

void _setupLogger() {
  hierarchicalLoggingEnabled = true;
  Logger.root.level = Level.ALL;
  Logger.root.onRecord.listen((LogRecord r) {
    if (r.loggerName.isEmpty) {
      loggerOnDataCallback()?.call(r);
    }
  });
}

Future<void> _initFirebase() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

Future<void> _setupScreenUtil() async {
  await ScreenUtil.ensureScreenSize();
}
