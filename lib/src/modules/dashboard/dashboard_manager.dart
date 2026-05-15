import 'package:flutter/material.dart' hide ThemeExtension;
import 'package:flutter/services.dart' show HapticFeedback, SystemUiOverlayStyle;
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:rovvo/src/data/dummy/dashboard_tabs.dummy.dart';
import 'package:rovvo/src/domain/extensions/extensions.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart' show QueryParams;
import 'package:rovvo/src/modules/dashboard/cards/overview/presentation/cards_overview.ui.dart';
import 'package:rovvo/src/modules/dashboard/profile/overview/controller/profile_overview.controller.dart';
import 'package:rovvo/src/modules/dashboard/profile/overview/presentation/profile_overview.ui.dart';
import 'package:rovvo/src/modules/dashboard/wallet/overview/controller/wallets_overview.controller.dart';
import 'package:rovvo/src/modules/dashboard/wallet/overview/presentation/wallets_overview.ui.dart';
import 'package:rovvo/src/modules/dashboard/widgets/nav_bar_icon.ui.dart';
import 'package:rovvo/src/modules/dashboard/widgets/tab_lifecycle.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/scroll_behaviors/no_glow.behavior.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart' show hideOSKeyboard;

class DashboardUi extends StatefulWidget {
  const DashboardUi({super.key});

  @override
  State<DashboardUi> createState() => _DashboardUiState();
}

class _DashboardUiState extends State<DashboardUi> {
  late DashboardManager controller;
  List<NavigationDestination>? _cachedTabs;
  String? _cachedLocale;

  @override
  void initState() {
    controller = Get.put(DashboardManager());
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<DashboardManager>(force: true);
    super.dispose();
  }

  String _getLocalizedLabel(BuildContext context, String label) {
    return label;
    // return switch (label) {
    //   'Cards' => context.cards,
    //   'Wallet' => context.wallet,
    //   'Profile' => context.profile,
    //   _ => label,
    // };
  }

  List<NavigationDestination> _buildTabs(BuildContext context) {
    final currentLocale = Localizations.localeOf(context).toString();

    // Rebuild cache if locale changed
    if (_cachedLocale != currentLocale) {
      _cachedLocale = currentLocale;
      _cachedTabs = null;
      // _cachedRailDestinations = null;
    }

    return _cachedTabs ??= dashboardTabs.map((item) {
      final label = _getLocalizedLabel(context, item.label);

      return NavigationDestination(
        label: label,
        icon: NavBarIconUi(
          isActive: false,
          tabItem: item,
        ),
        selectedIcon: NavBarIconUi(
          isActive: true,
          tabItem: item,
        ),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    const bottomNavBarHeight = 60;
    final pageViewContent = PageView(
      controller: controller.pageController,
      onPageChanged: controller.onPageChanged,
      physics: const ClampingScrollPhysics(),
      scrollBehavior: NoGlowScrollBehavior(),
      children: const <Widget>[
        TabLifecycle(
          tabIndex: 0,
          child: CardsOverviewUi(),
        ),
        TabLifecycle(
          tabIndex: 1,
          child: WalletsOverviewUi(),
        ),
        TabLifecycle(
          tabIndex: 2,
          child: ProfileOverviewUi(),
        ),
      ],
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: Theme.of(context).brightness == Brightness.dark
          ? AppStyles.lightSystemUIOverlayStyle
          : AppStyles.darkSystemUIOverlayStyle,
      child: Stack(
        children: [
          Positioned.fill(
            bottom: bottomNavBarHeight.r,
            child: pageViewContent,
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              maintainBottomViewPadding: true,
              bottom: false,
              child: SizedBox(
                height: bottomNavBarHeight.r + bottomPadding,
                child: Obx(
                  () => NavigationBarTheme(
                    data: NavigationBarThemeData(
                      backgroundColor: context.theme.scaffoldBackgroundColor,
                      indicatorColor: context.backgroundBrand.withValues(alpha: 0.1),
                      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
                      overlayColor: WidgetStateProperty.resolveWith((states) {
                        if (states.contains(WidgetState.pressed)) {
                          return context.contentTertiary.withValues(alpha: 0.15);
                        }
                        return null;
                      }),
                      labelTextStyle: WidgetStateProperty.resolveWith((states) {
                        final isActive = states.contains(WidgetState.selected);
                        return AppTypography.bodySmall.copyWith(
                          fontSize: AppTypography.bodySmall.fontSize?.normalizeFontSize(context),
                          fontWeight: isActive ? FontWeight.w500 : FontWeight.w400,
                          color: isActive ? context.contentPrimary : context.contentTertiary,
                        );
                      }),
                    ),
                    child: NavigationBar(
                      selectedIndex: controller.currentIndex,
                      onDestinationSelected: (index) {
                        controller.handleTabSelection(index);
                        HapticFeedback.lightImpact();
                      },
                      destinations: _buildTabs(context),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

DashboardManager get dashboardManagerProvider => Get.find<DashboardManager>();

class DashboardManager extends GetxController with UserDataMixin {
  late PageController pageController;

  @override
  void onInit() {
    final args = Get.parameters as QueryParams? ?? {};
    final initialIndex = int.tryParse(args['tabIndex'] ?? '1') ?? 1;

    _currentIndex.value = initialIndex;
    pageController = PageController(initialPage: initialIndex);
    super.onInit();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  final _currentIndex = 1.obs;
  int get currentIndex => _currentIndex.value;

  void handleTabSelection(int i) {
    hideOSKeyboard();

    // Handle tapping already active tab
    if (i == currentIndex) {
      _handleActiveTabTap(i);
      return;
    }

    // Update index and track
    _currentIndex.value = i;
    _trackTabChange(i);

    // Guard against multiple positions attached (can happen during navigation/hot reload)
    if (pageController.hasClients && pageController.positions.length == 1) {
      pageController.jumpToPage(i);
    }
  }

  void onPageChanged(int i) {
    hideOSKeyboard();

    // Only update if swiping changed the page (not from tab selection)
    if (i == currentIndex) {
      return;
    }

    HapticFeedback.lightImpact();

    _currentIndex.value = i;
    _trackTabChange(i);
  }

  void _trackTabChange(int i) {}

  void _handleActiveTabTap(int i) {
    switch (i) {
      case 1:
        Get.find<WalletController>().resetScrollPosition();
      case 2:
        Get.find<ProfileController>().resetScrollPosition();
    }
  }
}
