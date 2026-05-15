import 'package:flutter/material.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class ViewAllButtonUi extends StatelessWidget {
  const ViewAllButtonUi({
    required this.onTap,
    this.showArrow = false,
    this.text,
    super.key,
  });

  final String? text;
  final bool showArrow;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ButtonUi.tertiary(
      text: text ?? 'View all',
      onPressed: onTap,
      foregroundColor: context.contentTertiary,
      icon: showArrow ? AppIcons.rightArrow : null,
    );
  }
}
