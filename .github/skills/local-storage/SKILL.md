---
name: local-storage
description: 'Manage local data storage layer in Rovvo Flutter app. Use for: adding storage keys, creating KeyValueStorageService methods, setting up storage groups, creating storage listeners, implementing storage providers. Keywords: storage, cache, persist, save locally, hive, preferences, key-value.'
argument-hint: 'Describe what data to store locally, e.g., "user notification preferences"'
---

# Local Storage Skill

Manage the local data storage layer in Rovvo using Hive and Flutter Secure Storage.

## Architecture Overview

```
lib/src/data/data_sources/local/
├── key_value_storage_service.dart     # Main service (high-level API)
├── key_value_storage_listener.dart    # Reactive listener widget
├── keys/
│   ├── storage_access_key.dart        # All storage keys (enum)
│   └── storage_access_group.dart      # Key groupings (enum)
├── providers/
│   ├── storage_provider.dart          # Abstract interface
│   └── hive_storage_provider.dart     # Hive implementation
└── listeners/                         # Pre-built reactive widgets
    ├── theme.listener.dart
    ├── user.listener.dart
    └── ...
```

## When to Use

- Adding new locally persisted data (preferences, cached values, flags)
- Creating getter/setter methods in KeyValueStorageService
- Adding reactive UI that responds to storage changes
- Working with secure/encrypted storage (tokens, sensitive data)

## Storage Groups

Choose the appropriate group based on data sensitivity:

| Group | Purpose | Encrypted | Cleared on Logout |
|-------|---------|-----------|-------------------|
| `userData` | User profile, personal data | No | Yes |
| `authentication` | Auth state, security settings | No | Yes |
| `encrypted` | Tokens, sensitive data | Yes (secure storage) | Yes |
| `tokens` | FCM token, device ID | No | No |
| `preferences` | Theme, language, UI settings | No | No |
| `usageData` | Onboarding state, timestamps | No | No |

## Procedure

### 1. Add Storage Access Key

Add a new enum value to `lib/src/data/data_sources/local/keys/storage_access_key.dart`:

```dart
enum StorageAccessKey {
  // ... existing keys ...
  
  // Add under appropriate section comment
  myNewKey('my_new_key', group: StorageAccessGroup.preferences),
  
  // For complex objects stored as JSON
  userSettings('user_settings', group: StorageAccessGroup.userData),
```

**Key naming rules:**
- Use `lowerCamelCase` for enum name
- Use `snake_case` for the string accessKey
- Always specify the appropriate `group`

### 2. Add Methods to KeyValueStorageService

Add getter and setter methods to `lib/src/data/data_sources/local/key_value_storage_service.dart`:

**For simple types (bool, String, int):**

```dart
// ==================== Preferences ==================== (add under appropriate section)

/// Get whether feature X is enabled.
bool isFeatureXEnabled() {
  return _provider.get<bool>(StorageAccessKey.featureXEnabled) ?? false;
}

/// Set whether feature X is enabled.
void setFeatureXEnabled(bool value) {
  _provider.put(StorageAccessKey.featureXEnabled, value);
}
```

**For complex types (objects, lists):**

```dart
/// Get cached user settings.
UserSettings? getUserSettings() {
  final data = _provider.get<String>(StorageAccessKey.userSettings);
  if (data == null) return null;

  try {
    return UserSettings.fromJson(jsonDecode(data) as JSON);
  } catch (e) {
    log('Error parsing cached user settings: $e');
    return null;
  }
}

/// Cache user settings locally.
Future<void> cacheUserSettings(UserSettings settings) async {
  await _provider.put(StorageAccessKey.userSettings, jsonEncode(settings.toJson()));
}
```

**For enum lists:**

```dart
/// Get cached list of selected categories.
List<Category>? getSelectedCategories() {
  final data = _provider.get<String>(StorageAccessKey.selectedCategories);
  if (data == null) return null;

  try {
    final decoded = jsonDecode(data) as List<dynamic>;
    return decoded
        .map((e) => Category.values.firstWhere(
              (cat) => cat.name == e,
              orElse: () => Category.other,
            ))
        .toList();
  } catch (e) {
    log('Error parsing cached categories: $e');
    return null;
  }
}

/// Save selected categories.
void saveSelectedCategories(List<Category> categories) {
  final encoded = jsonEncode(categories.map((e) => e.name).toList());
  _provider.put(StorageAccessKey.selectedCategories, encoded);
}
```

**For secure/encrypted data:**

Keys with `group: StorageAccessGroup.encrypted` are automatically stored in an AES-encrypted Hive box. Access them the same way as regular keys:

```dart
/// Get the auth token from encrypted storage.
TokenResponseDto? getAuthToken() {
  final tokenJson = _provider.get<String>(StorageAccessKey.authToken);
  if (tokenJson == null) return null;

  try {
    return TokenResponseDto.fromJson(jsonDecode(tokenJson) as JSON);
  } catch (e) {
    log('Error parsing auth token: $e');
    return null;
  }
}

/// Store the auth token securely.
Future<void> saveAuthToken(TokenResponseDto token) async {
  await _provider.put(StorageAccessKey.authToken, jsonEncode(token.toJson()));
}
```

### 3. Create Reactive Listener (Optional)

If UI needs to react to storage changes, create a listener widget in `lib/src/data/data_sources/local/listeners/`:

```dart
import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:rovvo/src/data/data_sources/local/key_value_storage_listener.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_group.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_key.dart';

class FeatureXListener extends StatelessWidget {
  const FeatureXListener({
    required this.builder,
    this.child,
    super.key,
  });

  final Widget Function(bool isEnabled, Widget?) builder;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return KeyValueStorageListener<dynamic>(
      box: Hive.box<dynamic>(StorageAccessKey.featureXEnabled.group.boxName),
      keys: [StorageAccessKey.featureXEnabled.accessKey],
      builder: (box) {
        final isEnabled = box.get(StorageAccessKey.featureXEnabled.accessKey) as bool? ?? false;
        return builder(isEnabled, child);
      },
    );
  }
}
```

### 4. Usage in Code

**Reading/writing from controllers or services:**

```dart
// Import
import 'package:rovvo/src/data/data_sources/local/key_value_storage_service.dart';

// Read
final isEnabled = keyValueStorageService.isFeatureXEnabled();

// Write
keyValueStorageService.setFeatureXEnabled(true);
```

**Reactive UI with listener:**

```dart
FeatureXListener(
  builder: (isEnabled, child) {
    return Switch(
      value: isEnabled,
      onChanged: (value) => keyValueStorageService.setFeatureXEnabled(value),
    );
  },
)
```

## Adding a New Storage Group

Only add a new group if none of the existing groups fit. Add to `lib/src/data/data_sources/local/keys/storage_access_group.dart`:

```dart
enum StorageAccessGroup {
  // ... existing groups ...
  
  /// Cached API responses
  cache,
}
```

**Important:** After adding a new group, you must also initialize the Hive box in the app's database configuration.

## Method Naming Conventions

| Pattern | Use Case | Example |
|---------|----------|---------|
| `get*()` | Simple getter, returns nullable or with default | `getAppTheme()` |
| `set*()` | Simple setter | `setAppTheme(String)` |
| `is*Enabled()` | Boolean flag getter | `isBiometricsAuthEnabled()` |
| `has*()` | Boolean state check | `hasCompletedOnboarding()` |
| `enable*()`/`disable*()` | Boolean toggle methods | `enableBiometricsAuth()` |
| `cache*()` | Store complex objects | `cacheLocalUser(UserDto)` |
| `clear*()` | Remove specific data | `clearLocalUser()` |
| `save*()` | Persist complex data | `saveAvailableBiometrics(List)` |

## Return Types

- **Synchronous getters** for non-encrypted data (returns `T?` or `T` with default)
- **Future getters** for encrypted/secure data (returns `Future<T?>`)
- **void or Future<void>** for setters (prefer `void` for non-critical writes)

## Checklist

- [ ] Added `StorageAccessKey` enum value with correct group
- [ ] Added getter method to `KeyValueStorageService`
- [ ] Added setter method to `KeyValueStorageService`
- [ ] Used correct return type (sync vs async)
- [ ] Added doc comments to methods
- [ ] JSON encode/decode for complex types
- [ ] Created listener widget if reactive UI needed
- [ ] Tested read/write cycle
