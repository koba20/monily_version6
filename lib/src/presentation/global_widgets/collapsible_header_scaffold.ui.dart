import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

/// A scaffold that shows a collapsed title in the app bar when
/// the page header is scrolled under it (similar to iOS large title behavior).
class CollapsibleHeaderScaffoldUi extends StatefulWidget {
  const CollapsibleHeaderScaffoldUi({
    required this.title,
    required this.slivers,
    this.subtitle,
    this.subtitleWidget,
    this.actions = const [],
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.leadingIcon = AppIcons.leftArrow,
    this.onLeadingIconTap,
    this.headerCrossAxisAlignment = CrossAxisAlignment.stretch,
    this.headerTextAlign,
    this.titleStyle,
    this.subtitleStyle = AppTypography.bodyMedium,
    this.appBarBackgroundColor,
    this.scrollController,
    this.headerPadding,
    this.animateHeaderTexts = true,
    this.enableSoftEdgeBlur = false,
    this.softEdges = const [SoftEdge.bottom()],
    super.key,
  });

  /// The title displayed in both the page header and collapsed app bar.
  final String title;

  /// Optional subtitle for the page header.
  final String? subtitle;

  /// Optional subtitle widget for the page header.
  final Widget? subtitleWidget;

  /// The slivers to display after the page header.
  /// Each sliver controls its own padding.
  final List<Widget> slivers;

  /// Actions for the app bar.
  final List<Widget> actions;

  /// Floating action button.
  final Widget? floatingActionButton;

  /// Bottom navigation bar.
  final Widget? bottomNavigationBar;

  /// Leading icon for the app bar (e.g., back arrow, close icon).
  /// Set to null to hide the leading icon.
  final String? leadingIcon;

  /// Callback when the leading icon is tapped.
  final VoidCallback? onLeadingIconTap;

  /// Cross axis alignment for the page header.
  final CrossAxisAlignment headerCrossAxisAlignment;

  /// Text alignment for the page header.
  final TextAlign? headerTextAlign;

  /// Title style for the page header.
  final TextStyle? titleStyle;

  /// Subtitle style for the page header.
  final TextStyle subtitleStyle;

  /// Background color for the app bar.
  final Color? appBarBackgroundColor;

  /// Optional scroll controller.
  final ScrollController? scrollController;

  /// Padding for the page header.
  final EdgeInsetsGeometry? headerPadding;

  /// Whether to animate the header texts.
  final bool animateHeaderTexts;

  /// Whether to apply soft edge blur effect to the body.
  final bool enableSoftEdgeBlur;

  /// The edges to apply soft blur to when [enableSoftEdgeBlur] is true.
  final List<SoftEdge> softEdges;

  @override
  State<CollapsibleHeaderScaffoldUi> createState() => _CollapsibleHeaderScaffoldUiState();
}

class _CollapsibleHeaderScaffoldUiState extends State<CollapsibleHeaderScaffoldUi> {
  late ScrollController _scrollController;
  final _headerKey = GlobalKey();
  bool _showCollapsedTitle = false;
  bool _checkScheduled = false;

  @override
  void initState() {
    super.initState();
    _scrollController = widget.scrollController ?? ScrollController();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    if (widget.scrollController == null) {
      _scrollController.dispose();
    } else {
      _scrollController.removeListener(_onScroll);
    }
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant CollapsibleHeaderScaffoldUi oldWidget) {
    super.didUpdateWidget(oldWidget);
    // When slivers change (e.g., filtering), schedule a visibility check
    if (widget.slivers != oldWidget.slivers) {
      _scheduleVisibilityCheck();
    }
  }

  void _scheduleVisibilityCheck() {
    if (_checkScheduled) return;
    _checkScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkScheduled = false;
      _checkHeaderVisibility();
    });
  }

  void _onScroll() {
    _checkHeaderVisibility();
  }

  void _checkHeaderVisibility() {
    final headerContext = _headerKey.currentContext;
    if (headerContext == null) return;

    final renderBox = headerContext.findRenderObject() as RenderBox?;
    if (renderBox == null || !renderBox.hasSize) return;

    // Get the position of the header relative to the screen
    final headerPosition = renderBox.localToGlobal(Offset.zero);
    final headerBottom = headerPosition.dy + renderBox.size.height;

    // App bar height (kToolbarHeight + status bar)
    final appBarBottom = MediaQuery.of(context).padding.top + kToolbarHeight;

    // Show collapsed title when header bottom goes above app bar bottom
    final shouldShowCollapsed = headerBottom < appBarBottom;

    if (shouldShowCollapsed != _showCollapsedTitle) {
      setState(() {
        _showCollapsedTitle = shouldShowCollapsed;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.appBarBackgroundColor,
      floatingActionButton: widget.floatingActionButton,
      bottomNavigationBar: widget.bottomNavigationBar,
      appBar: AppBarUi(
        icon: widget.leadingIcon,
        onIconTap: widget.onLeadingIconTap,
        backgroundColor: widget.appBarBackgroundColor,
        actions: widget.actions,
        centerTitle: true,
        titleWidget: AnimatedOpacity(
          duration: AppDurations.fast,
          opacity: _showCollapsedTitle ? 1.0 : 0.0,
          child: AnimatedSlide(
            duration: AppDurations.fast,
            offset: _showCollapsedTitle ? Offset.zero : const Offset(0, 0.3),
            child: TextUi.titleSmall(
              widget.title,
              fontWeight: FontWeight.w600,
              color: context.contentPrimary,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SoftEdgeBlurUi(
          enabled: widget.enableSoftEdgeBlur,
          edges: widget.softEdges,
          child: CustomScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              SliverPadding(
                padding: widget.headerPadding ?? AppStyles.pagePadding.r,
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Gap(24),
                      PageHeaderUi(
                        key: _headerKey,
                        title: widget.title,
                        subtitle: widget.subtitle,
                        subtitleWidget: widget.subtitleWidget,
                        crossAxisAlignment: widget.headerCrossAxisAlignment,
                        textAlign: widget.headerTextAlign,
                        titleStyle: widget.titleStyle,
                        subtitleStyle: widget.subtitleStyle,
                        animateTexts: widget.animateHeaderTexts,
                      ),
                    ],
                  ),
                ),
              ),
              ...widget.slivers,
            ],
          ),
        ),
      ),
    );
  }
}
