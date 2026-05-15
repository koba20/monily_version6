import 'package:collection/collection.dart' show IterableExtension;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/data/dtos/dto.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/modules/authentication/create_account/about_user/presentation/about_user.ui.dart';
import 'package:rovvo/src/modules/authentication/create_account/overview/presentation/widgets/select_country.ui.dart';
import 'package:rovvo/src/modules/authentication/pin_auth/confirm_pin/presentation/confirm_pin.ui.dart';
import 'package:rovvo/src/modules/authentication/pin_auth/create_pin/presentation/create_pin.ui.dart';
import 'package:rovvo/src/modules/authentication/verifications/email/verify_email/presentation/verify_email_otp.ui.dart';
import 'package:rovvo/src/modules/authentication/verifications/phone/enter_phone_number/presentation/enter_phone_number.ui.dart';
import 'package:rovvo/src/modules/authentication/verifications/phone/verify_phone/presentation/verify_phone_otp.ui.dart';

class CreateAccountController extends GetxController with UserDataMixin, ViewStateMixin {
  late final GlobalKey<NavigatorState> navigatorKey;
  final currentPageIndex = 0.obs;
  late List<AcceptableValue> supportedCountries;
  final selectedCountry = const AcceptableValue().obs;

  @override
  void onInit() {
    navigatorKey = GlobalKey<NavigatorState>();
    navigationService.registerNestedNavigator('createAccount', navigatorKey);
    populateCountries();
    super.onInit();
  }

  @override
  void onClose() {
    navigationService.unregisterNestedNavigator('createAccount');
    super.onClose();
  }

  final _onboardingRoutes = {
    0: Routes.selectCountry,
    10: Routes.aboutUser,
    11: Routes.verifyEmailOtp,
    20: Routes.enterPhone,
    21: Routes.verifyPhoneOtp,
    30: Routes.setupPinAuth,
    31: Routes.confirmPinAuth,
  };

  String get initialRoute => _onboardingRoutes[0]!;

  Route<Widget>? onGenerateRoute(RouteSettings settings) {
    updateCurrentPageIndex(settings.name ?? '');

    Get.routing.args = currentPageIndex.value == 0 ? Get.arguments : settings.arguments;

    return GetPageRoute(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 250),
      curve: Curves.fastEaseInToSlowEaseOut,
      page: () => switch (settings.name) {
        Routes.aboutUser => const AboutUserUi(),
        Routes.verifyEmailOtp => const VerifyEmailOtpUi(),
        Routes.enterPhone => const EnterPhoneNumberUi(),
        Routes.verifyPhoneOtp => const VerifyPhoneOtpUi(),
        Routes.setupPinAuth => const CreatePinUi(),
        Routes.confirmPinAuth => const ConfirmPinUi(),
        _ => const SelectCountryUi(),
      },
    );
  }

  void updateCurrentPageIndex(String routeName) {
    final routeIndex =
        _onboardingRoutes.entries
            .singleWhereOrNull(
              (entry) => entry.value.toLowerCase() == routeName.toLowerCase(),
            )
            ?.key ??
        0;

    currentPageIndex.value = (routeIndex / 10).floor();
  }

  void onBackButtonTapped() {
    if (currentPageIndex.value > 0) {
      navigatorKey.currentState?.pop();
    } else {
      // At the first page, exit the create account flow
      navigationService.goBack();
    }
  }

  /// Update page index when route is popped (including iOS swipe back)
  void onRoutePop(String? poppedRouteName) {
    // get the previous route based on the popped route name
    // then use it to get the index of this new page and update currentPageIndex accordingly
    final indexOfPoppedRoute = _onboardingRoutes.entries
        .singleWhereOrNull(
          (entry) => entry.value.toLowerCase() == poppedRouteName?.toLowerCase(),
        )
        ?.key;

    if (indexOfPoppedRoute == null) {
      return;
    }

    final sortedKeys = _onboardingRoutes.keys.toList()..sort();
    final currentKeyIndex = sortedKeys.indexOf(indexOfPoppedRoute);

    if (currentKeyIndex <= 0) {
      return;
    }

    final previousKey = sortedKeys[currentKeyIndex - 1];

    currentPageIndex.value = (previousKey / 10).floor();
  }

  void navigateToAboutUserPage() {
    navigatorKey.currentState?.pushNamed(
      Routes.aboutUser,
      arguments: {
        'isAccountSetupFlow': true,
        'selectedCountry': Country.fromAcceptableValue(selectedCountry.value),
      },
    );
  }

  void populateCountries() {
    supportedCountries = countries
        .where(
          (country) => ['NG', 'GH', 'KE', 'ZA'].contains(country.code),
        )
        .map((country) {
          return country.toAcceptableValue();
        })
        .toList();
  }
}
