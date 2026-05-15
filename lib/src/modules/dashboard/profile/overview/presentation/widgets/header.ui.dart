import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rovvo/src/data/data_sources/local/listeners/user.listener.dart';
import 'package:rovvo/src/modules/dashboard/profile/overview/presentation/widgets/change_profile_photo_modal.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/animations/button_pressed_animation.util.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class ProfileOverviewHeaderUi extends StatelessWidget {
  const ProfileOverviewHeaderUi({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Center(
          child: ButtonPressAnimation(
            onTap: showChangeProfilePictureModal,
            child: Hero(
              tag: 'profile-avatar',
              transitionOnUserGestures: true,
              child: UserAvatarUi(
                canEdit: true,
              ),
            ),
          ),
        ),
        const Gap(8),
        UserListener(
          builder: (currentUser, _) {
            return TextUi.bodyLarge(
              'Oluwaseun Odunlade',
              fontWeight: FontWeight.w600,
              color: context.contentPrimary,
            );
          },
        ),
        const Gap(2),
        ButtonPressAnimation(
          onTap: () {
            //TODO(Nino): Should open share tag modal
          },
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 2,
            ).r,
            decoration: ShapeDecoration(
              color: context.backgroundBrand.withValues(alpha: 0.15),
              shape: const StadiumBorder(),
            ),
            child: TextUi(
              '@odunlade',
              style: AppTypography.bodySmall.copyWith(
                fontWeight: FontWeight.w500,
                color: context.contentSecondary,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
