import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/extensions/extensions.dart';
import 'package:rovvo/src/modules/dashboard/profile/edit_personal_details/controller/edit_personal_details.controller.dart';
import 'package:rovvo/src/modules/dashboard/profile/overview/presentation/widgets/change_profile_photo_modal.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/animations/button_pressed_animation.util.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class EditPersonalDetailsUi extends StatefulWidget {
  const EditPersonalDetailsUi({super.key});

  @override
  State<EditPersonalDetailsUi> createState() => _EditPersonalDetailsUiState();
}

class _EditPersonalDetailsUiState extends State<EditPersonalDetailsUi> {
  late EditPersonalDetailsController controller;

  @override
  void initState() {
    controller = Get.put(EditPersonalDetailsController());
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<EditPersonalDetailsController>(force: true);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: Scaffold(
        appBar: const AppBarWithBackwardsCompatibility(),
        body: SafeArea(
          child: Padding(
            padding: AppStyles.pagePadding.r,
            child: CustomScrollView(
              physics: const ClampingScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              slivers: [
                SliverList(
                  delegate: SliverChildListDelegate.fixed([
                    const Gap(8),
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
                    TextUi.bodySmall(
                      'Tap to change photo',
                      color: context.contentTertiary,
                      textAlign: TextAlign.center,
                    ),
                    const Gap(24),
                    _EditProfileInfoUi(
                      title: 'SpendTag',
                      description: '@nino',
                      onTap: () {},
                      isEditable: true,
                    ),
                    _EditProfileInfoUi(
                      title: 'First name',
                      description: 'Oluwaseun',
                      onTap: () {},
                    ),
                    _EditProfileInfoUi(
                      title: 'Last name',
                      description: 'Odunlade',
                      onTap: () {},
                    ),
                    _EditProfileInfoUi(
                      title: 'Date of birth',
                      description: '1000-10-10',
                      onTap: () {},
                    ),
                    _EditProfileInfoUi(
                      title: 'Gender',
                      description: 'Male',
                      onTap: () {},
                    ),

                    // contact information
                    const Gap(32),
                    TextUi.bodySmall(
                      'CONTACT INFORMATION',
                      fontWeight: FontWeight.w500,
                      color: context.contentSecondary,
                    ),
                    const Gap(8),
                    _EditProfileInfoUi(
                      title: 'Email address',
                      description: 'seundavid56@gmail.com',
                      onTap: () {},
                    ),
                    _EditProfileInfoUi(
                      title: 'Phone number',
                      description: '+2348083692937',
                      onTap: () {},
                    ),
                    _EditProfileInfoUi(
                      title: 'Next of Kin',
                      isEditable: true,
                      description: 'Jonathan Odunlade',
                      onTap: () {},
                    ),
                    _EditProfileInfoUi(
                      title: 'Address',
                      description: '',
                      isEditable: true,
                      trailingWidget: BadgeUi(
                        label: 'Add address',
                        size: BadgeSize.small,
                        status: UiStatusEnum.warning,
                        labelStyle: AppTypography.bodySmall.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      onTap: () {},
                    ),

                    // other information
                    const Gap(32),
                    TextUi.bodySmall(
                      'OTHER INFORMATION',
                      fontWeight: FontWeight.w500,
                      color: context.contentSecondary,
                    ),
                    const Gap(8),
                    _EditProfileInfoUi(
                      title: 'Nationality',
                      isEditable: true,
                      onTap: () {},
                      trailingWidget: BadgeUi(
                        size: BadgeSize.small,
                        unselectedBackground: context.utilityGray200,
                        leadingIcon: 'NG'.flagFromISOCode(),
                        label: 'Nigeria',
                        labelStyle: AppTypography.bodySmall.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    _EditProfileInfoUi(
                      title: 'Tax ID',
                      isEditable: true,
                      trailingWidget: BadgeUi(
                        label: 'Add tax ID',
                        size: BadgeSize.small,
                        status: UiStatusEnum.warning,
                        labelStyle: AppTypography.bodySmall.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      onTap: () {},
                    ),
                    const Gap.x72(),
                  ]),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EditProfileInfoUi extends StatelessWidget {
  const _EditProfileInfoUi({
    required this.title,
    this.description,
    this.isEditable = false,
    this.onTap,
    this.trailingWidget,
  });

  final String title;
  final String? description;
  final Widget? trailingWidget;
  final VoidCallback? onTap;
  final bool isEditable;

  @override
  Widget build(BuildContext context) {
    return ListItemUi(
      title: title,
      titleStyle: AppTypography.bodyMedium,
      titleColor: context.contentTertiary,
      showBorder: true,
      showArrowIcon: isEditable,
      onTap: isEditable ? onTap : null,
      trailing:
          trailingWidget ??
          TextUi.bodyMedium(
            description ?? '',
            fontWeight: FontWeight.w500,
            letterSpacing: -0.5,
          ),
    );
  }
}
