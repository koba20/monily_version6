import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/local/key_value_storage_service.dart';
import 'package:rovvo/src/routing/app_pages.dart';
import 'package:rovvo/src/routing/middlewares/middlewares.dart';

class AuthMiddleware extends RouteMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    // Check if user has a session
    if (route == Routes.onboarding) {
      if (keyValueStorageService.isAppPINLocked()) {
        return RouteSettings(
          name: Routes.signInViaPin,
          arguments: Get.arguments,
        );
      }
    }
    return null;
  }
}
