import 'package:get/get.dart';

class AppPreferencesController extends GetxController {
  final allowPushNotifications = true.obs;

  // Future<void> setLocale(String locale) async {
  //   _currentLocale.value = locale;
  //   await keyValueStorageService.setAppLocale(locale);
  //   Get.updateLocale(Locale(locale));
  // }
}
