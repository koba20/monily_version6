import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:lottie/lottie.dart';
import 'package:visibility_detector/visibility_detector.dart';

class LottieAssetUi extends StatefulWidget {
  const LottieAssetUi(
    this.asset, {
    this.color,
    this.width,
    this.height,
    this.alignment = Alignment.center,
    this.fit = BoxFit.contain,
    this.animate = true,
    this.repeat = true,
    this.frameRate = const FrameRate(60),
    this.pauseWhenOffScreen = false,
    this.duration,
    this.delay,
    super.key,
  });

  final String asset;
  final double? height;
  final double? width;
  final bool repeat;
  final bool animate;
  final Color? color;
  final Alignment alignment;
  final BoxFit fit;
  final FrameRate frameRate;
  final bool pauseWhenOffScreen;
  final Duration? duration;
  final Duration? delay;

  @override
  State<LottieAssetUi> createState() => _LottieAssetUiState();
}

class _LottieAssetUiState extends State<LottieAssetUi> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _isVisible = true;
  bool _isLoaded = false;
  LottieDelegates? _delegates;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _controller.addStatusListener(_onAnimationStatusChanged);
    _updateDelegates();
  }

  void _onAnimationStatusChanged(AnimationStatus status) {
    if (status == AnimationStatus.completed && widget.repeat && widget.animate && _isVisible) {
      if (widget.delay != null) {
        Future.delayed(widget.delay!, () {
          if (mounted && widget.animate && _isVisible) {
            _controller.forward(from: 0);
          }
        });
      } else {
        _controller.forward(from: 0);
      }
    }
  }

  @override
  void didUpdateWidget(LottieAssetUi oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.color != widget.color) {
      _updateDelegates();
    }
    if (oldWidget.animate != widget.animate) {
      if (widget.animate && _isVisible && _isLoaded) {
        _startAnimation();
      } else {
        _controller.stop();
      }
    }
    // Handle asset change
    if (oldWidget.asset != widget.asset) {
      _isLoaded = false;
      _controller.reset();
    }
  }

  @override
  void reassemble() {
    super.reassemble();
    // Restart animation on hot reload
    if (_isLoaded && widget.animate && _isVisible) {
      _startAnimation();
    }
  }

  void _updateDelegates() {
    _delegates = widget.color != null
        ? LottieDelegates(
            values: [
              ValueDelegate.color(
                const ['**'],
                value: widget.color,
              ),
            ],
          )
        : null;
  }

  @override
  void dispose() {
    _controller
      ..removeStatusListener(_onAnimationStatusChanged)
      ..dispose();
    super.dispose();
  }

  void _startAnimation() {
    if (!mounted) return;
    if (_controller.isAnimating) return;
    _controller.forward(from: 0);
  }

  void _onLoaded(LottieComposition composition) {
    _controller.duration = widget.duration ?? composition.duration;
    _isLoaded = true;

    if (widget.animate && _isVisible) {
      // Use post-frame callback to ensure the widget tree is fully built
      // and the ticker is active
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.animate && _isVisible && !_controller.isAnimating) {
          _startAnimation();
        }
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Fallback: Start animation if loaded but not yet animating
    if (_isLoaded && widget.animate && _isVisible && !_controller.isAnimating) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.animate && _isVisible && !_controller.isAnimating) {
          _startAnimation();
        }
      });
    }
  }

  void _onVisibilityChanged(VisibilityInfo info) {
    final visible = info.visibleFraction > 0;
    if (visible == _isVisible) return;

    _isVisible = visible;
    if (!_isLoaded) return;

    if (visible && widget.animate) {
      _startAnimation();
    } else {
      _controller.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final lottieWidget = Lottie.asset(
      widget.asset,
      controller: _controller,
      onLoaded: _onLoaded,
      height: widget.height?.r,
      width: widget.width?.r,
      fit: widget.fit,
      alignment: widget.alignment,
      frameRate: widget.frameRate,
      // renderCache: RenderCache.drawingCommands,
      delegates: _delegates,
      errorBuilder: (_, _, _) => const SizedBox.shrink(),
    );

    if (!widget.pauseWhenOffScreen) return lottieWidget;

    return VisibilityDetector(
      key: Key('lottie_${widget.asset.hashCode}_${identityHashCode(this)}'),
      onVisibilityChanged: _onVisibilityChanged,
      child: lottieWidget,
    );
  }
}
