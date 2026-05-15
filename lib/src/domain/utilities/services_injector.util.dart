import 'dart:developer' show log;

import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/local/key_value_storage_service.dart';
import 'package:rovvo/src/data/data_sources/remote/api_service.dart';
import 'package:rovvo/src/data/data_sources/remote/providers/dio_service_provider.dart';
import 'package:rovvo/src/domain/services/analytics/analytics.service.dart';
import 'package:rovvo/src/domain/services/navigation/interface/navigation_service_interface.dart';
import 'package:rovvo/src/domain/services/navigation/navigation.service.dart';
import 'package:rovvo/src/domain/services/path_provider.services.dart';
import 'package:rovvo/src/domain/utilities/snackbar_manager.util.dart';

/// Handles registration and disposal of app services.
class ServicesInjector {
  ServicesInjector._();

  /// Initialize and register all services.
  static Future<void> initializeServices() async {
    log('Initializing services...');

    // Async service - must await initialization
    await Get.putAsync(() async {
      final service = KeyValueStorageService();
      await service.initStorage();
      return service;
    }, permanent: true);

    Get
      // Lazy services (created on first use)
      ..lazyPut(() => ApiService(defaultDioServiceProvider))
      // Permanent services (live for app lifetime)
      ..put<NavigationServiceInterface>(NavigationService(), permanent: true)
      ..lazyPut<PathProviderService>(PathProviderService.new, fenix: true)
      ..lazyPut(SnackbarManager.new, fenix: true);
    // ..put(AnalyticsService(), permanent: true);

    log('Services initialized successfully');
  }

  /// Dispose all registered services.
  static void disposeServices() {
    log('Disposing services...');

    Get
      ..delete<ApiService>(force: true)
      ..delete<PathProviderService>(force: true)
      ..delete<NavigationServiceInterface>(force: true)
      ..delete<AnalyticsService>(force: true)
      ..delete<KeyValueStorageService>(force: true);

    log('Services disposed');
  }
}
