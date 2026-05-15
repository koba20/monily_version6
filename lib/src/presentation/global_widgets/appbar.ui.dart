import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show SystemUiOverlayStyle;
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/services/services.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class AppBarUi extends StatelessWidget implements PreferredSizeWidget {
  const AppBarUi({
    super.key,
    this.icon,
    this.actions = const <Widget>[],
    this.bottom,
    this.onIconTap,
    this.backgroundColor,
    this.iconColor,
    this.iconBorderColor,
    this.iconBackgroundColor,
    this.textColor,
    this.leading,
    this.centerTitle = false,
    this.leadingWidth = 48,
    this.systemOverlayStyle,
    this.toolbarHeight = kToolbarHeight,
    this.titleWidget,
    this.scrolledUnderElevation = 0.1,
  });

  final String? icon;
  final Widget? leading;
  final List<Widget> actions;
  final Color? backgroundColor;
  final Color? iconColor;
  final Color? iconBorderColor;
  final Color? iconBackgroundColor;
  final Color? textColor;
  final PreferredSizeWidget? bottom;
  final VoidCallback? onIconTap;
  final double? leadingWidth;
  final double toolbarHeight;
  final bool centerTitle;
  final SystemUiOverlayStyle? systemOverlayStyle;
  final Widget? titleWidget;
  final double scrolledUnderElevation;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      systemOverlayStyle:
          systemOverlayStyle ??
          (context.isDarkMode ? AppStyles.lightSystemUIOverlayStyle : AppStyles.darkSystemUIOverlayStyle),
      automaticallyImplyLeading: false,
      toolbarHeight: toolbarHeight,
      titleSpacing: 0,
      backgroundColor: backgroundColor ?? context.surfaceL0,
      surfaceTintColor: backgroundColor ?? context.surfaceL0,
      leadingWidth: leadingWidth?.r,
      scrolledUnderElevation: scrolledUnderElevation.r,
      shadowColor: context.isDarkMode ? AppColors.neutral500 : AppColors.neutral50,
      foregroundColor: context.contentPrimary,
      bottom: bottom,
      centerTitle: centerTitle,
      title: titleWidget,
      leading: icon != null
          ? Align(
              child: ButtonUi.tertiary(
                isGrayScale: true,
                isIconOnly: true,
                size: ButtonSize.large,
                onPressed: onIconTap ?? navigationService.goBack,
                icon: icon,
                iconColor: iconColor ?? textColor,
                foregroundColor: textColor ?? context.contentPrimary,
                borderColor: iconBorderColor,
                backgroundColor: iconBackgroundColor,
              ),
            )
          : leading,
      actions: actions.isNotEmpty
          ? [
              const Gap(16),
              ...actions,
              const Gap(16),
            ]
          : null,
    );
  }

  //get height of bottom widget
  double get heightOfBottomWidget {
    if (bottom == null) return 0;
    return bottom!.preferredSize.height;
  }

  @override
  Size get preferredSize => Size.fromHeight(
    toolbarHeight + heightOfBottomWidget,
  );
}

class AppBarWithBackwardsCompatibility extends AppBarUi {
  const AppBarWithBackwardsCompatibility({
    bool showIcon = true,
    super.key,
    super.actions,
    super.onIconTap,
    super.backgroundColor,
    super.bottom,
    super.iconColor,
    super.systemOverlayStyle,
    super.centerTitle,
    super.textColor,
    super.titleWidget,
  }) : super(
         icon: showIcon ? AppIcons.leftArrow : null,
       );
}

class AppBarWithCloseIconUi extends AppBarUi {
  const AppBarWithCloseIconUi({
    bool showIcon = true,
    super.key,
    super.actions,
    super.onIconTap,
    super.backgroundColor,
    super.bottom,
    super.iconColor,
    super.iconBorderColor,
    super.iconBackgroundColor,
    super.textColor,
    super.centerTitle,
    super.systemOverlayStyle,
    super.titleWidget,
  }) : super(
         icon: showIcon ? AppIcons.close : null,
       );
}

class EmptyAppBarUi extends AppBarUi {
  const EmptyAppBarUi({
    Color? statusBarColor,
    super.key,
    super.systemOverlayStyle,
    super.onIconTap,
    super.actions,
  }) : super(
         toolbarHeight: 0,
         scrolledUnderElevation: 0,
         backgroundColor: statusBarColor ?? Colors.transparent,
       );
}
