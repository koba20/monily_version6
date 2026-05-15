import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show ScreenUtil;
import 'package:form_builder_validators/localization/l10n.dart';
import 'package:get/get.dart';
import 'package:rovvo/generated/l10n/app_localizations.dart';
import 'package:rovvo/src/data/data_sources/local/listeners/localization.listener.dart';
import 'package:rovvo/src/data/data_sources/local/listeners/theme.listener.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/domain/utilities/services_injector.util.dart';
import 'package:rovvo/src/domain/utilities/session_timeout_manager.dart';
import 'package:rovvo/src/presentation/themes/themes.dart';

class RovvoApp extends StatefulWidget {
  const RovvoApp({super.key});

  @override
  State<RovvoApp> createState() => _RovvoAppState();
}

class _RovvoAppState extends State<RovvoApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    // Adding this here as a fallback for iOS,
    // but it's not also reliable as iOS forcibly terminates the app

    WidgetsBinding.instance.removeObserver(this);
    _cleanupApp();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // This mainly works on android and is not reliable on iOS
    if (state == AppLifecycleState.detached) {
      _cleanupApp();
    }
  }

  void _cleanupApp() {
    ServicesInjector.disposeServices();
  }

  @override
  Widget build(BuildContext context) {
    const showDebugBanner = false;
    final navigatorObservers = <NavigatorObserver>[
      navigationService.observer,
    ];

    return ThemeListener(
      builder: (themeMode, _) {
        return LocalizationListener(
          builder: (locale, _) {
            return SessionTimeoutManager(
              child: GetMaterialApp(
                title: 'Rovvo',
                getPages: AppPages.pages,
                initialRoute: AppPages.initial,
                navigatorKey: navigationService.navigatorKey,
                navigatorObservers: navigatorObservers,
                debugShowCheckedModeBanner: showDebugBanner,
                defaultTransition: Transition.rightToLeft,
                transitionDuration: const Duration(milliseconds: 250),
                theme: lightThemeData,
                darkTheme: darkThemeData,
                themeMode: themeMode,
                fallbackLocale: const Locale('en'),
                localizationsDelegates: const [
                  ...AppLocalizations.localizationsDelegates,
                  ...FormBuilderLocalizations.localizationsDelegates,
                ],
                supportedLocales: const [
                  ...AppLocalizations.supportedLocales,
                  ...FormBuilderLocalizations.supportedLocales,
                ],
                locale: Locale(locale.value ?? 'en'),
                builder: (context, widget) {
                  ScreenUtil.init(
                    context,
                    designSize: const Size(375, 812),
                    minTextAdapt: true,
                    splitScreenMode: true,
                  );

                  return MediaQuery(
                    data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
                    child: widget ?? const SizedBox.shrink(),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
