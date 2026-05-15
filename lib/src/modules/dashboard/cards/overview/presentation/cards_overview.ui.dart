import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension, SizeExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/modules/dashboard/cards/overview/controller/cards_overview.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class CardsOverviewUi extends StatefulWidget {
  const CardsOverviewUi({super.key});

  @override
  State<CardsOverviewUi> createState() => _CardsOverviewUiState();
}

class _CardsOverviewUiState extends State<CardsOverviewUi> with SingleTickerProviderStateMixin {
  late CardsController cardsController;

  @override
  void initState() {
    cardsController = Get.put(CardsController());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      child: Scaffold(
        appBar: const EmptyAppBarUi(),
        body: SafeArea(
          child: Stack(
            alignment: Alignment.topLeft,
            // fit: StackFit.expand,
            children: [
              Positioned.fill(
                child: Image.asset(
                  AppImages.cardHeroBg,
                  fit: BoxFit.fitWidth,
                  alignment: const Alignment(-1, 3),
                ),
              ),
              Align(
                alignment: const Alignment(0, -0.4),
                child: SizedBox(
                  height: 350.r,
                  width: 240.r,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        AppImages.cardBg,
                        // height: 350.r,
                        width: 240.r,
                        fit: BoxFit.fill,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 16).r,
                            child: TextUi(
                              'Card Holder',
                              style: AppTypography.bodySmall.copyWith(
                                fontWeight: FontWeight.w400,
                                fontFamily: 'Sora',
                                fontSize: 8,
                                height: 12 / 8,
                                color: AppColors.neutral500,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 16).r,
                            child: const TextUi.titleLarge(
                              'Oluwaseun Odunlade',
                              fontFamily: 'Sora',
                              fontWeight: FontWeight.w500,
                              color: AppColors.neutral800,
                            ),
                          ),
                          const Gap(70),
                          Padding(
                            padding: const EdgeInsets.all(16).r,
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      TextUi(
                                        'Account Number',
                                        style: AppTypography.bodySmall.copyWith(
                                          fontWeight: FontWeight.w400,
                                          fontFamily: 'Sora',
                                          fontSize: 8,
                                          height: 12 / 8,
                                          color: AppColors.neutral500,
                                        ),
                                      ),
                                      TextUi(
                                        '**** 3636',
                                        style: AppTypography.bodySmall.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Sora',
                                          color: AppColors.neutral800,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      TextUi(
                                        'Expiry date',
                                        style: AppTypography.bodySmall.copyWith(
                                          fontWeight: FontWeight.w400,
                                          fontFamily: 'Sora',
                                          fontSize: 8,
                                          height: 12 / 8,
                                          color: AppColors.neutral500,
                                        ),
                                      ),
                                      TextUi(
                                        '**/**',
                                        style: AppTypography.bodySmall.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontFamily: 'Sora',
                                          color: AppColors.neutral800,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  top: 16,
                  left: 16,
                ).r,
                child: TextUi(
                  'Cards',
                  style: AppTypography.headlineMedium.copyWith(
                    color: context.contentPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Positioned(
                bottom: 50.r,
                left: 16.r,
                right: 16.r,
                child: const ButtonUi.primary(
                  text: 'Coming Soon',
                  disabledFgColor: AppColors.white,
                  disabledBgColor: AppColors.neutral900,
                ),
              ),
              Padding(
                padding: AppStyles.pagePadding.r,
                child: const CustomScrollView(
                  physics: BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  slivers: [
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
