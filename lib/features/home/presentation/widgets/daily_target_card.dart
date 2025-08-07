import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:getx_clean_architecture/core/theme/text_styling.dart';

class DailyTargetCard extends StatelessWidget {
  final String title;
  final String currentValue;
  final String targetValue;
  final Color valueColor;
  final bool isLoading;

  const DailyTargetCard({
    super.key,
    required this.title,
    required this.currentValue,
    required this.targetValue,
    required this.valueColor,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 14.w,
        vertical: 6.h,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: AppColors.grayA7A9AC.withOpacity(0.2),
        ),
      ),
      child: isLoading ? _buildShimmerContent() : _buildActualContent(),
    );
  }

  Widget _buildActualContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title.capitalize ?? '',
          style: myTextStyle.font_12w700,
        ),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: currentValue,
                style: myTextStyle.font_22w700.copyWith(
                  color: valueColor,
                  fontSize: 27.sp,
                ),
              ),
              TextSpan(
                text: '/$targetValue',
                style: myTextStyle.font_16w400.copyWith(
                  color: AppColors.grey73858F,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildShimmerContent() {
    return Shimmer.fromColors(
      baseColor: AppColors.grayF5F5F5,
      highlightColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 60.w,
            height: 12.h,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(6.r),
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                width: 40.w,
                height: 24.h,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(6.r),
                ),
              ),
              4.w.horizontalSpace,
              Container(
                width: 30.w,
                height: 16.h,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(6.r),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
