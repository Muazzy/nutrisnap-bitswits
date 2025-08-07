import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LayoutConstants {
  LayoutConstants._();

  static const double horizontalPaddingValue = 24.0;
  static const double verticalPaddingValue = 12.0;
  static const double defaultRadiusValue = 12.0;
  static const double mediumRadiusValue = 6.0;

  static final EdgeInsetsDirectional defaultPadding =
      EdgeInsetsDirectional.symmetric(
    horizontal: horizontalPaddingValue.w,
    vertical: verticalPaddingValue.h,
  );

  static final EdgeInsetsDirectional onlyHorizontalPadding =
      EdgeInsetsDirectional.symmetric(
    horizontal: horizontalPaddingValue.w,
  );

  static final EdgeInsetsDirectional onlyVerticalPadding =
      EdgeInsetsDirectional.symmetric(
    vertical: verticalPaddingValue.h,
  );

  static final BorderRadius defaultBorderRadius =
      BorderRadius.circular(defaultRadiusValue.r);

  static final BorderRadius mediumBorderRadius =
      BorderRadius.circular(mediumRadiusValue.r);
}
