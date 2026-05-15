import 'dart:developer' show log;

import 'package:flutter/material.dart';

class CreateAccountNavigatorObserver extends NavigatorObserver {
  CreateAccountNavigatorObserver({
    this.onPop,
  });

  final void Function(String? routeName)? onPop;

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    log('Route popped: ${route.settings.name}');
    onPop?.call(route.settings.name);
    super.didPop(route, previousRoute);
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    log('Route pushed: ${route.settings.name}');
    super.didPush(route, previousRoute);
  }
}
