import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/domain/services/navigation/interface/navigation_service_interface.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart' show JSON;
import 'package:rovvo/src/routing/observers/nav_observer.dart';

// Export app pages for convenience
export 'package:rovvo/src/routing/app_pages.dart';

final navigationService = Get.find<NavigationServiceInterface>();

/// Implementation of [NavigationServiceInterface].
///
/// This implementation uses:
/// - custom dialog and bottom sheet handling with blur effect and transition animations
/// - integration with `NavigationObserver` to keep track of route changes and update state accordingly
/// - navigator key management to allow navigation from anywhere in the app
class NavigationService implements NavigationServiceInterface {
  NavigationService({
    GlobalKey<NavigatorState>? navigatorKey,
    NavigatorObserver? observer,
  }) {
    _navigatorKey = navigatorKey ?? GlobalKey<NavigatorState>();
    _observer = observer ?? NavigationObserver(this);
  }

  late final GlobalKey<NavigatorState> _navigatorKey;
  late final NavigatorObserver _observer;

  final _nestedNavigators = <String, GlobalKey<NavigatorState>>{};

  final _currentRoute = ''.obs;
  final _currentRouteIsDialogOrBottomSheet = false.obs;
  final _stack = <Route<dynamic>>[].obs;

  @override
  GlobalKey<NavigatorState> get navigatorKey => _navigatorKey;

  @override
  NavigatorObserver get observer => _observer;

  @override
  String get currentRoute => _currentRoute.value;

  @override
  bool get currentRouteIsDialog => _currentRouteIsDialogOrBottomSheet.value;

  @override
  List<String?> get stackNames => _stack.map((r) => r.settings.name ?? r.runtimeType.toString()).toList();

  @override
  bool get canGoBack => _navigatorKey.currentState?.canPop() ?? false;

  @override
  bool get userIsLoggedIn => currentRoute.contains('/app');

  List<Route<dynamic>> get stack => _stack;

  @override
  BuildContext? get navigationContext =>
      _navigatorKey.currentContext ??
      (_navigatorKey.currentState != null && (_navigatorKey.currentState?.mounted ?? false)
          ? _navigatorKey.currentState?.context
          : null);

  @override
  BuildContext? get overlayContext {
    BuildContext? overlay;
    _navigatorKey.currentState?.overlay?.context.visitChildElements((element) {
      overlay = element;
    });
    return overlay;
  }

  /// Called by [NavigationObserver] to update the current route state.
  void updateCurrentRoute(String routeName, {required bool isDialogOrBottomSheet}) {
    _currentRoute
      ..value = routeName
      ..refresh();
    _currentRouteIsDialogOrBottomSheet
      ..value = isDialogOrBottomSheet
      ..refresh();
    // log('Current route updated: $routeName (isDialogOrBottomSheet: $isDialogOrBottomSheet)');
  }

  @override
  Future<T?>? navigateToPage<T>(PageRoute<T> route) {
    return _navigatorKey.currentState?.push<T>(route);
  }

  @override
  Future<dynamic>? navigateTo(
    String routeName, {
    dynamic arguments,
    Map<String, String>? parameters,
  }) {
    return _navigatorKey.currentState?.pushNamed<dynamic>(
      routeName,
      arguments: arguments,
    );
  }

  @override
  Future<void> navigateToReplace(
    String routeName, {
    dynamic arguments,
    Map<String, String>? parameters,
  }) async {
    return _navigatorKey.currentState?.pushReplacementNamed<void, void>(
      routeName,
      arguments: arguments,
    );
  }

  @override
  Future<dynamic>? popAndPushNamed<T>(
    String routeName, {
    Object? result,
    Object? arguments,
  }) async {
    return _navigatorKey.currentState?.popAndPushNamed(
      routeName,
      result: result,
      arguments: arguments,
    );
  }

  @override
  void popUntil(String endRoute) {
    return _navigatorKey.currentState?.popUntil(
      (route) => route.settings.name == endRoute,
    );
  }

  @override
  Future<void> navigateToAndRemoveUntil(
    String newRouteName, {
    dynamic arguments,
    String? endRoute,
  }) async {
    if (currentRoute == newRouteName) {
      return;
    }

    if (endRoute?.isNotEmpty ?? false) {
      return _navigatorKey.currentState?.pushNamedAndRemoveUntil<void>(
        newRouteName,
        (route) {
          final name = route.settings.name ?? route.runtimeType.toString();
          return name == endRoute;
        },
        arguments: arguments,
      );
    }

    // No endRoute - check if new route is still in stack
    if (stackNames.contains(newRouteName)) {
      return _navigatorKey.currentState?.popUntil((route) {
        final name = route.settings.name ?? route.runtimeType.toString();
        return name == newRouteName;
      });
    }

    return _navigatorKey.currentState?.pushNamedAndRemoveUntil<void>(
      newRouteName,
      (route) => false, // Pop everything
      arguments: arguments,
    );
  }

  @override
  void goBack({dynamic result}) {
    if (canGoBack) {
      return _navigatorKey.currentState?.pop(result);
    }
  }

  @override
  void goBackMultipleTimes(int popTimes) {
    final effectivePopTimes = popTimes < 1 ? 1 : popTimes;

    var count = 0;

    final back = _navigatorKey.currentState?.popUntil((route) => count++ == effectivePopTimes);

    return back;
  }

  @override
  Future<T?> openBottomSheet<T>(
    Widget page, {
    required String routeName,
    Color? barrierColor,
    bool? ignoreSafeArea,
    bool isScrollControlled = true,
    bool useRootNavigator = false,
    bool isDismissible = true,
    bool enableDrag = true,
    JSON? arguments,
    Duration enterBottomSheetDuration = const Duration(milliseconds: 200),
    Duration exitBottomSheetDuration = const Duration(milliseconds: 200),
  }) async {
    if (navigationContext == null) {
      return null;
    }

    final effectiveRouteName = routeName.startsWith('/') ? routeName : '$currentRoute/$routeName';

    return showModalBottomSheet<T>(
      context: navigationContext!,
      routeSettings: RouteSettings(
        name: effectiveRouteName,
        arguments: arguments,
      ),
      isScrollControlled: isScrollControlled,
      backgroundColor: Colors.transparent,
      barrierColor: barrierColor,
      useRootNavigator: useRootNavigator,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      sheetAnimationStyle: AnimationStyle(
        curve: Curves.fastEaseInToSlowEaseOut,
        reverseCurve: Curves.fastOutSlowIn,
        duration: enterBottomSheetDuration,
        reverseDuration: exitBottomSheetDuration,
      ),
      transitionAnimationController: AnimationController(
        duration: enterBottomSheetDuration,
        reverseDuration: exitBottomSheetDuration,
        vsync: _navigatorKey.currentState!,
      ),
      builder: (BuildContext context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
          child: page,
        );
      },
    );
  }

  @override
  Future<T?> openDialog<T>(
    Widget page, {
    required String routeName,
    Color barrierColor = Colors.black54,
    bool isDismissible = false,
    GlobalKey<NavigatorState>? navigatorKey,
    Widget Function(BuildContext, Animation<double>, Animation<double>)? pageBuilder,
    Curve transitionCurve = Curves.fastEaseInToSlowEaseOut,
    Duration transitionDuration = const Duration(milliseconds: 200),
    bool isPopupDialog = false,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)? transitionsBuilder,
  }) async {
    if (currentRoute == routeName) {
      // Don't open same dialog twice
      return null;
    }

    return (navigatorKey ?? _navigatorKey).currentState?.push<T>(
      PageRouteBuilder<T>(
        opaque: !isPopupDialog,
        fullscreenDialog: true,
        transitionDuration: transitionDuration,
        reverseTransitionDuration: transitionDuration,
        barrierColor: barrierColor,
        barrierDismissible: isDismissible,
        pageBuilder:
            pageBuilder ??
            (context, _, _) {
              if (isPopupDialog) {
                return BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                  child: page,
                );
              }
              return page;
            },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          if (transitionsBuilder != null) {
            return transitionsBuilder(context, animation, secondaryAnimation, child);
          }

          final curvedAnimation = CurvedAnimation(
            parent: animation,
            curve: transitionCurve,
          );

          if (isPopupDialog) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 1),
                end: Offset.zero,
              ).animate(curvedAnimation),
              child: child,
            );
          }

          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1, 0),
              end: Offset.zero,
            ).animate(curvedAnimation),
            child: child,
          );
        },
        settings: RouteSettings(name: routeName),
      ),
    );
  }

  @override
  void registerNestedNavigator(String id, GlobalKey<NavigatorState> key) {
    _nestedNavigators[id] = key;
  }

  @override
  void unregisterNestedNavigator(String id) {
    _nestedNavigators.remove(id);
  }

  @override
  Future<dynamic>? nestedPush(String id, String route, {dynamic arguments}) {
    return _nestedNavigators[id]?.currentState?.pushNamed(
      route,
      arguments: arguments,
    );
  }

  @override
  void nestedPop(String id, {dynamic result}) {
    _nestedNavigators[id]?.currentState?.pop(result);
  }
}
