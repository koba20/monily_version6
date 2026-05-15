import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class SearchFieldUi extends StatefulWidget {
  const SearchFieldUi({
    this.controller,
    super.key,
    this.onChanged,
    this.focusNode,
    this.onTap,
    this.autofocus = false,
    this.readOnly = false,
    this.hintText,
    this.onEditingComplete,
    this.textInputAction,
    this.name,
    this.inputFormatter = const [],
    this.prefixIcon,
  });

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final FocusNode? focusNode;
  final VoidCallback? onTap;
  final bool autofocus;
  final bool readOnly;
  final String? name;
  final String? hintText;
  final TextInputAction? textInputAction;
  final VoidCallback? onEditingComplete;
  final List<TextInputFormatter> inputFormatter;
  final Widget? prefixIcon;

  @override
  State<SearchFieldUi> createState() => _SearchFieldUiState();
}

class _SearchFieldUiState extends State<SearchFieldUi> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFieldUi(
      name: widget.name,
      hintText: 'Type to search',
      onEditingComplete: widget.onEditingComplete,
      autofocus: widget.autofocus,
      textInputAction: widget.textInputAction,
      onChanged: widget.onChanged,
      readOnly: widget.readOnly,
      controller: _controller,
      focusNode: widget.focusNode,
      inputFormatters: widget.inputFormatter,
      onTap: widget.onTap,
      showClearButton: false,
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 16, right: 8).r,
        child:
            widget.prefixIcon ??
            SvgAssetUi(
              AppIcons.search,
              width: 20,
              height: 20,
              color: context.contentTertiary,
            ),
      ),
    );
  }
}
