import 'package:flutter/material.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart' show JSON;

/// Abstract navigation service defining the contract for route management.
///
/// This service handles:
/// - Route navigation (push, pop, replace)
/// - Route stack tracking
/// - Bottom sheets and dialogs
/// - Navigator key management
///
/// Implementations:
/// - `GetXNavigationService` for GetX-based navigation
/// - `MockNavigationService` for testing
abstract class NavigationServiceInterface {
  /// Navigator key for accessing the navigator state.
  GlobalKey<NavigatorState> get navigatorKey;

  /// Navigator observer for tracking route changes.
  NavigatorObserver get observer;

  /// Current route name.
  String get currentRoute;

  /// Whether the current route is a dialog.
  bool get currentRouteIsDialog;

  /// List of route names in the navigation stack.
  List<String?> get stackNames;

  /// Whether the navigator can pop.
  bool get canGoBack;

  /// Whether the user is currently in an authenticated route.
  bool get userIsLoggedIn;

  /// Current navigation context, if available.
  BuildContext? get navigationContext;

  /// Overlay context for showing overlays.
  BuildContext? get overlayContext;

  /// Pushes a page route onto the navigation stack.
  Future<T?>? navigateToPage<T>(PageRoute<T> route);

  /// Navigates to a named route.
  Future<dynamic>? navigateTo(
    String routeName, {
    dynamic arguments,
    Map<String, String>? parameters,
  });

  /// Replaces the current route with a new one.
  Future<void> navigateToReplace(
    String routeName, {
    dynamic arguments,
    Map<String, String>? parameters,
  });

  /// Pops the current route and pushes a new one.
  Future<dynamic>? popAndPushNamed<T>(
    String routeName, {
    Object? result,
    Object? arguments,
  });

  /// Pops routes until reaching the specified route.
  void popUntil(String endRoute);

  /// Navigates to a route and removes routes until a condition is met.
  Future<void> navigateToAndRemoveUntil(
    String newRouteName, {
    dynamic arguments,
    String? endRoute,
  });

  /// Pops the current route, optionally with a result.
  void goBack({dynamic result});

  /// Pops multiple routes at once.
  void goBackMultipleTimes(int popTimes);

  /// Opens a modal bottom sheet.
  Future<T?> openBottomSheet<T>(
    Widget page, {
    required String routeName,
    Color? barrierColor,
    bool? ignoreSafeArea,
    bool isScrollControlled,
    bool useRootNavigator,
    bool isDismissible,
    bool enableDrag,
    JSON? arguments,
    Duration enterBottomSheetDuration,
    Duration exitBottomSheetDuration,
  });

  /// Opens a full-screen dialog with custom transitions.
  Future<T?> openDialog<T>(
    Widget page, {
    required String routeName,
    Color barrierColor,
    bool isDismissible,
    GlobalKey<NavigatorState>? navigatorKey,
    Widget Function(BuildContext, Animation<double>, Animation<double>)? pageBuilder,
    Curve transitionCurve,
    Duration transitionDuration,
    bool isPopupDialog,
    Widget Function(BuildContext, Animation<double>, Animation<double>, Widget)? transitionsBuilder,
  });

  // ─── Nested Navigation ───────────────────────────────────────────────────────

  /// Registers a nested navigator with the given [id].
  void registerNestedNavigator(String id, GlobalKey<NavigatorState> key);

  /// Unregisters a nested navigator with the given [id].
  void unregisterNestedNavigator(String id);

  /// Pushes a route onto the nested navigator with the given [id].
  Future<dynamic>? nestedPush(String id, String route, {dynamic arguments});

  /// Pops the current route from the nested navigator with the given [id].
  void nestedPop(String id, {dynamic result});
}
