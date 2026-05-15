import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show SizeExtension;
import 'package:get/get.dart';
import 'package:intl/intl.dart' show NumberFormat;

extension NumX on num {
  String get toAmountWithoutDp {
    if (isNaN || isInfinite) {
      return '';
    }

    return NumberFormat('###,###,###,###,##0').format((this * 100).floor() / 100);
  }

  String get toAmount {
    if (isNaN || isInfinite) {
      return '';
    }
    return NumberFormat('###,###,###,###,##0.##').format((this * 100).floor() / 100);
  }

  String get to4Dp {
    if (isNaN || isInfinite) {
      return '';
    }
    return NumberFormat('###,###,###,###,##0.####').format((this * 10000).floor() / 10000);
  }

  String padWithLeadingZero({int length = 2}) {
    return toString().padLeft(length, '0');
  }

  double normalizeFontSize(BuildContext context) {
    return context.width > 638 ? toDouble().spMax : toDouble().sp;
  }
}
