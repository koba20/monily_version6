import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/modules/dashboard/profile/account_limits/controller/account_limits.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class AccountLimitsUi extends StatefulWidget {
  const AccountLimitsUi({super.key});

  @override
  State<AccountLimitsUi> createState() => _AccountLimitsUiState();
}

class _AccountLimitsUiState extends State<AccountLimitsUi> {
  late AccountLimitsController controller;

  @override
  void initState() {
    controller = Get.put(AccountLimitsController());
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<AccountLimitsController>(force: true);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CollapsibleHeaderScaffoldUi(
      title: 'Account limits',
      subtitle:
          'Your account limits are based on your verification level. Complete verification to increase your limits.',
      slivers: [
        SliverPadding(
          padding: AppStyles.pagePadding.r,
          sliver: SliverList.list(
            children: [
              const Gap(24),
              NavSectionUi(
                title: 'Daily limits',
                items: controller.dailyLimits
                    .map(
                      (item) => ListItemUi(
                        title: item.title,
                        subtitle: 'Limit: ${item.limit}',
                        icon: AppIcons.speedometer,
                        showBorder: item != controller.dailyLimits.last,
                        trailing: item.used != null
                            ? TextUi.bodySmall(
                                'Used: ${item.used}',
                                color: context.contentTertiary,
                              )
                            : null,
                      ),
                    )
                    .toList(),
              ),
              const Gap(24),
              NavSectionUi(
                title: 'Monthly limits',
                items: controller.monthlyLimits
                    .map(
                      (item) => ListItemUi(
                        title: item.title,
                        subtitle: 'Limit: ${item.limit}',
                        icon: AppIcons.blankCalendar,
                        showBorder: item != controller.monthlyLimits.last,
                        trailing: item.used != null
                            ? TextUi.bodySmall(
                                'Used: ${item.used}',
                                color: context.contentTertiary,
                              )
                            : null,
                      ),
                    )
                    .toList(),
              ),
              const Gap(24),
              NavSectionUi(
                title: 'Per transaction limits',
                items: controller.transactionLimits
                    .map(
                      (item) => ListItemUi(
                        title: item.title,
                        subtitle: 'Max: ${item.limit}',
                        icon: AppIcons.dollarCurrencyCircle,
                        showBorder: item != controller.transactionLimits.last,
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
