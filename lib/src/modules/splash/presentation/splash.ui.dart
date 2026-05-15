import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:rovvo/src/routing/app_pages.dart';

class SplashUi extends StatefulWidget {
  const SplashUi({super.key});

  @override
  State<SplashUi> createState() => _SplashUiState();
}

class _SplashUiState extends State<SplashUi> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  late final Animation<Alignment> _topAlign;
  late final Animation<double> _topScale;
  late final Animation<double> _topAngle;
  late final Animation<Alignment> _bottomAlign;
  late final Animation<double> _bottomScale;
  late final Animation<double> _bottomAngle;
  late final Animation<double> _logoAngle;
  late final Animation<double> _flash;
  late final Animation<double> _fade;

  static const _bgColor = Color(0xFF1F6FEB);

  @override
  void initState() {
    super.initState();

    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );

    // v_bottom settles first (by t=0.62); v_top slams in ~200ms later (t=0.70)
    _bottomAlign = AlignmentTween(
      begin: const Alignment(1.2, 1),
      end: const Alignment(0, -0.01),
    ).animate(CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0, 0.62, curve: Curves.easeOut),
    ));
    _bottomAngle = Tween<double>(begin: -0.4, end: 0).animate(CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0, 0.62, curve: Curves.easeOut),
    ));

    _topAlign = AlignmentTween(
      begin: const Alignment(-1.2, -1),
      end: const Alignment(-0.05, -0.04),
    ).animate(CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0, 0.70, curve: Curves.easeOut),
    ));
    _topAngle = Tween<double>(begin: 0.4, end: 0).animate(CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0, 0.70, curve: Curves.easeOut),
    ));

    // Scale: 3 phases —
    //   1. fly in large (1.5 → 1.0, easeOut, 65%)
    //   2. brief punch up on slam (1.0 → 1.08, 5%)
    //   3. elastic shrink to final logo (1.08 → 0.26, elasticOut, 30%)
    _topScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.5, end: 1)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 65,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1, end: 1.08)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 5,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.08, end: 0.26)
            .chain(CurveTween(curve: Curves.elasticOut)),
        weight: 30,
      ),
    ]).animate(_ctrl);

    _bottomScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.5, end: 1)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 65,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1, end: 1.08)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 5,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.08, end: 0.26)
            .chain(CurveTween(curve: Curves.elasticOut)),
        weight: 30,
      ),
    ]).animate(_ctrl);

    // White flash peaks at the join moment (t≈0.70), then fades out
    _flash = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 0, end: 0.6), weight: 20),
      TweenSequenceItem(tween: Tween<double>(begin: 0.6, end: 0), weight: 80),
    ]).animate(CurvedAnimation(
      parent: _ctrl,
      curve: const Interval(0.67, 0.84),
    ));

    // After the join, the whole assembled logo rotates as one unit
    _logoAngle = Tween<double>(begin: 0, end: 0.47).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.70, 1, curve: Curves.easeInOut),
      ),
    );

    _fade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0, 0.1, curve: Curves.easeIn),
      ),
    );

    _fireEngineHaptics();

    _ctrl.forward().whenComplete(() {
      HapticFeedback.heavyImpact();
      Future.delayed(const Duration(milliseconds: 380), _proceed);
    });
  }

  // Rapid cranking bursts that taper off, with a heavy slam kick at the join moment
  void _fireEngineHaptics() {
    const kicks = [
      (0, _HapticWeight.heavy),
      (85, _HapticWeight.heavy),
      (170, _HapticWeight.heavy),
      (355, _HapticWeight.medium),
      (570, _HapticWeight.medium),
      (830, _HapticWeight.medium),
      (1150, _HapticWeight.light),
      (1520, _HapticWeight.light),
      (1680, _HapticWeight.heavy), // slam — t=0.70 of 2400ms
      (1940, _HapticWeight.light),
    ];

    for (final (ms, weight) in kicks) {
      Future.delayed(Duration(milliseconds: ms), () {
        if (!mounted) return;
        switch (weight) {
          case _HapticWeight.heavy:
            HapticFeedback.heavyImpact();
          case _HapticWeight.medium:
            HapticFeedback.mediumImpact();
          case _HapticWeight.light:
            HapticFeedback.lightImpact();
        }
      });
    }
  }

  void _proceed() {
    if (!mounted) return;
    Get.offAllNamed<void>(Routes.onboarding);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, _) {
          return Stack(
            children: [
              Transform.rotate(
                angle: _logoAngle.value,
                child: Stack(
                  children: [
                    Align(
                      alignment: _bottomAlign.value,
                      child: Opacity(
                        opacity: _fade.value,
                        child: Transform.rotate(
                          angle: _bottomAngle.value,
                          child: Transform.scale(
                            scale: _bottomScale.value,
                            child: SvgPicture.asset('assets/svg/v_bottom.svg'),
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: _topAlign.value,
                      child: Opacity(
                        opacity: _fade.value,
                        child: Transform.rotate(
                          angle: _topAngle.value,
                          child: Transform.scale(
                            scale: _topScale.value,
                            child: SvgPicture.asset('assets/svg/v_top.svg'),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Impact flash — full-screen white burst on slam
              Positioned.fill(
                child: IgnorePointer(
                  child: ColoredBox(
                    color: Color.fromRGBO(255, 255, 255, _flash.value),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

enum _HapticWeight { heavy, medium, light }
