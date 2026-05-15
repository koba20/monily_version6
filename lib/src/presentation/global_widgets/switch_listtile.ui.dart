import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class SwitchListTileUi extends StatelessWidget {
  const SwitchListTileUi({
    required this.title,
    required this.value,
    this.description,
    super.key,
    this.isDisabled = false,
    this.onChanged,
  });

  final String title;
  final String? description;
  final bool value;
  final bool isDisabled;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (!isDisabled && onChanged != null) {
          onChanged!(!value);
          HapticFeedback.lightImpact();
        }
      },
      child: SizedBox(
        height: 24.r,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextUi.bodyMedium(
                    title,
                    color: context.contentSecondary,
                  ),
                  if (description != null)
                    TextUi.bodySmall(
                      description!,
                    ),
                ],
              ),
            ),
            const Gap(8),
            SwitchUi(
              value: value,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}
