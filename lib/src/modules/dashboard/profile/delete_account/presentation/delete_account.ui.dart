import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension, SizeExtension;
import 'package:get/get.dart';
import 'package:soft_edge_blur/soft_edge_blur.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/modules/dashboard/profile/delete_account/controller/delete_account.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart' hide ThemeExtension;
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class DeleteAccountUi extends GetView<DeleteAccountController> {
  const DeleteAccountUi({super.key});

  @override
  DeleteAccountController get controller => Get.put(DeleteAccountController());

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        GestureDetector(
          onTap: () => removePrimaryFocusFromUiElement(context),
          child: Scaffold(
            appBar: const AppBarWithBackwardsCompatibility(),
            body: SafeArea(
              child: SoftEdgeBlur(
                edges: [
                  EdgeBlur(
                    type: EdgeType.bottomEdge,
                    size: 60.r,
                    sigma: 20,
                    tintColor: context.theme.scaffoldBackgroundColor,
                    controlPoints: [
                      ControlPoint(
                        position: 0.05,
                        type: ControlPointType.visible,
                      ),
                      ControlPoint(
                        position: 1,
                        type: ControlPointType.transparent,
                      ),
                    ],
                  ),
                ],
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  slivers: [
                    SliverPadding(
                      padding: AppStyles.pagePadding.r,
                      sliver: SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Gap(24),
                            const PageHeaderUi(
                              title: 'Delete Account',
                              subtitle:
                                  "We're sorry to see you go. Please let us know why you're leaving so we can improve.",
                            ),
                            const Gap(32),
                            TextUi.bodySmall(
                              'SELECT A REASON',
                              fontWeight: FontWeight.w600,
                              color: context.contentTertiary,
                            ),
                            const Gap(16),
                          ],
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: AppStyles.pagePadding.r,
                      sliver: SliverList.builder(
                        itemCount: DeletionReason.values.length,
                        itemBuilder: (context, index) {
                          final reason = DeletionReason.values[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8).r,
                            child: Obx(
                              () => RadioButtonUi.simple(
                                value: reason.label,
                                isSelected: controller.selectedReason.value == reason,
                                onTap: () => controller.selectReason(reason),
                                radioLocation: RadioLocation.leading,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SliverPadding(
                      padding: AppStyles.pagePadding.r,
                      sliver: SliverToBoxAdapter(
                        child: Obx(() {
                          if (!controller.isOtherSelected) {
                            return const SizedBox.shrink();
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Gap(8),
                              TextFieldUi(
                                labelText: 'Please specify',
                                hintText: 'Tell us why you want to delete your account',
                                controller: controller.otherReasonController,
                                focusNode: controller.otherReasonFocus,
                                maxLines: 3,
                                textInputAction: TextInputAction.done,
                              ),
                            ],
                          );
                        }),
                      ),
                    ),
                    const SliverToBoxAdapter(
                      child: Gap(100),
                    ),
                  ],
                ),
              ),
            ),
            bottomNavigationBar: BottomAppBarUi(
              children: [
                ListenableBuilder(
                  listenable: controller.otherReasonController,
                  builder: (_, _) {
                    return Obx(
                      () => ButtonUi.primary(
                        text: 'Continue',
                        onPressed: controller.isContinueEnabled ? controller.finalizeDeletion : null,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        GetBuilder<DeleteAccountController>(
          id: 'view-state',
          init: controller,
          builder: (controller) {
            if (controller.viewState.isBusy) {
              return const NetworkLoaderUi();
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }
}
