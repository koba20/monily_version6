import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/presentation/views.dart';
import 'package:rovvo/src/routing/middlewares/middlewares.dart';

part 'app_routes.dart';

/// Page definitions for GetX routing.
class AppPages {
  AppPages._();

  /// Initial route.
  static const initial = Routes.splash;

  /// List of all pages.
  static final pages = <GetPage<dynamic>>[
    GetPage(
      name: Routes.splash,
      page: () => const SplashUi(),
    ),
    GetPage(
      name: Routes.onboarding,
      page: () => const OnboardingUi(),
      middlewares: [
        AuthMiddleware(),
      ],
    ),
    rovvoMainPage(
      name: Routes.login,
      page: () => const LoginUi(),
    ),
    rovvoMainPage(
      name: Routes.signUp,
      page: () => const CreateAccountUi(),
    ),
    rovvoMainPage(
      name: Routes.forgotPasswordInit,
      page: () => const EnterEmailAddressUi(),
    ),
    rovvoMainPage(
      name: Routes.verifyEmailOtp,
      page: () => const VerifyEmailOtpUi(),
    ),
    rovvoMainPage(
      name: Routes.enterPhone,
      page: () => const EnterPhoneNumberUi(),
    ),
    rovvoMainPage(
      name: Routes.verifyPhoneOtp,
      page: () => const VerifyPhoneOtpUi(),
    ),
    rovvoMainPage(
      name: Routes.updatePassword,
      page: () => const UpdatePasswordUi(),
    ),
    rovvoMainPage(
      name: Routes.changePinAuth,
      page: () => const ChangePinUi(),
    ),
    rovvoMainPage(
      name: Routes.setupPinAuth,
      page: () => const CreatePinUi(),
    ),
    rovvoMainPage(
      name: Routes.confirmPinAuth,
      page: () => const ConfirmPinUi(),
    ),
    rovvoMainPage(
      name: Routes.signInViaPin,
      page: () => const SignInViaPinUi(),
    ),
    rovvoMainPage(
      name: Routes.accountCreated,
      page: () => const AccountCreatedUi(),
    ),
    rovvoMainPage(
      name: Routes.dashboard,
      page: () => const DashboardUi(),
    ),
    rovvoMainPage(
      name: Routes.editPersonalDetails,
      page: () => const EditPersonalDetailsUi(),
    ),
    rovvoMainPage(
      name: Routes.support,
      page: () => const SupportUi(),
    ),
    rovvoMainPage(
      name: Routes.rates,
      page: () => const RatesUi(),
    ),
    rovvoMainPage(
      name: Routes.appPreferences,
      page: () => const AppPreferencesUi(),
    ),
    rovvoMainPage(
      name: Routes.accountLimits,
      page: () => const AccountLimitsUi(),
    ),
    rovvoMainPage(
      name: Routes.manageDevices,
      page: () => const ManageDevicesUi(),
    ),
    rovvoMainPage(
      name: Routes.deleteAccount,
      page: () => const DeleteAccountUi(),
    ),
    rovvoMainPage(
      name: Routes.referrals,
      page: () => const ReferralsUi(),
    ),
  ];
}

GetPage<T> rovvoMainPage<T>({
  required String name,
  required Widget Function() page,
  List<GetMiddleware>? middlewares,
  Transition transition = Transition.rightToLeft,
  Duration transitionDuration = const Duration(milliseconds: 250),
  Curve curve = Curves.fastEaseInToSlowEaseOut,
  bool? popGesture,
}) {
  return GetPage<T>(
    name: name,
    curve: curve,
    transition: transition,
    page: page,
    popGesture: popGesture,
    transitionDuration: transitionDuration,
    middlewares: middlewares,
  );
}
