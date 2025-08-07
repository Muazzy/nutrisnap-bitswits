import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter/services.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:getx_clean_architecture/core/theme/text_styling.dart';

class CustomFormField extends StatelessWidget {
  const CustomFormField({
    super.key,
    required this.labelText,
    this.isPassword = false,
    this.validatorFunction,
    required this.controller,
    // required this.textColor,
    this.textFieldBgColor,
    this.isLabelCenter = false,
    this.readOnly = false,
    this.showLabel = false,
    this.borderRadius,
    this.textInputType,
    this.textInputAction,
    this.onFieldSubmitted,
    this.suffixWidget,
    this.prefixWidget,
    this.maxLength,
    this.textInputFormatters,
    this.togglePasswordVisibility,
    this.isFilled = true,
    this.obscureText = false,
    this.onChanged,
    this.prefixIconData,
    this.onTap,
    this.isDisabled,
    this.hintText,
    this.isMultiline = false,
  });

  final String labelText;
  final bool isPassword;
  final bool obscureText;
  final String? Function(String?)? validatorFunction;
  final TextEditingController controller;
  // final Color textColor;
  final Color? textFieldBgColor;
  final bool isLabelCenter;
  final bool readOnly;
  final bool showLabel;
  final Widget? suffixWidget;
  final Widget? prefixWidget;
  final int? maxLength;
  final List<TextInputFormatter>? textInputFormatters;
  final BorderRadius? borderRadius;
  final TextInputType? textInputType;
  final TextInputAction? textInputAction;
  final void Function(String)? onFieldSubmitted;
  final bool isFilled;
  final VoidCallback? togglePasswordVisibility;
  final void Function(String)? onChanged;
  final IconData? prefixIconData;
  final VoidCallback? onTap;
  final bool? isDisabled;
  final String? hintText;
  final bool isMultiline;

  @override
  Widget build(BuildContext context) {
    final bool isActuallyDisabled = isDisabled != null ? isDisabled! : readOnly;
    return TextFormField(
      expands: isMultiline,
      textAlignVertical: isMultiline ? TextAlignVertical.top : null,
      maxLines: isMultiline ? null : 1,
      textAlign: TextAlign.start,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      textInputAction: textInputAction ?? TextInputAction.next,
      keyboardType: textInputType,
      readOnly: readOnly,
      enabled: isDisabled != null ? !isDisabled! : !readOnly,
      onTap: onTap,
      controller: controller,
      obscureText: obscureText,
      validator: validatorFunction,
      style: isActuallyDisabled
          ? myTextStyle.font_14w400.copyWith(
              color: AppColors.grey,
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            )
          : myTextStyle.font_14w400.copyWith(
              fontSize: 14.sp,
              fontWeight: FontWeight.w400,
            ),
      cursorColor: AppColors.primaryColor.withOpacity(0.5),
      maxLength: maxLength,
      inputFormatters: textInputFormatters,
      onFieldSubmitted: onFieldSubmitted,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelStyle: myTextStyle.font_14w400.copyWith(
          fontWeight: FontWeight.w400,
        ),
        hintText: hintText,
        hintStyle: myTextStyle.font_14w400.copyWith(
          fontWeight: FontWeight.w400,
        ),
        counterText: '',
        prefixIcon: prefixWidget != null
            ? Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: prefixWidget,
              )
            : prefixIconData != null
                ? Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: Icon(prefixIconData),
                  )
                : isMultiline
                    ? const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10,
                        ),
                      )
                    : null,
        prefixIconColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.focused)
              ? AppColors.primaryColor
              : AppColors.grey73858F.withOpacity(1),
        ),
        suffixIconColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.focused)
              ? AppColors.primaryColor
              : AppColors.grey73858F.withOpacity(1),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        filled: isFilled,
        fillColor: textFieldBgColor ?? AppColors.greyF1f3f4.withOpacity(0.5),
        suffixIcon: isPassword
            ? GestureDetector(
                onTap: togglePasswordVisibility,
                child: SizedBox(
                  height: 24,
                  width: 24,
                  child: Icon(
                    obscureText ? Icons.visibility : Icons.visibility_off,
                    size: 18,
                  ),
                ),
              )
            : suffixWidget,
        contentPadding: isMultiline
            ? const EdgeInsets.symmetric(horizontal: 12, vertical: 6)
            : const EdgeInsets.only(left: 12, right: 12),
        floatingLabelStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: AppColors.black.withOpacity(0.5),
            ),
        floatingLabelBehavior: !showLabel ? FloatingLabelBehavior.never : null,
        alignLabelWithHint: isMultiline,
        label: isLabelCenter
            ? Center(
                child: Text(
                  labelText,
                  style: myTextStyle.font_13w600.copyWith(
                    color: AppColors.grey73858F,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              )
            : Text(
                labelText,
                style: myTextStyle.font_13w600.copyWith(
                  color: AppColors.grey73858F,
                  fontWeight: FontWeight.w400,
                ),
              ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: borderRadius ??
              const BorderRadius.all(
                Radius.circular(8),
              ),
        ),
        disabledBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: borderRadius ??
              const BorderRadius.all(
                Radius.circular(8),
              ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: borderRadius ??
              const BorderRadius.all(
                Radius.circular(8),
              ),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: borderRadius ??
              const BorderRadius.all(
                Radius.circular(8),
              ),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: borderRadius ??
              const BorderRadius.all(
                Radius.circular(8),
              ),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: borderRadius ??
              const BorderRadius.all(
                Radius.circular(8),
              ),
        ),
      ),
    );
  }
}
