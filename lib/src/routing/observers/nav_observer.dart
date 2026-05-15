import 'package:flutter/material.dart';
import 'package:rovvo/src/domain/services/navigation/navigation.service.dart' show NavigationService;

/// Navigator observer that tracks route changes for [NavigationService].
///
/// This observer maintains the route stack in the navigation service,
/// which is used for features like deep linking and back navigation.
class NavigationObserver extends NavigatorObserver {
  NavigationObserver(this.service);

  final NavigationService service;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    // add pushed route to top
    service.stack.add(route);
    _updateCurrentRoute();
    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    // remove the popped route
    service.stack.remove(route);
    _updateCurrentRoute();
    super.didPop(route, previousRoute);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    // remove explicitly removed route
    service.stack.remove(route);
    _updateCurrentRoute();
    super.didRemove(route, previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    if (oldRoute != null) {
      final idx = service.stack.indexOf(oldRoute);
      if (idx >= 0 && newRoute != null) {
        service.stack[idx] = newRoute;
      } else if (idx < 0 && newRoute != null) {
        // fallback: push the new one if old wasn't tracked
        service.stack.add(newRoute);
      }
    } else if (newRoute != null) {
      service.stack.add(newRoute);
    }

    _updateCurrentRoute();
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
  }

  /// Updates [NavigationService.currentRoute] and [NavigationService.currentRouteIsDialog]
  /// based on the top route in the stack.
  void _updateCurrentRoute() {
    if (service.stack.isEmpty) {
      service.updateCurrentRoute('', isDialogOrBottomSheet: false);
      return;
    }

    final topRoute = service.stack.last;
    final routeName = topRoute.settings.name ?? topRoute.runtimeType.toString();
    final isDialogOrBottomSheet = _isDialogOrBottomSheetRoute(topRoute);

    service.updateCurrentRoute(routeName, isDialogOrBottomSheet: isDialogOrBottomSheet);
  }

  /// Determines if a route is a dialog or popup (bottom sheet, dialog, etc.).
  bool _isDialogOrBottomSheetRoute(Route<dynamic> route) {
    // PopupRoute is the base class for dialogs, bottom sheets, and popups
    if (route is PopupRoute) return true;

    // Check for fullscreenDialog flag on PageRoute
    if (route is PageRoute && route.fullscreenDialog) return true;

    return false;
  }
}
