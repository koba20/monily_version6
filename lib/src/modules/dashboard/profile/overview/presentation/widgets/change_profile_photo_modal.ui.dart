import 'package:flutter/material.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

void showChangeProfilePictureModal() {
  navigationService.openBottomSheet<void>(
    const ChangeProfilePictureModalUi(),
    routeName: Routes.changeProfilePicture,
  );
}

class ChangeProfilePictureModalUi extends StatelessWidget {
  const ChangeProfilePictureModalUi({super.key});

  @override
  Widget build(BuildContext context) {
    return ModalUi(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextUi.titleLarge(
            'Edit profile picture',
            color: context.contentPrimary,
            fontWeight: FontWeight.w600,
          ),
          const Gap(16),
          ListItemUi(
            icon: AppIcons.camera,
            iconHasBg: true,
            iconBackgroundColor: context.utilityGray50,
            iconColor: context.utilityGray800,
            title: 'Take photo',
            showArrowIcon: true,
            onTap: () {},
          ),
          ListItemUi(
            icon: AppIcons.image,
            iconHasBg: true,
            iconBackgroundColor: context.utilityGray50,
            iconColor: context.utilityGray800,
            title: 'Choose from library',
            showArrowIcon: true,
            onTap: () {},
          ),
          ...[
            ListItemUi(
              icon: AppIcons.trash,
              iconHasBg: true,
              iconBackgroundColor: context.utilityGray50,
              iconColor: context.utilityGray800,
              title: 'Delete Photo',
              showArrowIcon: true,
              onTap: () {},
            ),
          ],
        ],
      ),
    );
  }
}
