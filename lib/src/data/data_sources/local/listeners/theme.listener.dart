import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:rovvo/src/data/data_sources/local/key_value_storage_listener.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_group.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_key.dart';

class ThemeListener extends StatelessWidget {
  const ThemeListener({
    required this.builder,
    this.child,
    super.key,
  });

  final Widget Function(ThemeMode, Widget?) builder;
  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return KeyValueStorageListener<dynamic>(
      box: Hive.box<dynamic>(StorageAccessKey.appTheme.group.boxName),
      keys: [StorageAccessKey.appTheme.accessKey],
      builder: (box) {
        final theme = box.get(StorageAccessKey.appTheme.accessKey)?.toString();

        final mode = ThemeMode.values.firstWhere(
          (e) => e.name.toLowerCase() == theme?.toLowerCase(),
          orElse: () => ThemeMode.system,
        );
        return builder(mode, child);
      },
    );
  }
}
