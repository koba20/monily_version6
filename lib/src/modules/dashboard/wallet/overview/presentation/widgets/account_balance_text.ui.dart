import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rovvo/src/data/data_sources/local/key_value_storage_service.dart';
import 'package:rovvo/src/data/data_sources/local/listeners/balance_visibility.listener.dart';
import 'package:rovvo/src/presentation/global_widgets/animated/number_counter.ui.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/animations/button_pressed_animation.util.dart';
import 'package:rovvo/src/presentation/widgets.dart';

// basically account balance with visibility toggle icon
class AccountBalanceTextUi extends StatelessWidget {
  const AccountBalanceTextUi({
    required this.currency,
    required this.balance,
    this.decimals = 2,
    super.key,
  });

  final String currency;
  final double balance;
  final int decimals;

  @override
  Widget build(BuildContext context) {
    return WalletBalanceVisibilityListener(
      builder: (displayWalletBalance) {
        return ButtonPressAnimation.noShrink(
          onTap: () {
            if (displayWalletBalance) {
              keyValueStorageService.hideWalletBalance();
              // showQuickRevealModal();
            } else {
              keyValueStorageService.showWalletBalance();
            }
          },
          child: SizedBox(
            height: 48.r,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: displayWalletBalance
                      ? Padding(
                          padding: const EdgeInsets.only(top: 8).r,
                          child: NumberCounterTextUi(
                            key: const ValueKey('balance'),
                            value: balance,
                            currency: currency,
                            decimals: decimals,
                          ),
                        )
                      : const LottieAssetUi(
                          AppAnimatedAsset.hiddenBalance,
                          duration: Duration(seconds: 4),
                          delay: Duration(seconds: 2),
                          height: 40,
                          width: 40,
                        ),
                ),
                const Gap(12),
                SvgAssetUi(
                  displayWalletBalance ? AppIcons.viewOff : AppIcons.view,
                  width: 24,
                  height: 24,
                  color: context.contentTertiary,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
