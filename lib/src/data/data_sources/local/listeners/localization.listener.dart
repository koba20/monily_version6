import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:rovvo/generated/l10n/app_localizations.dart';
import 'package:rovvo/src/data/data_sources/local/key_value_storage_listener.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_group.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_key.dart';
import 'package:rovvo/src/data/dtos/utility/acceptable_values.dto.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart' show JSON;

class LocalizationListener extends StatelessWidget {
  const LocalizationListener({
    required this.builder,
    this.child,
    super.key,
  });

  final Widget Function(AcceptableValue, Widget?) builder;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return KeyValueStorageListener<dynamic>(
      box: Hive.box<dynamic>(StorageAccessKey.appLanguage.group.boxName),
      keys: [StorageAccessKey.appLanguage.accessKey],
      builder: (box) {
        final res = box.get(StorageAccessKey.appLanguage.accessKey)?.toString();

        if (res == null) {
          return builder(const AcceptableValue(displayName: 'English', value: 'en'), child);
        }

        final json = jsonDecode(res);

        final value = json == null
            ? const AcceptableValue(displayName: 'English', value: 'en')
            : AcceptableValue.fromJson(json as JSON);

        final locale = value.value ?? 'en';

        if (AppLocalizations.supportedLocales.contains(Locale(locale))) {
          return builder(value, child);
        }

        return builder(value, child);
      },
    );
  }
}
