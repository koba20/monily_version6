import 'dart:convert' show jsonDecode;

import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:rovvo/src/data/data_sources/local/key_value_storage_listener.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_group.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_key.dart';
import 'package:rovvo/src/data/dtos/user/user.dto.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart' show JSON;

class UserListener extends StatelessWidget {
  const UserListener({
    required this.builder,
    this.child,
    super.key,
  });

  final Widget Function(UserDto, Widget?) builder;
  final Widget? child;
  @override
  Widget build(BuildContext context) {
    return KeyValueStorageListener<dynamic>(
      box: Hive.box<dynamic>(StorageAccessKey.user.group.boxName),
      keys: [StorageAccessKey.user.accessKey],
      builder: (box) {
        final customer = box.get(StorageAccessKey.user.accessKey)?.toString();

        if (customer != null) {
          final userDto = UserDto.fromJson(
            jsonDecode(customer) as JSON,
          );

          return builder(userDto, child);
        }
        // TODO(Nino): Revert this
        return builder(UserDto(), child);
        // return child ?? const SizedBox.shrink();
      },
    );
  }
}
