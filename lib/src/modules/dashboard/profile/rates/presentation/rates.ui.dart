import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/modules/dashboard/profile/rates/controller/rates.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class RatesUi extends StatefulWidget {
  const RatesUi({super.key});

  @override
  State<RatesUi> createState() => _RatesUiState();
}

class _RatesUiState extends State<RatesUi> {
  late RatesController controller;

  @override
  void initState() {
    controller = Get.put(RatesController());
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<RatesController>(force: true);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWithBackwardsCompatibility(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: AppStyles.pagePadding.r,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Gap(24),
              const PageHeaderUi(
                title: 'Our rates',
                subtitle:
                    'Our exchange rates are updated in real-time to ensure you always get the best value for your money.',
              ),
              const Gap(24),
              NavSectionUi(
                title: 'Exchange rates',
                items: controller.transferRates
                    .map(
                      (rate) => ListItemUi(
                        title: rate.title,
                        subtitle: rate.rate,
                        icon: AppIcons.swap,
                        showBorder: rate != controller.transferRates.last,
                        trailing: TextUi.bodySmall(
                          'Fee: ${rate.fee}',
                          color: context.contentTertiary,
                        ),
                      ),
                    )
                    .toList(),
              ),
              const Gap(24),
              const NavSectionUi(
                title: 'Fee structure',
                items: [
                  ListItemUi(
                    title: 'Transfer fee',
                    subtitle: '1.5% of transfer amount',
                    icon: AppIcons.dollarCurrencyCircle,
                    showBorder: true,
                  ),
                  ListItemUi(
                    title: 'Card transactions',
                    subtitle: 'No hidden fees',
                    icon: AppIcons.cards,
                    showBorder: true,
                  ),
                  ListItemUi(
                    title: 'Account maintenance',
                    subtitle: 'Free',
                    icon: AppIcons.dollarShield,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
