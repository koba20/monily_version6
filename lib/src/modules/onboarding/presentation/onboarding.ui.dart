import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show SystemUiOverlayStyle;
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/data/dummy/onboarding_carousel.dummy.dart';
import 'package:rovvo/src/modules/onboarding/controller/onboarding.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/animations/ticker_police.util.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart' show removePrimaryFocusFromUiElement;
import 'package:rovvo/src/presentation/widgets.dart';

class OnboardingUi extends GetView<OnboardingController> {
  const OnboardingUi({super.key});

  @override
  OnboardingController get controller => Get.put(OnboardingController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => removePrimaryFocusFromUiElement(context),
      onTapDown: (_) => controller.animationController.stop(),
      onTapUp: (_) => controller.animationController.forward(),
      onTapCancel: controller.animationController.forward,
      child: Obx(() {
        final pages = onboardingPageContent(context);
        final pageOffset = controller.currentPageIndex.value;
        final currentIndex = controller.currentIndex.value;

        final idx = pageOffset.floor() % pages.length;
        final next = (idx + 1) % pages.length;
        final t = pageOffset - pageOffset.floor();

        Color lerpColor(Color a, Color b) => Color.lerp(a, b, t)!;

        final bgGradient = LinearGradient.lerp(pages[idx].bgGradient, pages[next].bgGradient, t)!;
        final btnBgColor = lerpColor(pages[idx].primaryBtnBgColor, pages[next].primaryBtnBgColor);
        final btnFgColor = lerpColor(pages[idx].primaryBtnFgColor, pages[next].primaryBtnFgColor);

        final dotColor = btnBgColor;

        final isDark = bgGradient.colors.first.computeLuminance() < 0.4;
        final pageImage = pages[currentIndex % pages.length].image;

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: isDark ? AppStyles.lightSystemUIOverlayStyle : AppStyles.darkSystemUIOverlayStyle,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: Stack(
              fit: StackFit.expand,
              children: [
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(gradient: bgGradient),
                  ),
                ),
                OnScreenTickerMode(
                  onVisibilityChanged: (visible) {
                    if (visible) {
                      if (!controller.animationController.isAnimating) {
                        controller.animationController.forward();
                      }
                    } else {
                      controller.animationController.stop();
                    }
                  },
                  child: PageView.builder(
                    controller: controller.pageController,
                    onPageChanged: controller.updateCurrentIndex,
                    itemBuilder: (_, _) => const SizedBox.expand(),
                  ),
                ),
                Positioned.fill(
                  child: SafeArea(
                    child: Column(
                      children: [
                        const Gap(16),
                        Expanded(
                          child: IgnorePointer(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.r),
                              child: AnimatedBuilder(
                                animation: controller.shakeAnimation,
                                builder: (context, child) {
                                  return Transform.translate(
                                    offset: Offset(controller.shakeAnimation.value, 0),
                                    child: child,
                                  );
                                },
                                child: Image.asset(
                                  pageImage,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const Gap(16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 6.r,
                          children: List.generate(pages.length, (index) {
                            final isActive = index == currentIndex;
                            return AnimatedContainer(
                              duration: AppDurations.fast,
                              width: isActive ? 20.r : 8.r,
                              height: 8.r,
                              decoration: BoxDecoration(
                                color: isActive ? dotColor : dotColor.withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                            );
                          }),
                        ),
                        const Gap(16),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.r),
                          child: Column(
                            children: [
                              ButtonUi.primary(
                                text: 'Get Started',
                                backgroundColor: btnBgColor,
                                foregroundColor: btnFgColor,
                                onPressed: controller.navigateToCreateAccountPage,
                              ),
                              const Gap(12),
                              ButtonUi.primary(
                                text: 'Login',
                                backgroundColor: const Color(0xFFC8CEFC),
                                foregroundColor: const Color(0xFF08224A),
                                onPressed: controller.navigateToLoginPage,
                              ),
                            ],
                          ),
                        ),
                        const Gap(20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
