import 'package:flutter/material.dart';
import 'package:rovvo/src/presentation/resources/res.dart';

/// Enum representing the status of a referral.
enum ReferralStatusEnum {
  pending,
  completed,
  expired
  ;

  bool get isPending => this == pending;
  bool get isCompleted => this == completed;
  bool get isExpired => this == expired;

  /// Display label for the status
  String label(BuildContext context) => switch (this) {
    ReferralStatusEnum.pending => context.pendingText,
    ReferralStatusEnum.completed => context.completedText,
    ReferralStatusEnum.expired => context.expiredText,
  };

  /// Icon asset path for the status
  String get icon => switch (this) {
    ReferralStatusEnum.completed => AppIcons.check,
    ReferralStatusEnum.pending => AppIcons.clockArms,
    ReferralStatusEnum.expired => AppIcons.close,
  };

  /// Status text shown in UI (e.g., reward amount or status label)
  String statusText(BuildContext context) => switch (this) {
    ReferralStatusEnum.completed => r'+$5.00',
    ReferralStatusEnum.pending => context.pendingText,
    ReferralStatusEnum.expired => context.expiredText,
  };

  /// Border color for status indicator
  Color borderColor(BuildContext context) => switch (this) {
    ReferralStatusEnum.completed => context.utilityGreen500,
    ReferralStatusEnum.pending => context.utilityOrange500,
    ReferralStatusEnum.expired => context.utilityRed500,
  };

  /// Background/indicator color for status
  Color indicatorColor(BuildContext context) => switch (this) {
    ReferralStatusEnum.completed => context.utilityGreen400,
    ReferralStatusEnum.pending => context.utilityOrange400,
    ReferralStatusEnum.expired => context.utilityRed400,
  };

  /// Text color for status
  Color textColor(BuildContext context) => switch (this) {
    ReferralStatusEnum.completed => context.utilityGreen600,
    ReferralStatusEnum.pending => context.utilityOrange600,
    ReferralStatusEnum.expired => context.utilityRed600,
  };
}
