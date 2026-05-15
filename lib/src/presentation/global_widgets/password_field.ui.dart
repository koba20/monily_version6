import 'package:flutter/material.dart';
import 'package:form_builder_validators/form_builder_validators.dart' show FormBuilderValidators;
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/utility/ui_helpers.utils.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class PasswordFieldUi extends StatefulWidget {
  const PasswordFieldUi({
    required this.controller,
    super.key,
    this.onChanged,
    this.validator,
    this.focusNode,
    this.nextFocus,
    this.onTap,
    this.autofocus = false,
    this.autovalidateMode,
    this.labelText,
    this.name,
    this.hintText,
    this.isFromLogin = false,
    this.usePasswordValidator = true,
    this.helperWidget,
    this.showHelperWidgetOnlyOnFocus = true,
    this.onEditingComplete,
    this.textInputAction,
  }) : assert(
         !usePasswordValidator || focusNode != null,
         'Focus Node is required when using password validator',
       );

  final TextEditingController controller;
  final ValueChanged<String?>? onChanged;
  final FormFieldValidator<String?>? validator;
  final AutovalidateMode? autovalidateMode;
  final FocusNode? focusNode;
  final FocusNode? nextFocus;
  final VoidCallback? onTap;
  final bool autofocus;
  final String? labelText;
  final String? name;
  final String? hintText;
  final Widget? helperWidget;
  final bool showHelperWidgetOnlyOnFocus;
  final bool isFromLogin;
  final bool usePasswordValidator;
  final TextInputAction? textInputAction;
  final VoidCallback? onEditingComplete;

  @override
  State<PasswordFieldUi> createState() => _PasswordFieldUiState();
}

class _PasswordFieldUiState extends State<PasswordFieldUi> {
  bool isTextObscured = true;

  @override
  Widget build(BuildContext context) {
    return TextFieldUi(
      name: widget.name,
      labelText: widget.labelText ?? 'Password',
      hintText: widget.hintText ?? 'Enter your password',
      manuallyUnfocusFieldOnTapOutside: widget.isFromLogin,
      helperWidget: widget.usePasswordValidator
          ? PasswordValidatorUi(
              name: widget.name,
              controller: widget.controller,
            )
          : widget.helperWidget,
      obscureText: isTextObscured,
      showHelperWidgetOnlyOnFocus: widget.showHelperWidgetOnlyOnFocus || !widget.usePasswordValidator,
      onEditingComplete: widget.onEditingComplete,
      keyboardType: isTextObscured ? TextInputType.text : TextInputType.visiblePassword,
      autofocus: widget.autofocus,
      textInputAction: widget.textInputAction,
      autovalidateMode: widget.autovalidateMode ?? AutovalidateMode.onUserInteraction,
      onChanged: widget.onChanged,
      controller: widget.controller,
      focusNode: widget.focusNode,
      nextFocus: widget.nextFocus,
      onTap: widget.onTap,
      autofillHints: widget.isFromLogin
          ? const [
              AutofillHints.password,
            ]
          : const [
              AutofillHints.newPassword,
            ],
      validator:
          widget.validator ??
          FormBuilderValidators.compose(
            [
              FormBuilderValidators.required(
                errorText: widget.isFromLogin ? 'Password is required' : '',
              ),
              if (!widget.isFromLogin && !widget.usePasswordValidator) ...[
                FormBuilderValidators.match(
                  passwordValidator,
                  errorText: passwordFormat,
                ),
              ],
            ],
          ),
      suffixIcon: GestureDetector(
        onTap: () {
          setState(() {
            isTextObscured = !isTextObscured;
          });
        },
        child: SvgAssetUi(
          isTextObscured ? AppIcons.view : AppIcons.viewOff,
          width: 20,
          height: 20,
          color: context.contentTertiary,
        ),
      ),
    );
  }
}
