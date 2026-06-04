import 'package:accrue_app/firebase_options.dart';
import 'package:accrue_app/injection.dart';
import 'package:accrue_app/ui/routes/route_page.dart';
import 'package:accrue_app/ui/theme/app_theme_data.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:app_logging/app_logging.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final bool shouldInitFirebase =
      kIsWeb ||
      defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS;
  if (shouldInitFirebase) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }
  AppLogging.I.init();
  await Injection.register();
  runApp(MyApp(router: const RoutePage().routes));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.router});

  final GoRouter router;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 884),
      minTextAdapt: true,
      splitScreenMode: true,
      child: GlobalLoaderOverlay(
        child: MaterialApp.router(
          themeMode: ThemeMode.light,
          darkTheme: AppThemeData.dark,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          routerConfig: router,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppThemeData.light,
          title: 'Accrue',
        ),
      ),
    );
  }
}
