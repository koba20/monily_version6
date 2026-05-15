import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/presentation/resources/res.dart';

class OnboardingController extends GetxController with GetTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> animation;
  late AnimationController shakeController;
  late Animation<double> shakeAnimation;
  late PageController? pageController;

  final currentIndex = 0.obs;
  final currentPageIndex = 0.0.obs;

  @override
  void onInit() {
    pageController = PageController(
      initialPage: 10000 * 3,
    );

    pageController?.addListener(() {
      currentPageIndex.value = (pageController?.page ?? 0.0) % 3;
    });

    animationController = AnimationController(
      vsync: this,
      duration: AppDurations.walkthrough,
    );

    animation = Tween<double>(begin: 0, end: 1).animate(animationController);

    animationController
      ..addStatusListener((status) {
        if (!(pageController?.hasClients ?? false)) {
          return;
        }

        if (status == AnimationStatus.completed) {
          pageController?.nextPage(
            duration: AppDurations.mid,
            curve: Curves.fastOutSlowIn,
          );
        }
      })
      ..forward();

    shakeController = AnimationController(
      vsync: this,
      duration: AppDurations.mid,
    );

    shakeAnimation =
        TweenSequence<double>([
          TweenSequenceItem(tween: Tween(begin: 0, end: -8), weight: 1),
          TweenSequenceItem(tween: Tween(begin: -8, end: 8), weight: 2),
          TweenSequenceItem(tween: Tween(begin: 8, end: -4), weight: 1),
          TweenSequenceItem(tween: Tween(begin: -4, end: 0), weight: 1),
        ]).animate(
          CurvedAnimation(
            parent: shakeController,
            curve: Curves.easeOut,
          ),
        );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      animationController.forward();
      shakeController.forward(from: 0);
    });

    super.onInit();
  }

  @override
  void onClose() {
    animationController.dispose();
    pageController?.dispose();
    pageController = null;
    shakeController.dispose();

    super.onClose();
  }

  void updateCurrentIndex(int index) {
    currentIndex.value = index % 3;

    update(['page_content$index']);

    animationController
      ..reset()
      ..forward();

    shakeController
      ..reset()
      ..forward();
  }

  void navigateToCreateAccountPage() {
    navigationService.navigateTo(
      Routes.signUp,
    );
  }

  void navigateToLoginPage() {
    navigationService.navigateTo(
      Routes.login,
    );
  }
}
