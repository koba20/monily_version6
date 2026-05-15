import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show BorderRadiusExtension, SizeExtension;
import 'package:get/get_utils/src/extensions/context_extensions.dart';
import 'package:soft_edge_blur/soft_edge_blur.dart';

class TabLifecycle extends StatefulWidget {
  const TabLifecycle({
    required this.tabIndex,
    required this.child,
    super.key,
  });

  final int tabIndex;
  final Widget child;

  @override
  State<TabLifecycle> createState() => _TabLifecycleState();
}

class _TabLifecycleState extends State<TabLifecycle> with AutomaticKeepAliveClientMixin {
  bool _active = false;

  PageController? _pageController;

  @override
  bool get wantKeepAlive => true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Find the nearest PageView and attach once
    final pageView = context.findAncestorWidgetOfExactType<PageView>();
    final controller = pageView?.controller;

    if (_pageController != controller && controller != null) {
      _pageController?.removeListener(_syncActiveState);
      _pageController = controller;
      _pageController!.addListener(_syncActiveState);

      _syncActiveState(); // only ever called once per tab
    }
  }

  @override
  void dispose() {
    _pageController?.removeListener(_syncActiveState);
    super.dispose();
  }

  void _syncActiveState() {
    if (!mounted) return;

    // Guard against multiple positions attached
    final hasValidController = _pageController?.hasClients ?? false;
    if (!hasValidController || _pageController!.positions.length != 1) {
      return;
    }

    // Use initialPage as fallback when page is null (before first frame)
    final currentPage = _pageController!.page?.round() ?? _pageController!.initialPage;
    final isActive = currentPage == widget.tabIndex;

    if (_active == isActive) return;

    _active = isActive;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final content = TickerMode(
      enabled: _active,
      child: SoftEdgeBlur(
        edges: [
          EdgeBlur(
            type: EdgeType.bottomEdge,
            size: 80.r,
            sigma: 40,
            tintColor: context.theme.scaffoldBackgroundColor,
            controlPoints: [
              ControlPoint(
                position: 0.20,
                type: ControlPointType.visible,
              ),
              ControlPoint(
                position: 1,
                type: ControlPointType.transparent,
              ),
            ],
          ),
        ],
        child: widget.child,
      ),
    );

    if (Platform.isAndroid || context.width > 638.0) {
      return content;
    }

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(48),
      ).r,
      child: content,
    );
  }
}
