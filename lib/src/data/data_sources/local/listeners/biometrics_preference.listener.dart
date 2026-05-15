import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:rovvo/src/data/data_sources/local/key_value_storage_listener.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_group.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_key.dart';

class BiometricsPreferenceListener extends StatelessWidget {
  const BiometricsPreferenceListener({
    required this.builder,
    super.key,
  });

  //
  // ignore: avoid_positional_boolean_parameters
  final Widget Function(bool) builder;
  @override
  Widget build(BuildContext context) {
    return KeyValueStorageListener<dynamic>(
      box: Hive.box<dynamic>(StorageAccessKey.biometricsAuth.group.boxName),
      keys: [StorageAccessKey.biometricsAuth.accessKey],
      builder: (box) {
        final isBiometricsEnabled =
            box.get(StorageAccessKey.biometricsAuth.accessKey)?.toString().toLowerCase() == 'true';

        return builder(isBiometricsEnabled); // hide amount by default
      },
    );
  }
}
