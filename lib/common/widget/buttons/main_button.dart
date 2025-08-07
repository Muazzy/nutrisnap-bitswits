import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:getx_clean_architecture/core/theme/text_styling.dart';

class MainButton extends StatelessWidget {
  final String buttonText;
  final Color buttonFontColor;
  final VoidCallback? onPressed;
  final bool fullWidth;
  final bool isLoading;
  final double? height;
  final double? width;
  final EdgeInsets? padding;
  final double? fontSize;
  final BorderRadius? borderRadius;
  final Color? buttonColor;
  final double defaultRadiusValue;
  const MainButton({
    super.key,
    required this.buttonText,
    this.buttonFontColor = Colors.white,
    this.onPressed,
    this.fullWidth = true,
    this.isLoading = false,
    this.height,
    this.width,
    this.padding,
    this.fontSize,
    this.borderRadius,
    this.buttonColor,
    this.defaultRadiusValue = 89,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 50.h,
      width: fullWidth ? double.infinity : width,
      decoration: BoxDecoration(
        color: buttonColor ?? AppColors.primaryColor,
        borderRadius:
            borderRadius ?? BorderRadius.circular(defaultRadiusValue.r),
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ButtonStyle(
          elevation: WidgetStatePropertyAll(3),
          backgroundColor: WidgetStatePropertyAll(Colors.transparent),
          shadowColor: WidgetStatePropertyAll(Colors.transparent),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius:
                  borderRadius ?? BorderRadius.circular(defaultRadiusValue.r),
            ),
          ),
          padding: WidgetStatePropertyAll(
            padding ?? EdgeInsets.symmetric(vertical: 10.h, horizontal: 24.w),
          ),
          visualDensity: VisualDensity.compact,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: isLoading
            ? Padding(
                padding: const EdgeInsets.all(4.0),
                child: Transform.scale(
                  scale: 0.6,
                  child: CircularProgressIndicator(
                    color: buttonFontColor,
                  ),
                ),
              )
            : Text(
                buttonText,
                style: myTextStyle.font_14w600.copyWith(
                  fontSize: fontSize ?? 14.sp,
                  color: buttonFontColor,
                ),
              ),
      ),
    );
  }
}
