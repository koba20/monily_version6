import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'
    show BorderRadiusExtension, EdgeInsetsExtension, SizeExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/domain/extensions/extensions.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class PasswordValidatorUi extends StatefulWidget {
  const PasswordValidatorUi({
    required this.controller,
    this.name = 'password',
    super.key,
  });

  final TextEditingController controller;
  final String? name;

  @override
  State<PasswordValidatorUi> createState() => _PasswordValidatorUiState();
}

class _PasswordValidatorUiState extends State<PasswordValidatorUi> {
  final _hasMinimumOf8Characters = false.obs;
  final _hasOneUppercaseCharacter = false.obs;
  final _hasOneLowercaseCharacter = false.obs;
  final _hasOneNumber = false.obs;
  final _hasOneSpecialCharacter = false.obs;
  final _hasText = false.obs;
  final _widgetKey = GlobalKey(debugLabel: 'visible-carousel');

  String get password => widget.controller.text;
  bool get isValid =>
      !_hasText.value ||
      (_hasMinimumOf8Characters.value &&
          _hasOneUppercaseCharacter.value &&
          _hasOneLowercaseCharacter.value &&
          _hasOneNumber.value &&
          _hasOneSpecialCharacter.value);

  @override
  void initState() {
    _hasText.value = widget.controller.text.isNotEmpty;
    super.initState();
    validatePassword();
    // ensureValidatorsAreVisible();

    /// Adds a listener callback on TextField to run after input get changed
    widget.controller.addListener(validatePassword);
  }

  @override
  void dispose() {
    /// Remove the listener callback on TextField
    widget.controller.removeListener(validatePassword);
    super.dispose();
  }

  void validatePassword() {
    _hasText.value = widget.controller.text.isNotEmpty;
    _hasMinimumOf8Characters.value = password.hasMinLength(8);
    _hasOneUppercaseCharacter.value = password.hasMinUppercase();
    _hasOneLowercaseCharacter.value = password.hasMinLowerCase();
    _hasOneNumber.value = password.hasMinNumericChar();
    _hasOneSpecialCharacter.value = password.hasMinSpecialChar() && !password.hasUnsupportedSpecialChar();
  }

  void ensureValidatorsAreVisible() {
    // Wait longer for iOS keyboard animation (~400ms) + layout resize
    Future.delayed(const Duration(milliseconds: 450), () {
      if (!mounted || _widgetKey.currentContext == null) return;

      // Check if keyboard is showing - if so, always scroll
      final bottomInset = MediaQuery.of(context).viewInsets.bottom;
      final shouldScroll = bottomInset > 0 || !isWidgetFullyVisible(_widgetKey);

      if (shouldScroll) {
        Scrollable.ensureVisible(
          _widgetKey.currentContext!,
          duration: AppDurations.regular,
          curve: Curves.easeInOut,
          alignment: 0.7,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final rules = {
      'At least 8 characters': _hasMinimumOf8Characters,
      'At least one uppercase letter': _hasOneUppercaseCharacter,
      'At least one lowercase letter': _hasOneLowercaseCharacter,
      'At least one number': _hasOneNumber,
      'At least one special character ($passwordSupportedSpecialCharRegEx)': _hasOneSpecialCharacter,
    };

    return TextFieldTapRegion(
      groupId: widget.name,
      child: Container(
        key: _widgetKey,
        padding: const EdgeInsets.all(12).r,
        decoration: BoxDecoration(
          color: context.backgroundPrimary,
          borderRadius: AppRadius.radiusM.r,
        ),
        alignment: Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8.r,
          children: rules.entries.map(
            (entry) {
              final label = entry.key;
              final rule = entry.value;

              return Row(
                children: [
                  Obx(
                    () {
                      return CheckBoxUi(
                        value: rule.value,
                        size: CheckBoxSize.small,
                        onChanged: (_) {},
                      );
                    },
                  ),
                  const Gap(8),
                  Expanded(
                    child: TextUi.bodySmall(
                      label,
                      color: context.contentPrimary,
                    ),
                  ),
                ],
              );
            },
          ).toList(),
        ),
      ),
    );
  }
}
