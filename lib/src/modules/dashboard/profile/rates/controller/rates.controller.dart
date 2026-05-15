import 'package:get/get.dart';

class RatesController extends GetxController {
  // Rate data could be fetched from API
  // For now, these are placeholder values

  final List<RateItem> transferRates = [
    RateItem(
      title: 'Nigeria to South Africa',
      rate: '1 NGN = 0.012 ZAR',
      fee: '1.5%',
    ),
    RateItem(
      title: 'South Africa to Nigeria',
      rate: '1 ZAR = 82.50 NGN',
      fee: '1.5%',
    ),
    RateItem(
      title: 'Kenya to Nigeria',
      rate: '1 KES = 11.50 NGN',
      fee: '1.5%',
    ),
    RateItem(
      title: 'Ghana to Nigeria',
      rate: '1 GHS = 125.00 NGN',
      fee: '1.5%',
    ),
  ];
}

class RateItem {
  RateItem({
    required this.title,
    required this.rate,
    required this.fee,
  });

  final String title;
  final String rate;
  final String fee;
}
