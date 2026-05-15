import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/data/data_sources/local/key_value_storage_service.dart';
import 'package:rovvo/src/data/data_sources/local/listeners/theme.listener.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

void openChangeThemeModal() {
  navigationService.openBottomSheet<void>(
    const ChangeThemeModalUi(),
    routeName: Routes.changeAppTheme,
  );
}

class ChangeThemeModalUi extends StatelessWidget {
  const ChangeThemeModalUi({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ModalUi(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextUi.titleLarge(
            'Choose app appearance',
            color: context.contentPrimary,
            fontWeight: FontWeight.w600,
          ),
          const Gap(32),
          ThemeListener(
            builder: (themeMode, _) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 8.r,
                children: ThemeMode.values.map((mode) {
                  return _ThemeModeOptionUi(
                    mode: mode,
                    isActive: themeMode == mode,
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ThemeModeOptionUi extends StatelessWidget {
  const _ThemeModeOptionUi({
    required this.mode,
    this.isActive = false,
  });

  final ThemeMode mode;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return NavSectionUi(
      items: [
        ListItemUi(
          title: mode.name.capitalizeFirst ?? '',
          icon: switch (mode) {
            ThemeMode.system => AppIcons.settings,
            ThemeMode.dark => AppIcons.moon,
            ThemeMode.light => AppIcons.sun,
          },
          onTap: () => keyValueStorageService.setAppTheme(mode.name),
          trailing: RadioUi(
            isSelected: isActive,
          ),
        ),
      ],
    );
  }
}
