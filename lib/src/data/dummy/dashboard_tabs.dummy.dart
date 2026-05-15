import 'package:flutter/foundation.dart' show immutable;
import 'package:rovvo/src/presentation/resources/res.dart';

@immutable
class DashboardTab {
  const DashboardTab({
    required this.label,
    this.icon = '',
    this.activeIcon = '',
  });

  final String label;
  final String icon;
  final String activeIcon;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is DashboardTab && other.label == label && other.icon == icon && other.activeIcon == activeIcon;
  }

  @override
  int get hashCode => Object.hash(label, icon, activeIcon);
}

const dashboardTabs = <DashboardTab>[
  DashboardTab(
    label: 'Cards',
    icon: AppIcons.cards,
    activeIcon: AppIcons.cards,
  ),
  DashboardTab(
    label: 'Wallet',
    icon: AppIcons.dollarCurrencyCircle,
    activeIcon: AppIcons.dollarCurrencyCircle,
  ),
  DashboardTab(
    label: 'Profile',
    icon: AppIcons.user,
    activeIcon: AppIcons.user,
  ),
];
