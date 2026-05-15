import 'package:get/get.dart';

class AccountLimitsController extends GetxController {
  // Limit data could be fetched from API
  // For now, these are placeholder values

  final List<LimitItem> dailyLimits = [
    LimitItem(
      title: 'Daily transfer limit',
      limit: '₦500,000',
      used: '₦0',
    ),
    LimitItem(
      title: 'Daily withdrawal limit',
      limit: '₦200,000',
      used: '₦0',
    ),
    LimitItem(
      title: 'Daily card spend limit',
      limit: '₦1,000,000',
      used: '₦0',
    ),
  ];

  final List<LimitItem> monthlyLimits = [
    LimitItem(
      title: 'Monthly transfer limit',
      limit: '₦5,000,000',
      used: '₦0',
    ),
    LimitItem(
      title: 'Monthly withdrawal limit',
      limit: '₦2,000,000',
      used: '₦0',
    ),
  ];

  final List<LimitItem> transactionLimits = [
    LimitItem(
      title: 'Single transfer limit',
      limit: '₦500,000',
    ),
    LimitItem(
      title: 'Single withdrawal limit',
      limit: '₦100,000',
    ),
  ];
}

class LimitItem {
  LimitItem({
    required this.title,
    required this.limit,
    this.used,
  });

  final String title;
  final String limit;
  final String? used;

  double get usagePercentage {
    if (used == null) return 0;
    // In a real app, parse and calculate actual percentage
    return 0;
  }
}
