import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:rovvo/src/presentation/resources/res.dart';

/// Default animation configuration
class AnimationDefaults {
  static const Duration delay = AppDurations.instant;
  static const Duration duration = AppDurations.mid;
  static const Curve curve = Curves.fastEaseInToSlowEaseOut;
  static const double from = 10;
}

/// Reusable FadeInUp animation widget
class AppFadeInUp extends StatelessWidget {
  const AppFadeInUp({
    required this.child,
    super.key,
    this.delay = AnimationDefaults.delay,
    this.duration = AnimationDefaults.duration,
    this.curve = AnimationDefaults.curve,
    this.from = AnimationDefaults.from,
    this.animate = true,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Curve curve;
  final double from;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      delay: delay,
      duration: duration,
      curve: curve,
      from: from,
      animate: animate,
      child: child,
    );
  }
}

/// Reusable FadeInDown animation widget
class AppFadeInDown extends StatelessWidget {
  const AppFadeInDown({
    required this.child,
    super.key,
    this.delay = AnimationDefaults.delay,
    this.duration = AnimationDefaults.duration,
    this.curve = AnimationDefaults.curve,
    this.from = AnimationDefaults.from,
    this.animate = true,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Curve curve;
  final double from;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    return FadeInDown(
      delay: delay,
      duration: duration,
      curve: curve,
      from: from,
      animate: animate,
      child: child,
    );
  }
}

/// Reusable FadeInLeft animation widget
class AppFadeInLeft extends StatelessWidget {
  const AppFadeInLeft({
    required this.child,
    super.key,
    this.delay = AnimationDefaults.delay,
    this.duration = AnimationDefaults.duration,
    this.curve = AnimationDefaults.curve,
    this.from = AnimationDefaults.from,
    this.animate = true,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Curve curve;
  final double from;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    return FadeInLeft(
      delay: delay,
      duration: duration,
      curve: curve,
      from: from,
      animate: animate,
      child: child,
    );
  }
}

/// Reusable FadeInRight animation widget
class AppFadeInRight extends StatelessWidget {
  const AppFadeInRight({
    required this.child,
    super.key,
    this.delay = AnimationDefaults.delay,
    this.duration = AnimationDefaults.duration,
    this.curve = AnimationDefaults.curve,
    this.from = AnimationDefaults.from,
    this.animate = true,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Curve curve;
  final double from;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    return FadeInRight(
      delay: delay,
      duration: duration,
      curve: curve,
      from: from,
      animate: animate,
      child: child,
    );
  }
}

/// Reusable SlideInUp animation widget
class AppSlideInUp extends StatelessWidget {
  const AppSlideInUp({
    required this.child,
    super.key,
    this.delay = AnimationDefaults.delay,
    this.duration = AnimationDefaults.duration,
    this.curve = AnimationDefaults.curve,
    this.from = 50.0,
    this.animate = true,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Curve curve;
  final double from;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    return SlideInUp(
      delay: delay,
      duration: duration,
      curve: curve,
      from: from,
      animate: animate,
      child: child,
    );
  }
}

/// Reusable SlideInDown animation widget
class AppSlideInDown extends StatelessWidget {
  const AppSlideInDown({
    required this.child,
    super.key,
    this.delay = AnimationDefaults.delay,
    this.duration = AnimationDefaults.duration,
    this.curve = AnimationDefaults.curve,
    this.from = 50.0,
    this.animate = true,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Curve curve;
  final double from;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    return SlideInDown(
      delay: delay,
      duration: duration,
      curve: curve,
      from: from,
      animate: animate,
      child: child,
    );
  }
}

/// Reusable SlideInLeft animation widget
class AppSlideInLeft extends StatelessWidget {
  const AppSlideInLeft({
    required this.child,
    super.key,
    this.delay = AnimationDefaults.delay,
    this.duration = AnimationDefaults.duration,
    this.curve = AnimationDefaults.curve,
    this.from = 50.0,
    this.animate = true,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Curve curve;
  final double from;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    return SlideInLeft(
      delay: delay,
      duration: duration,
      curve: curve,
      from: from,
      animate: animate,
      child: child,
    );
  }
}

/// Reusable SlideInRight animation widget
class AppSlideInRight extends StatelessWidget {
  const AppSlideInRight({
    required this.child,
    super.key,
    this.delay = AnimationDefaults.delay,
    this.duration = AnimationDefaults.duration,
    this.curve = AnimationDefaults.curve,
    this.from = 50.0,
    this.animate = true,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Curve curve;
  final double from;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    return SlideInRight(
      delay: delay,
      duration: duration,
      curve: curve,
      from: from,
      animate: animate,
      child: child,
    );
  }
}

/// Reusable FadeIn animation widget
class AppFadeIn extends StatelessWidget {
  const AppFadeIn({
    required this.child,
    super.key,
    this.delay = AnimationDefaults.delay,
    this.duration = AnimationDefaults.duration,
    this.curve = AnimationDefaults.curve,
    this.animate = true,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Curve curve;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    return FadeIn(
      delay: delay,
      duration: duration,
      curve: curve,
      animate: animate,
      child: child,
    );
  }
}

/// Reusable ZoomIn animation widget
class AppZoomIn extends StatelessWidget {
  const AppZoomIn({
    required this.child,
    super.key,
    this.delay = AnimationDefaults.delay,
    this.duration = AnimationDefaults.duration,
    this.curve = AnimationDefaults.curve,
    this.from = 0.5,
    this.animate = true,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Curve curve;
  final double from;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    return ZoomIn(
      delay: delay,
      duration: duration,
      curve: curve,
      from: from,
      animate: animate,
      child: child,
    );
  }
}

/// Reusable BounceInUp animation widget
class AppBounceInUp extends StatelessWidget {
  const AppBounceInUp({
    required this.child,
    super.key,
    this.delay = AnimationDefaults.delay,
    this.duration = AnimationDefaults.duration,
    this.from = 50.0,
    this.animate = true,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final double from;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    return BounceInUp(
      delay: delay,
      duration: duration,
      from: from,
      animate: animate,
      child: child,
    );
  }
}
