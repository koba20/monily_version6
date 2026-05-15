import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:rovvo/generated/l10n/app_localizations.dart';
import 'package:rovvo/src/data/data_sources/local/listeners/localization.listener.dart';
import 'package:rovvo/src/data/dtos/dto.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

void openChangeLanguageModal() {
  navigationService.openBottomSheet<void>(
    const ChangeLanguageModalUi(),
    routeName: Routes.changeLanguage,
  );
}

class ChangeLanguageModalUi extends StatelessWidget {
  const ChangeLanguageModalUi({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ModalUi(
      minHeight: context.height * 0.15,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextUi.titleLarge(
            'Choose app language',
            color: context.contentPrimary,
            fontWeight: FontWeight.w600,
          ),
          const Gap(32),
          LocalizationListener(
            builder: (language, _) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 8.r,
                children: AppLocalizations.supportedLocales.map((locale) {
                  return _LanguageOptionUi(
                    language: language,
                    isActive: language.value?.toLowerCase() == locale.languageCode.toLowerCase(),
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

class _LanguageOptionUi extends StatelessWidget {
  const _LanguageOptionUi({
    required this.language,
    this.isActive = false,
  });

  final AcceptableValue language;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return NavSectionUi(
      items: [
        ListItemUi(
          title: language.displayName?.capitalizeFirst ?? '',
          // icon: AppIcons.language,
          // onTap: () => keyValueStorageService.setAppLanguage(language),
          trailing: RadioUi(
            isSelected: isActive,
          ),
        ),
      ],
    );
  }
}
