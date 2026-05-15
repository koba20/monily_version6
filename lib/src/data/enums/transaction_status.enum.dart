import 'package:flutter/widgets.dart';
import 'package:rovvo/src/presentation/resources/res.dart';

enum TransactionStatusEnum {
  failed(
    displayName: 'Failed',
    icon: AppIcons.close,
  ),
  pending(
    displayName: 'Pending',
    icon: AppIcons.clockArms,
  ),
  success(
    displayName: 'Successful',
    icon: AppIcons.check,
  )
  ;

  const TransactionStatusEnum({
    required this.displayName,
    required this.icon,
  });

  final String displayName;
  final String icon;
}

extension TransactionStatusEnumX on TransactionStatusEnum {
  bool get isFailed => this == TransactionStatusEnum.failed;
  bool get isPending => this == TransactionStatusEnum.pending;
  bool get isSuccessful => this == TransactionStatusEnum.success;

  String localizedName(BuildContext context) {
    return switch (this) {
      TransactionStatusEnum.failed => 'Failed',
      TransactionStatusEnum.pending => 'Pending',
      TransactionStatusEnum.success => 'Successful',
    };
  }
}
