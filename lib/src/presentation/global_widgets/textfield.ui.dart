import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show TextInputFormatter;
import 'package:flutter_form_builder/flutter_form_builder.dart'
    show FormBuilderField, FormBuilderFieldState, FormBuilderTextField;
import 'package:flutter_screenutil/flutter_screenutil.dart'
    show BoxConstraintsExtension, EdgeInsetsExtension, SizeExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/domain/extensions/extensions.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class TextFieldUi extends StatefulWidget {
  const TextFieldUi({
    super.key,
    this.name,
    this.labelText,
    this.labelTag,
    this.hintText,
    this.controller,
    this.onChanged,
    this.helperText = '',
    this.decoration,
    this.prefixIcon,
    this.errorStyle,
    this.hintStyle,
    this.suffixIcon,
    this.suffixIconGap = 16,
    this.maxLength,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.validator,
    this.inputFormatters,
    this.maxLines = 1,
    this.textStyle,
    this.textInputAction,
    this.focusNode,
    this.nextFocus,
    this.onTap,
    this.autofocus = false,
    this.autovalidateMode,
    this.alwaysShowHelperText = false,
    this.readOnly = false,
    this.enabled = true,
    this.showHelperWidgetOnlyOnFocus = true,
    this.showClearButton = true,
    this.helperWidget,
    this.autofillHints,
    this.textAlign = TextAlign.start,
    this.textAlignVertical = TextAlignVertical.center,
    this.cursorHeight = 20,
    this.cursorColor,
    this.helperStyle,
    this.onTapOutside,
    this.onEditingComplete,
    this.initialValue,
    this.valueTransformer,
    this.isRequired = false,
    this.manuallyUnfocusFieldOnTapOutside = true,
    this.textCapitalization = TextCapitalization.none,
    this.backgroundColor,
    this.labelColor,
    this.hintColor,
    this.actionText,
    this.action,
    this.prefixText,
    this.prefixTextStyle,
    this.floatingLabelBehavior,
    this.height = 48,
    this.borderColor,
    this.onFocusChanged,
  });

  final bool isRequired;
  final String? labelText;
  final String? name;
  final Widget? labelTag;
  final String? hintText;
  final String helperText;
  final TextStyle? helperStyle;
  final Widget? helperWidget;
  final bool showHelperWidgetOnlyOnFocus;
  final bool alwaysShowHelperText;
  final String? initialValue;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final bool obscureText;
  final TextStyle? textStyle;
  final TextAlign textAlign;
  final TextStyle? hintStyle;
  final TextStyle? errorStyle;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTapOutside;
  final VoidCallback? onEditingComplete;
  final FormFieldValidator<String?>? validator;
  final int maxLines;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final double suffixIconGap;
  final InputDecoration? decoration;
  final int? maxLength;
  final TextInputAction? textInputAction;
  final bool autofocus;
  final FocusNode? focusNode;
  final FocusNode? nextFocus;
  final VoidCallback? onTap;
  final TextAlignVertical textAlignVertical;
  final AutovalidateMode? autovalidateMode;
  final bool readOnly;
  final bool enabled;
  final Iterable<String>? autofillHints;
  final double cursorHeight;
  final Color? cursorColor;
  final bool manuallyUnfocusFieldOnTapOutside;
  final dynamic Function(String?)? valueTransformer;
  final TextCapitalization textCapitalization;
  final Color? backgroundColor;
  final Color? hintColor;
  final Color? labelColor;
  final String? actionText;
  final VoidCallback? action;
  final bool showClearButton;
  final String? prefixText;
  final TextStyle? prefixTextStyle;
  final FloatingLabelBehavior? floatingLabelBehavior;
  final double height;
  final Color? borderColor;
  final ValueChanged<bool>? onFocusChanged;

  @override
  State<TextFieldUi> createState() => _TextFieldUiState();
}

class _TextFieldUiState extends State<TextFieldUi> {
  late FocusNode focusNode;
  late GlobalKey<FormBuilderFieldState<FormBuilderField<String>, String>> _formFieldKey;
  late TextEditingController _controller;
  final _hasFocus = false.obs;
  final _hasError = false.obs;
  final _errorText = ''.obs;
  bool _callOnTapOutside = true;

  void onFocusChanged() {
    if (focusNode.hasPrimaryFocus && mounted) {
      _hasFocus.value = true;
    } else {
      _hasFocus.value = false;
    }
    widget.onFocusChanged?.call(_hasFocus.value);
  }

  @override
  void initState() {
    super.initState();
    _controller =
        widget.controller ??
        TextEditingController(
          text: widget.initialValue,
        );
    _formFieldKey = GlobalKey<FormBuilderFieldState<FormBuilderField<String>, String>>();
    focusNode =
        widget.focusNode ??
        FocusNode(
          skipTraversal: true,
          canRequestFocus: false,
        );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      focusNode.addListener(onFocusChanged);
    });
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    if (widget.focusNode == null) {
      focusNode.dispose();
    }
    super.dispose();
  }

  TextStyle get _textStyle => AppTypography.bodyMedium.copyWith(
    fontWeight: widget.textStyle?.fontWeight ?? FontWeight.w500,
    color: widget.textStyle?.color ?? (widget.enabled ? context.contentPrimary : context.contentDisabled),
    height: widget.textStyle?.height ?? (20.r / (AppTypography.bodyMedium.fontSize ?? 14).normalizeFontSize(context)),
    fontSize:
        widget.textStyle?.fontSize?.normalizeFontSize(context) ??
        AppTypography.bodyMedium.fontSize?.normalizeFontSize(context),
    letterSpacing:
        widget.textStyle?.letterSpacing ?? (widget.obscureText ? 0.4 : AppTypography.bodyMedium.letterSpacing),
  );

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        final showHelperText =
            (widget.alwaysShowHelperText && widget.helperText.isNotEmpty) ||
            (widget.helperText.isNotEmpty && _hasFocus.value);
        final showHelperWidget =
            widget.helperWidget != null && (!widget.showHelperWidgetOnlyOnFocus || _hasFocus.value) && !_hasError.value;
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.labelText?.isNotEmpty ?? false) ...[
              TextFieldTapRegion(
                groupId: widget.name ?? widget.labelText ?? '',
                child: TextFieldLabelUi(
                  labelText: widget.labelText,
                  labelColor: widget.labelColor,
                  isRequired: widget.isRequired,
                  enabled: widget.enabled,
                  labelTag: widget.labelTag,
                ),
              ),
              const Gap(8),
            ],
            FormBuilderTextField(
              key: _formFieldKey,
              name: widget.name ?? widget.labelText ?? '',
              maxLines: widget.maxLines,
              valueTransformer: widget.valueTransformer,
              maxLength: widget.maxLength,
              autovalidateMode: widget.autovalidateMode,
              autofocus: widget.autofocus,
              onEditingComplete: () {
                widget.onEditingComplete?.call();
                _callOnTapOutside = false;
                focusNode.unfocus();
              },
              onTapOutside: (event) {
                if (widget.manuallyUnfocusFieldOnTapOutside) {
                  focusNode.unfocus();
                }
                if (!_callOnTapOutside) {
                  return;
                }
                //call this once
                widget.onTapOutside?.call();
                _callOnTapOutside = false;
              },
              textAlign: widget.textAlign,
              textDirection: TextDirection.ltr,
              textAlignVertical: widget.textAlignVertical,
              textCapitalization: widget.textCapitalization,
              autofillHints: widget.enabled ? widget.autofillHints : null,
              onReset: () {
                _hasError.value = false;
                _errorText.value = '';
              },
              validator: (value) {
                if (widget.readOnly || !widget.enabled) {
                  return null;
                }

                final errorText = widget.validator?.call(value);

                WidgetsBinding.instance.addPostFrameCallback((_) {
                  _hasError.value = errorText?.isNotEmpty ?? false;
                  _errorText.value = errorText ?? '';
                });

                return errorText;
              },
              controller: _controller,
              readOnly: widget.readOnly,
              enabled: widget.enabled,
              onChanged: (val) {
                widget.onChanged?.call(val ?? '');
                _callOnTapOutside = true;
              },
              onTap: widget.onTap,
              keyboardType: widget.maxLines > 1 ? TextInputType.multiline : widget.keyboardType,
              autocorrect: false,
              focusNode: focusNode,
              inputFormatters: widget.inputFormatters,
              obscureText: widget.obscureText,
              style: _textStyle,
              cursorColor: widget.cursorColor ?? context.contentBrand,
              cursorWidth: 1,
              cursorHeight: widget.cursorHeight.r,
              textInputAction: widget.textInputAction,
              onSubmitted: (_) {
                if (widget.textInputAction == TextInputAction.next && widget.nextFocus != null) {
                  widget.nextFocus!.requestFocus();
                }
              },
              obscuringCharacter: '●',
              decoration:
                  widget.decoration ??
                  InputDecoration(
                    filled: true,
                    fillColor: widget.enabled ? context.surfaceL1 : context.backgroundDisabled,
                    prefixText: widget.prefixText,
                    prefixStyle: widget.prefixTextStyle ?? _textStyle,
                    hintMaxLines: 1,
                    hintStyle:
                        widget.hintStyle ??
                        AppTypography.bodyMedium.copyWith(
                          color: widget.hintColor ?? context.contentTertiary,
                          fontSize: 14.normalizeFontSize(context),
                          height: 20.r / 14.normalizeFontSize(context),
                        ),
                    errorStyle: const TextStyle(
                      height: 0.01,
                      fontSize: 0,
                    ),
                    counterStyle: const TextStyle(
                      height: 0.01,
                      fontSize: 0,
                    ),
                    helperStyle: const TextStyle(
                      height: 0.01,
                      fontSize: 0,
                    ),
                    border: AppStyles.inputBorder(context.borderTertiary),
                    enabledBorder: AppStyles.inputBorder(context.borderTertiary),
                    focusedBorder: AppStyles.inputBorder(context.borderFocus, width: 1),
                    errorBorder: AppStyles.inputBorder(context.borderNegative, width: 1),
                    prefixIcon: widget.prefixIcon,
                    suffixIcon: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget.showClearButton) ...[
                          ValueListenableBuilder<TextEditingValue>(
                            valueListenable: _controller,
                            builder: (context, value, _) {
                              return Obx(
                                () {
                                  final showClear = _hasFocus.value && value.text.isNotEmpty && !widget.readOnly;

                                  if (showClear) {
                                    return GestureDetector(
                                      onTap: () {
                                        _controller.clear.call();
                                        _controller.value = TextEditingValue.empty;
                                        widget.controller?.clear.call();
                                        widget.controller?.value = TextEditingValue.empty;
                                        widget.onChanged?.call('');
                                      },
                                      child: SvgAssetUi(
                                        AppIcons.closeCircleIcon,
                                        height: 20,
                                        width: 20,
                                        color: context.contentTertiary,
                                      ),
                                    );
                                  }
                                  return const SizedBox.shrink();
                                },
                              );
                            },
                          ),
                        ],
                        if (widget.suffixIcon != null) ...[
                          const Gap(10),
                          widget.suffixIcon!,
                        ],
                        if (widget.showClearButton || widget.suffixIcon != null) ...[
                          Gap(widget.suffixIconGap),
                        ],
                      ],
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: widget.prefixIcon != null ? 0 : 12,
                      vertical: 14,
                    ).r,
                    constraints: BoxConstraints(
                      minHeight: widget.height,
                      maxHeight: widget.maxLines > 1 ? 128 : widget.height,
                    ).r,
                    prefixIconConstraints: const BoxConstraints(
                      maxHeight: 40,
                      minWidth: 16,
                    ).r,
                    suffixIconConstraints: const BoxConstraints(
                      maxHeight: 40,
                      minWidth: 16,
                    ).r,
                    hintText: widget.hintText,
                  ),
            ),
            AnimatedSize(
              duration: AppDurations.fast,
              curve: Curves.easeOut,
              alignment: Alignment.topCenter,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showHelperWidget) ...[
                    widget.helperWidget!.paddingOnly(
                      top: 8.r,
                    ),
                  ] else ...[
                    if (_hasError.value) ...[
                      const Gap(4),
                      TextUi.bodySmall(
                        _errorText.value,
                        color: context.contentNegative,
                      ),
                    ] else if (showHelperText) ...[
                      const Gap(4),
                      TextUi(
                        widget.helperText,
                        style:
                            widget.helperStyle ??
                            AppTypography.bodySmall.copyWith(
                              color: context.contentPrimary,
                            ),
                      ),
                    ],
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class TextFieldLabelUi extends StatelessWidget {
  const TextFieldLabelUi({
    super.key,
    this.enabled = true,
    this.isRequired = false,
    this.labelColor,
    this.labelTag,
    this.labelText,
  });

  final Color? labelColor;
  final Widget? labelTag;
  final String? labelText;
  final bool enabled;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: TextUi.rich(
            TextSpanUi(
              context,
              text: labelText ?? '',
              spanStyle: AppTypography.bodyMedium.copyWith(
                fontWeight: FontWeight.w500,
                color: labelColor ?? (enabled ? context.contentPrimary : context.contentDisabled),
              ),
              children: isRequired
                  ? [
                      TextSpanUi(
                        context,
                        text: '*',
                        spanStyle: AppTypography.bodyMedium.copyWith(
                          fontWeight: FontWeight.w500,
                          color: labelColor ?? (enabled ? context.contentPrimary : context.contentDisabled),
                        ),
                      ),
                    ]
                  : null,
            ),
            maxLines: 1,
          ),
        ),
        if (labelTag != null) ...[
          const Gap(8),
          labelTag!,
        ],
      ],
    );
  }
}
