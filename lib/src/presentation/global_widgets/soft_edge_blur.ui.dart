import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:soft_edge_blur/soft_edge_blur.dart';
import 'package:rovvo/src/presentation/global_widgets/bottom_app_bar.ui.dart' show BottomAppBarUi;
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart' show BottomAppBarUi;

/// A reusable widget that applies a soft edge blur effect to its child.
///
/// This is commonly used to create a smooth fade effect at the bottom of
/// scrollable content, especially when using [BottomAppBarUi].
///
/// Example:
/// ```dart
/// SoftEdgeBlurUi(
///   child: CustomScrollView(
///     slivers: [...],
///   ),
/// )
/// ```
class SoftEdgeBlurUi extends StatelessWidget {
  const SoftEdgeBlurUi({
    required this.child,
    this.enabled = true,
    this.edges = const [
      SoftEdge.bottom(),
    ],
    super.key,
  });

  /// Creates a soft edge blur with only a bottom edge.
  SoftEdgeBlurUi.bottom({
    required this.child,
    this.enabled = true,
    double size = 60,
    double visiblePosition = 0.05,
    super.key,
  }) : edges = [
         SoftEdge.bottom(
           size: size,
           visiblePosition: visiblePosition,
         ),
       ];

  /// Creates a soft edge blur with only a top edge.
  SoftEdgeBlurUi.top({
    required this.child,
    this.enabled = true,
    double size = 60,
    double visiblePosition = 0.05,
    super.key,
  }) : edges = [
         SoftEdge.top(
           size: size,
           visiblePosition: visiblePosition,
         ),
       ];

  /// The widget below this widget in the tree.
  final Widget child;

  /// Whether the blur effect is enabled. When false, returns [child] directly.
  final bool enabled;

  /// The edges to apply the blur effect to.
  final List<SoftEdge> edges;

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;

    return SoftEdgeBlur(
      edges: edges
          .map(
            (edge) => EdgeBlur(
              type: edge.type,
              size: edge.size.r,
              sigma: edge.sigma,
              tintColor: edge.tintColor ?? context.theme.scaffoldBackgroundColor,
              controlPoints: [
                ControlPoint(
                  position: edge.visiblePosition,
                  type: ControlPointType.visible,
                ),
                ControlPoint(
                  position: edge.transparentPosition,
                  type: ControlPointType.transparent,
                ),
              ],
            ),
          )
          .toList(),
      child: child,
    );
  }
}

/// Configuration for a single soft edge blur.
class SoftEdge {
  const SoftEdge({
    required this.type,
    this.size = 60,
    this.sigma = 20,
    this.visiblePosition = 0.05,
    this.transparentPosition = 1.0,
    this.tintColor,
  });

  /// Creates a bottom edge blur configuration.
  const SoftEdge.bottom({
    this.size = 60,
    this.sigma = 20,
    this.visiblePosition = 0.05,
    this.transparentPosition = 1.0,
    this.tintColor,
  }) : type = EdgeType.bottomEdge;

  /// Creates a top edge blur configuration.
  const SoftEdge.top({
    this.size = 60,
    this.sigma = 20,
    this.visiblePosition = 0.05,
    this.transparentPosition = 1.0,
    this.tintColor,
  }) : type = EdgeType.topEdge;

  /// Creates a left edge blur configuration.
  const SoftEdge.left({
    this.size = 60,
    this.sigma = 20,
    this.visiblePosition = 0.05,
    this.transparentPosition = 1.0,
    this.tintColor,
  }) : type = EdgeType.leftEdge;

  /// Creates a right edge blur configuration.
  const SoftEdge.right({
    this.size = 60,
    this.sigma = 20,
    this.visiblePosition = 0.05,
    this.transparentPosition = 1.0,
    this.tintColor,
  }) : type = EdgeType.rightEdge;

  /// The type of edge (top, bottom, left, right).
  final EdgeType type;

  /// The size of the blur area in logical pixels.
  final double size;

  /// The blur sigma value. Higher values create more blur.
  final double sigma;

  /// The position where content becomes fully visible (0.0 to 1.0).
  /// Default is 0.05 (5% from the edge).
  final double visiblePosition;

  /// The position where content becomes fully transparent (0.0 to 1.0).
  /// Default is 1.0 (at the edge).
  final double transparentPosition;

  /// The tint color for the blur. Defaults to scaffold background color.
  final Color? tintColor;
}
