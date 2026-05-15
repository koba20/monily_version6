import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rovvo/src/data/data_sources/local/listeners/user.listener.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class UserAvatarUi extends StatelessWidget {
  const UserAvatarUi({
    this.size = 80,
    this.padding = 4,
    this.canEdit = false,
    super.key,
  });

  final double size;
  final double padding;
  final bool canEdit;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        UserListener(
          builder: (currentUser, _) {
            return Container(
              height: size.r,
              width: size.r,
              padding: EdgeInsets.all(padding).r,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: context.borderBrand,
                  width: 1.5.r,
                ),
              ),
              child: Image.asset(
                AppImages.dummyProfile,
                frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                  return ClipRRect(
                    borderRadius: AppRadius.radiusPill,
                    child: ColoredBox(
                      color: context.surfaceL2,
                      child: child,
                    ),
                  );
                },
              ),
            );
          },
        ),
        if (canEdit) ...[
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              height: 24.r,
              width: 24.r,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.backgroundHover,
                border: Border.all(
                  strokeAlign: BorderSide.strokeAlignOutside,
                  width: 0.5.r,
                  color: context.borderSecondary,
                ),
              ),
              child: SvgAssetUi(
                AppIcons.edit,
                height: 12,
                width: 12,
                color: context.contentPrimary,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
