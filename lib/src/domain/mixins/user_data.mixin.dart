import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/local/key_value_storage_service.dart';
import 'package:rovvo/src/data/dtos/user/user.dto.dart';

/// Mixin that provides user data access helpers.
mixin UserDataMixin on GetxController {
  /// Get the current cached user.
  UserDto get currentUser => keyValueStorageService.getLocalUser() ?? UserDto();

  /// Get user's email.
  String get userEmail => currentUser.email ?? '';

  /// Update the cached user.
  Future<void> updateCachedUser(UserDto user) async {
    await keyValueStorageService.cacheLocalUser(user);
  }
}
