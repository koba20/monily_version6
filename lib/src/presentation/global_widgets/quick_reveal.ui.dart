import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension, SizeExtension;
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_group.dart';
import 'package:rovvo/src/data/data_sources/local/keys/storage_access_key.dart';
import 'package:rovvo/src/presentation/resources/res.dart';

class QuickRevealUi extends StatefulWidget {
  const QuickRevealUi({
    required this.child,
    this.placeholderSize = 2,
    this.spacing = 4,
    this.revealChild,
    this.onRevealChild,
    this.placeholderWidget,
    this.placeholderColor,
    super.key,
  });

  final Widget child;
  final double placeholderSize;
  final Color? placeholderColor;
  final double spacing;
  final bool? revealChild;
  final Widget? placeholderWidget;
  final ValueChanged<bool>? onRevealChild;

  @override
  State<QuickRevealUi> createState() => _QuickRevealUiState();
}

class _QuickRevealUiState extends State<QuickRevealUi> {
  bool _showChild = false;
  late Box<dynamic> _box;

  @override
  void setState(VoidCallback fn) {
    if (!mounted) return;
    super.setState(fn);
  }

  void triggerQuickReveal() {
    setState(() {
      _showChild = true;
    });
    Future<void>.delayed(AppDurations.walkthrough).then((_) {
      setState(() {
        _showChild = false;
      });
    });
  }

  void _valueChanged() {
    _showChild = _box.get(StorageAccessKey.walletBalanceVisibility.accessKey)?.toString().toLowerCase() == 'true';
    widget.onRevealChild?.call(_showChild);
    setState(() {});
  }

  @override
  void initState() {
    _box = Hive.box<dynamic>(StorageAccessKey.walletBalanceVisibility.group.boxName);
    _box.listenable(keys: [StorageAccessKey.walletBalanceVisibility.accessKey]).addListener(_valueChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _valueChanged();
    });
    super.initState();
  }

  @override
  void dispose() {
    _box.listenable(keys: [StorageAccessKey.walletBalanceVisibility.accessKey]).removeListener(_valueChanged);
    super.dispose();
  }

  @override
  void didUpdateWidget(QuickRevealUi oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.revealChild != null && widget.revealChild != _showChild) {
      setState(() {
        _showChild = widget.revealChild!;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedCrossFade(
      duration: AppDurations.regular,
      firstCurve: Curves.easeOutCubic,
      secondCurve: Curves.easeInCubic,
      sizeCurve: Curves.easeInOutCubic,
      reverseDuration: Duration.zero,
      crossFadeState: _showChild ? CrossFadeState.showSecond : CrossFadeState.showFirst,
      secondChild: widget.child,
      firstChild: GestureDetector(
        onTap: widget.revealChild == null ? triggerQuickReveal : null,
        behavior: HitTestBehavior.translucent,
        child:
            widget.placeholderWidget ??
            Container(
              height: 16.r,
              padding: EdgeInsets.symmetric(vertical: (16 - (widget.placeholderSize.r * 2)) / 2).r,
              child: Row(
                spacing: widget.spacing.r,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ...List.generate(
                    3,
                    (_) {
                      return CircleAvatar(
                        radius: widget.placeholderSize.r,
                        backgroundColor: widget.placeholderColor ?? context.contentTertiary,
                      );
                    },
                  ),
                ],
              ),
            ),
      ),
    );
  }
}
