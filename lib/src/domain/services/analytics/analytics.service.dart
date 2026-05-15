import 'dart:developer' show log;

import 'package:get/get.dart';

/// Analytics event names.
enum AnalyticsEvent { appOpen, login, logout, signUp, screenView, buttonClick, error }

/// Service for tracking analytics events.
class AnalyticsService extends GetxService {
  /// Log an analytics event.
  void logEvent(AnalyticsEvent event, {Map<String, dynamic>? parameters}) {
    log('Analytics: ${event.name} - $parameters');
  }

  /// Log a screen view.
  void logScreenView(String screenName, {String? screenClass}) {
    logEvent(
      AnalyticsEvent.screenView,
      parameters: {'screen_name': screenName, 'screen_class': ?screenClass},
    );
  }

  /// Log user properties.
  void setUserProperties({String? userId, Map<String, dynamic>? properties}) {
    log('Analytics: Set user properties - userId: $userId, properties: $properties');
  }

  /// Reset analytics (on logout).
  void reset() {
    log('Analytics: Reset');
  }
}
