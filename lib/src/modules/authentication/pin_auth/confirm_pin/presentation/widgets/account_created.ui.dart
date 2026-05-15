import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rovvo/src/domain/services/navigation/navigation.service.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class AccountCreatedUi extends StatefulWidget {
  const AccountCreatedUi({super.key});

  @override
  State<AccountCreatedUi> createState() => _AccountCreatedUiState();
}

class _AccountCreatedUiState extends State<AccountCreatedUi> {
  static const _title = 'Hello Oluwaseun!';
  static const _subtitle = 'Welcome to Rovvo! Your partner for seamless cross-border payments';

  String _displayedTitle = '';
  String _displayedSubtitle = '';
  bool _showButton = false;

  @override
  void initState() {
    super.initState();
    _startAnimationSequence();
  }

  Future<void> _startAnimationSequence() async {
    await Future<void>.delayed(const Duration(milliseconds: 200));

    await _typeText(
      _title,
      (text) => _updateState(() => _displayedTitle = text),
      baseSpeed: 35,
    );

    await Future<void>.delayed(const Duration(milliseconds: 300));

    await _typeText(
      _subtitle,
      (text) => _updateState(() => _displayedSubtitle = text),
      baseSpeed: 18,
    );

    await Future<void>.delayed(const Duration(milliseconds: 150));
    _updateState(() => _showButton = true);
  }

  Future<void> _typeText(
    String text,
    void Function(String) onUpdate, {
    required int baseSpeed,
  }) async {
    final buffer = StringBuffer();

    for (var i = 0; i < text.length; i++) {
      if (!mounted) return;

      final char = text[i];
      buffer.write(char);
      onUpdate(buffer.toString());

      final delay = switch (char) {
        '!' || '?' => baseSpeed * 8,
        '.' || ',' => baseSpeed * 5,
        ' ' => baseSpeed ~/ 2,
        _ => baseSpeed,
      };

      await Future<void>.delayed(Duration(milliseconds: delay));
    }
  }

  void _updateState(VoidCallback fn) {
    if (mounted) setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: GestureDetector(
        onTap: () => removePrimaryFocusFromUiElement(context),
        child: Scaffold(
          appBar: const EmptyAppBarUi(),
          body: SafeArea(
            child: Padding(
              padding: AppStyles.pagePadding.r,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Gap(8),
                  Image.asset(
                    AppImages.rovvoLogo,
                    height: 48.r,
                    color: context.contentBrand,
                  ),
                  const Gap(24),
                  const Spacer(flex: 2),
                  TextUi(
                    _displayedTitle.isEmpty ? ' ' : _displayedTitle,
                    textAlign: TextAlign.center,
                    fontWeight: FontWeight.w600,
                    color: context.contentPrimary,
                    style: AppTypography.headlineMedium,
                  ),
                  if (_displayedTitle.isNotEmpty) ...[
                    const Gap(8),
                    TextUi.bodyMedium(
                      _displayedSubtitle.isEmpty ? ' ' : _displayedSubtitle,
                      textAlign: TextAlign.center,
                      fontWeight: FontWeight.w500,
                      color: context.contentSecondary,
                    ),
                  ],
                  const Gap(48),
                  const Spacer(flex: 4),
                  if (_showButton) ...[
                    SlideInUp(
                      from: 100.r,
                      curve: Curves.elasticOut,
                      duration: const Duration(milliseconds: 700),
                      child: ButtonUi.primary(
                        text: 'Start Spending!',
                        onPressed: () => navigationService.navigateToAndRemoveUntil(
                          Routes.dashboard,
                        ),
                      ),
                    ),
                  ] else ...[
                    const SizedBox(height: 48),
                  ],
                  const Gap(16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
