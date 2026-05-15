import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:rovvo/src/data/data_sources/local/key_value_storage_listener.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_group.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_key.dart';

class WalletBalanceVisibilityListener extends StatelessWidget {
  const WalletBalanceVisibilityListener({
    required this.builder,
    super.key,
  });
  //
  // ignore: avoid_positional_boolean_parameters
  final Widget Function(bool) builder;
  @override
  Widget build(BuildContext context) {
    return KeyValueStorageListener<dynamic>(
      box: Hive.box<dynamic>(StorageAccessKey.walletBalanceVisibility.group.boxName),
      keys: [StorageAccessKey.walletBalanceVisibility.accessKey],
      builder: (box) {
        final displayWalletBalance =
            box.get(StorageAccessKey.walletBalanceVisibility.accessKey)?.toString().toLowerCase() == 'true';

        return builder(displayWalletBalance); // hide amount by default
      },
    );
  }
}
