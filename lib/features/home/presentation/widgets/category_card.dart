import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:getx_clean_architecture/common/widget/app_network_image.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:getx_clean_architecture/core/theme/text_styling.dart';

class CategoryCard extends StatelessWidget {
  final String? imageUrl;
  final String title;
  final String subtitle;
  final Color backgroundColor;
  final VoidCallback? onTap;
  final bool isLoading;

  const CategoryCard({
    super.key,
    this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.backgroundColor,
    this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: isLoading ? _buildShimmerContent() : _buildActualContent(),
    );
  }

  Widget _buildActualContent() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(
          width: 0.5,
          color: AppColors.grayF5F5F5,
        ),
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 94.w,
            height: 94.w,
            decoration: BoxDecoration(
              color: backgroundColor,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: imageUrl != null
                  ? AppNetworkImage(
                      url: imageUrl,
                      heightAndWidth: 50.w,
                      fit: BoxFit.contain,
                      placeHolderRadius: 20.r,
                    )
                  : Icon(
                      Icons.category,
                      size: 40.w,
                      color: AppColors.white,
                    ),
            ),
          ),
          12.h.verticalSpace,
          Text(
            title,
            style: myTextStyle.font_16w600.copyWith(),
            textAlign: TextAlign.center,
          ),
          4.h.verticalSpace,
          Text(
            subtitle,
            style: myTextStyle.font_12w400.copyWith(
              color: AppColors.gray717171,
              fontSize: 11.sp,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildShimmerContent() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(
          width: 0.5,
          color: AppColors.grayF5F5F5,
        ),
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Shimmer.fromColors(
        baseColor: AppColors.grayF5F5F5,
        highlightColor: AppColors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Shimmer circle
            Container(
              width: 80.w,
              height: 80.w,
              decoration: const BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
              ),
            ),
            12.h.verticalSpace,
            // Shimmer title
            Container(
              width: 60.w,
              height: 14.h,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(7.r),
              ),
            ),
            4.h.verticalSpace,
            // Shimmer subtitle
            Container(
              width: 80.w,
              height: 12.h,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(6.r),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
