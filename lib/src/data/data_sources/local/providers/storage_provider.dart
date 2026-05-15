import 'package:rovvo/src/data/data_sources/local/keys/storage_access_group.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_key.dart';

/// Abstract interface for key-value storage operations.
abstract class KeyValueStorageProvider {
  /// Initialize the storage provider.
  Future<void> init();

  /// Close the storage provider.
  Future<void> close();

  /// Get a value from storage.
  T? get<T>(StorageAccessKey key);

  /// Store a value.
  Future<void> put<T>(StorageAccessKey key, T value);

  /// Delete a value.
  Future<void> delete(StorageAccessKey key);

  /// Clear storage for specific groups with optional exclusion keys.
  ///
  /// If [groups] is null, clears all storage.
  /// Use [exclusionKeys] to preserve specific keys during clear.
  Future<void> clear(
    List<StorageAccessGroup>? groups, {
    List<StorageAccessKey>? exclusionKeys,
  });
}
