/// Layout breakpoint values from design system.
abstract class AppBreakpoints {
  /// Small breakpoint (mobile) - 393px
  static const double s = 393;

  /// Medium breakpoint (tablet) - 768px
  static const double m = 768;

  /// Large breakpoint (desktop) - 1024px
  static const double l = 1024;

  /// Extra large breakpoint (wide desktop) - 1440px
  static const double xl = 1440;

  /// Check if width is mobile size
  static bool isMobile(double width) => width < m;

  /// Check if width is tablet size
  static bool isTablet(double width) => width >= m && width < l;

  /// Check if width is desktop size
  static bool isDesktop(double width) => width >= l && width < xl;

  /// Check if width is wide desktop size
  static bool isWideDesktop(double width) => width >= xl;
}
