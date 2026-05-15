import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rive/rive.dart';

/// A simple widget to display a Rive animation from an asset.
class RiveAssetUi extends StatelessWidget {
  const RiveAssetUi(
    this.asset, {
    this.height,
    this.width,
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
    this.artboardName,
    this.stateMachineName,
    super.key,
  });

  /// The asset path (e.g., 'assets/rive/clap.riv')
  final String asset;

  /// Optional height constraint
  final double? height;

  /// Optional width constraint
  final double? width;

  /// How to fit the animation in the box
  final BoxFit fit;

  /// Alignment within the box
  final Alignment alignment;

  /// Optional artboard name to use (uses default if null)
  final String? artboardName;

  /// Optional state machine name to use (uses default if null)
  final String? stateMachineName;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height?.r,
      width: width?.r,
      child: RiveWidgetBuilder(
        fileLoader: FileLoader.fromAsset(
          asset,
          riveFactory: Factory.rive,
        ),
        artboardSelector: artboardName != null ? ArtboardNamed(artboardName!) : const ArtboardDefault(),
        stateMachineSelector: stateMachineName != null
            ? StateMachineNamed(stateMachineName!)
            : const StateMachineDefault(),
        builder: (context, state) {
          return switch (state) {
            RiveLoading() => const SizedBox.shrink(),
            RiveFailed() => const SizedBox.shrink(),
            RiveLoaded(:final controller) => RiveWidget(
              controller: controller,
              fit: _convertFit(fit),
              alignment: alignment,
            ),
          };
        },
      ),
    );
  }

  Fit _convertFit(BoxFit boxFit) {
    return switch (boxFit) {
      BoxFit.fill => Fit.fill,
      BoxFit.contain => Fit.contain,
      BoxFit.cover => Fit.cover,
      BoxFit.fitWidth => Fit.fitWidth,
      BoxFit.fitHeight => Fit.fitHeight,
      BoxFit.none => Fit.none,
      BoxFit.scaleDown => Fit.scaleDown,
    };
  }
}
