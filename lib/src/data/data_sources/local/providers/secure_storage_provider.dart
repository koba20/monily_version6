import 'dart:developer' show log;

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_group.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_key.dart';
import 'package:rovvo/src/data/data_sources/local/providers/storage_provider.dart';
import 'package:rovvo/src/domain/utilities/env_variables.util.dart';

/// Secure storage implementation of [KeyValueStorageProvider].
///
/// Uses FlutterSecureStorage (iOS Keychain / Android EncryptedSharedPreferences)
/// for all operations. All values are stored as strings.
class SecureStorageProvider implements KeyValueStorageProvider {
  late final FlutterSecureStorage _secureStorage;
  final _keychainAccountName = 'com.rovvo.app${AppEnvVariables.isProd ? '' : '.stg'}';

  IOSOptions get _iosOptions => IOSOptions(
    accountName: _keychainAccountName,
    accessibility: KeychainAccessibility.first_unlock,
  );

  AndroidOptions get _androidOptions => const AndroidOptions(
    encryptedSharedPreferences: true,
    storageCipherAlgorithm: StorageCipherAlgorithm.AES_GCM_NoPadding,
  );

  @override
  Future<void> init() async {
    _secureStorage = FlutterSecureStorage(
      iOptions: _iosOptions,
      aOptions: _androidOptions,
    );
    log('SecureStorageProvider initialized', name: 'SecureStorageProvider');
  }

  @override
  Future<void> close() async {
    log('SecureStorageProvider closed', name: 'SecureStorageProvider');
  }

  @override
  T? get<T>(StorageAccessKey key) {
    // Secure storage is async-only
    log('Warning: Sync get() not supported. Use getAsync().', name: 'SecureStorageProvider');
    return null;
  }

  /// Async version of get for secure storage.
  Future<String?> getAsync(StorageAccessKey key) async {
    return _secureStorage.read(
      key: key.accessKey,
      iOptions: _iosOptions,
      aOptions: _androidOptions,
    );
  }

  @override
  Future<void> put<T>(StorageAccessKey key, T value) async {
    await _secureStorage.write(
      key: key.accessKey,
      value: value.toString(),
      iOptions: _iosOptions,
      aOptions: _androidOptions,
    );
  }

  @override
  Future<void> delete(StorageAccessKey key) async {
    await _secureStorage.delete(
      key: key.accessKey,
      iOptions: _iosOptions,
      aOptions: _androidOptions,
    );
  }

  @override
  Future<void> clear(
    List<StorageAccessGroup>? groups, {
    List<StorageAccessKey>? exclusionKeys,
  }) async {
    if (groups == null && exclusionKeys == null) {
      await _secureStorage.deleteAll(iOptions: _iosOptions, aOptions: _androidOptions);
      log('Cleared all secure storage', name: 'SecureStorageProvider');
      return;
    }

    final targetGroups = groups ?? StorageAccessGroup.values.toList();
    final excludedKeyNames = exclusionKeys?.map((k) => k.accessKey).toSet() ?? {};

    final keysToDelete = StorageAccessKey.values
        .where((k) => targetGroups.contains(k.group))
        .where((k) => !excludedKeyNames.contains(k.accessKey));

    for (final key in keysToDelete) {
      await _secureStorage.delete(key: key.accessKey, iOptions: _iosOptions, aOptions: _androidOptions);
      log('Deleted key: ${key.accessKey}', name: 'SecureStorageProvider');
    }
  }

  /// Check if a key exists in secure storage.
  Future<bool> containsKey(StorageAccessKey key) async {
    return _secureStorage.containsKey(key: key.accessKey, iOptions: _iosOptions, aOptions: _androidOptions);
  }
}
