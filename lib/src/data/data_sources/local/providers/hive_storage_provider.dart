import 'dart:convert' show base64Url, base64UrlEncode;
import 'dart:developer' show log;
import 'dart:math' show Random;

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_group.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_key.dart';
import 'package:rovvo/src/data/data_sources/local/providers/storage_provider.dart';
import 'package:rovvo/src/domain/utilities/env_variables.util.dart';

/// Hive-based implementation of [KeyValueStorageProvider].
class HiveStorageProvider implements KeyValueStorageProvider {
  Box<String>? _encryptedBox;
  final Map<String, Box<dynamic>> _boxes = {};

  late final FlutterSecureStorage _secureStorage;
  final _keychainAccountName = 'com.rovvo.app${AppEnvVariables.isProd ? '' : '.stg'}';

  Future<Box<dynamic>?> _getBox(StorageAccessGroup group) async {
    final boxName = group.boxName;
    if (boxName.isEmpty) return null;

    if (!Hive.isBoxOpen(boxName)) {
      log('Opening Hive box: $boxName', name: 'HiveStorageProvider');
      await Hive.openBox<dynamic>(boxName);
    }

    return Hive.box<dynamic>(boxName);
  }

  Future<void> _initUnEncryptedBoxes() async {
    final groups = StorageAccessGroup.values.where((g) => !g.isEncrypted);

    for (final group in groups) {
      final box = await _getBox(group);
      if (box != null) {
        _boxes[group.boxName] = box;
      } else {
        log('Failed to open Hive box: ${group.boxName}', name: 'HiveStorageProvider');
      }
    }
  }

  Future<void> _initEncryptedBox() async {
    if (_encryptedBox?.isOpen ?? false) {
      debugPrint('Encrypted box is already opened');
      return;
    }

    final encryptionKey = await _getOrCreateSecretKey();

    _encryptedBox = await Hive.openBox<String>(
      StorageAccessGroup.encrypted.boxName,
      encryptionCipher: HiveAesCipher(encryptionKey),
    );

    debugPrint('Opened encrypted Hive box');
  }

  Future<List<int>> _getOrCreateSecretKey() async {
    final secretKey = await _secureStorage.read(
      key: StorageAccessKey.secret.accessKey,
      iOptions: IOSOptions(
        accountName: _keychainAccountName,
        accessibility: KeychainAccessibility.first_unlock,
      ),
      aOptions: const AndroidOptions(
        encryptedSharedPreferences: true,
        storageCipherAlgorithm: StorageCipherAlgorithm.AES_GCM_NoPadding,
      ),
    );

    if (secretKey != null) {
      return base64Url.decode(secretKey);
    }

    // Generate new encryption key
    final encryptionKey = List<int>.generate(32, (_) => Random.secure().nextInt(256));

    await _secureStorage.write(
      key: StorageAccessKey.secret.accessKey,
      value: base64UrlEncode(encryptionKey),
      iOptions: IOSOptions(
        accountName: _keychainAccountName,
        accessibility: KeychainAccessibility.first_unlock,
      ),
      aOptions: const AndroidOptions(
        encryptedSharedPreferences: true,
        storageCipherAlgorithm: StorageCipherAlgorithm.AES_GCM_NoPadding,
      ),
    );

    return encryptionKey;
  }

  Box<dynamic>? _resolveBox(StorageAccessKey key) {
    return key.isEncrypted ? _encryptedBox : _boxes[key.group.boxName];
  }

  @override
  Future<void> init() async {
    try {
      await Hive.initFlutter(); // uses getApplicationDocumentsDirectory internally

      _secureStorage = FlutterSecureStorage(
        iOptions: IOSOptions(
          accountName: _keychainAccountName,
          accessibility: KeychainAccessibility.first_unlock,
        ),
        aOptions: const AndroidOptions(
          encryptedSharedPreferences: true,
          storageCipherAlgorithm: StorageCipherAlgorithm.AES_GCM_NoPadding,
        ),
      );

      await Future.wait([
        _initUnEncryptedBoxes(),
        _initEncryptedBox(),
      ]);

      log('HiveStorageProvider initialized', name: 'HiveStorageProvider');
    } catch (e, s) {
      log('Error initializing HiveStorageProvider: $e', name: 'HiveStorageProvider', stackTrace: s);
    }
  }

  @override
  Future<void> close() async {
    await Future.wait([
      if (_encryptedBox != null) ...[
        _encryptedBox!.close().then((_) {
          log('Closed encrypted box', name: 'HiveStorageProvider');
        }),
      ],
      for (final box in _boxes.values)
        box.close().then((_) {
          log('Closed Hive box: ${box.name}', name: 'HiveStorageProvider');
        }),
    ]);

    _encryptedBox = null;
    _boxes.clear();

    await Hive.close();
  }

  @override
  T? get<T>(StorageAccessKey key) {
    final box = _resolveBox(key);
    final value = box?.get(key.accessKey);
    return value is T ? value : null;
  }

  @override
  Future<void> put<T>(StorageAccessKey key, T value) async {
    final box = _resolveBox(key);
    await box?.put(key.accessKey, value);
  }

  @override
  Future<void> delete(StorageAccessKey key) async {
    final box = _resolveBox(key);
    await box?.delete(key.accessKey);
  }

  @override
  Future<void> clear(
    List<StorageAccessGroup>? groups, {
    List<StorageAccessKey>? exclusionKeys,
  }) async {
    final targetGroups = groups ?? StorageAccessGroup.values.toList();

    await Future.wait(
      targetGroups.map((group) async {
        final box = group.isEncrypted ? _encryptedBox : _boxes[group.boxName];

        if (box == null) {
          log('Box for group ${group.name} not found', name: 'HiveStorageProvider');
          return;
        }

        final groupExclusions = exclusionKeys?.where((k) => k.group == group).toList() ?? [];

        if (groupExclusions.isEmpty) {
          log('Clearing box: ${box.name}', name: 'HiveStorageProvider');
          await box.clear();
          return;
        }

        // Delete keys individually, excluding specified ones
        final excludedKeyNames = groupExclusions.map((k) => k.accessKey).toSet();
        final keysToDelete = box.keys.where((boxKey) => !excludedKeyNames.contains(boxKey)).toList();

        for (final boxKey in keysToDelete) {
          try {
            log('Deleting key: $boxKey from box: ${box.name}', name: 'HiveStorageProvider');
            await box.delete(boxKey);
          } catch (e, s) {
            log('Failed to delete key: $boxKey', name: 'HiveStorageProvider', error: e, stackTrace: s);
          }
        }
      }),
    );
  }
}
