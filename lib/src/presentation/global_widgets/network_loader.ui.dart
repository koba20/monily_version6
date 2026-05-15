import 'dart:ui' show ImageFilter;

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/presentation/resources/res.dart';

class NetworkLoaderUi extends StatelessWidget {
  const NetworkLoaderUi({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 4,
          sigmaY: 4,
        ),
        child: Container(
          alignment: Alignment.center,
          color: AppColors.black.withValues(alpha: .5),
          width: context.width,
          height: context.height,
          child: SafeArea(
            child: Center(
              child: Pulse(
                infinite: true,
                duration: const Duration(milliseconds: 1500),
                from: .8,
                to: 1.2,
                child: Image.asset(
                  key: const Key('network_loader_logo'),
                  AppImages.rovvoLogo,
                  height: 80.r,
                  cacheHeight: 80,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
