import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:rovvo/src/presentation/resources/res.dart';

class LinearProgressLoaderUi extends StatelessWidget implements PreferredSizeWidget {
  const LinearProgressLoaderUi({
    this.loading = false,
    super.key,
  });

  final bool loading;

  @override
  Widget build(BuildContext context) {
    if (!loading) {
      return const SizedBox.shrink();
    }
    return LinearProgressIndicator(
      minHeight: 1.5.r,
      color: context.contentBrand,
      backgroundColor: context.surfaceL0,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(1.5.r);
}
