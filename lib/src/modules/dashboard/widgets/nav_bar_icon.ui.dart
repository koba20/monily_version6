import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:rovvo/src/data/dummy/dashboard_tabs.dummy.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class NavBarIconUi extends StatelessWidget {
  const NavBarIconUi({
    required this.isActive,
    required this.tabItem,
    super.key,
  });

  final bool isActive;
  final DashboardTab tabItem;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24.r,
      width: 24.r,
      child: AnimatedCrossFade(
        duration: AppDurations.fast,
        reverseDuration: AppDurations.xFast,
        firstCurve: Curves.easeOut,
        secondCurve: Curves.easeOut,
        crossFadeState: isActive ? CrossFadeState.showFirst : CrossFadeState.showSecond,
        firstChild: Center(
          child: SvgAssetUi(
            key: UniqueKey(),
            tabItem.activeIcon,
            color: context.contentBrand,
            width: 20,
            height: 20,
          ),
        ),
        secondChild: Center(
          child: SvgAssetUi(
            key: UniqueKey(),
            tabItem.icon,
            color: context.contentTertiary,
            width: 20,
            height: 20,
          ),
        ),
      ),
    );
  }
}
