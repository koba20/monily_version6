import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:rovvo/src/presentation/resources/res.dart';

class SwitchUi extends StatelessWidget {
  const SwitchUi({
    required this.value,
    super.key,
    this.onChanged,
    this.activeColor,
    this.trackColor,
    this.height = 20,
    this.width = 36,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color? activeColor;
  final Color? trackColor;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: .8,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: height.r,
          maxWidth: width.r,
        ),
        child: CupertinoSwitch(
          value: value,
          key: UniqueKey(),
          activeTrackColor: activeColor ?? context.backgroundBrand,
          inactiveTrackColor: trackColor ?? context.backgroundDisabled,
          onChanged: onChanged,
        ),
      ),
    );
  }
}
