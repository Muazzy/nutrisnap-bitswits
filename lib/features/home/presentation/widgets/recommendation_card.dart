import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:getx_clean_architecture/gen/assets.gen.dart';
import 'package:shimmer/shimmer.dart';
import 'package:getx_clean_architecture/common/widget/app_network_image.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:getx_clean_architecture/core/theme/text_styling.dart';
import 'package:getx_clean_architecture/common/utils/layout_constants.dart';

class RecommendationCard extends StatelessWidget {
  final String? imageUrl;
  final String title;
  final String duration;
  final VoidCallback? onTap;
  final bool isLoading;

  const RecommendationCard({
    super.key,
    this.imageUrl,
    required this.title,
    required this.duration,
    this.onTap,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // width: 280.w,
      width: MediaQuery.of(context).size.width -
          LayoutConstants.horizontalPaddingValue * 2,
      margin: EdgeInsets.only(right: 16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(
          width: 0.5,
          color: AppColors.grayF5F5F5,
        ),
        borderRadius: LayoutConstants.defaultBorderRadius,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: isLoading ? _buildShimmerContent() : _buildActualContent(),
    );
  }

  Widget _buildActualContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image section
        ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(LayoutConstants.defaultRadiusValue.r),
            topRight: Radius.circular(LayoutConstants.defaultRadiusValue.r),
          ),
          child: SizedBox(
            height: 160.h,
            width: double.infinity,
            child: AppNetworkImage(
              url: imageUrl,
              fit: BoxFit.cover,
              placeHolderRadius: 0,
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: myTextStyle.font_16w600.copyWith(
                          fontSize: 15.sp,
                        ),
                      ),
                      4.h.verticalSpace,
                      Text(
                        duration,
                        style: myTextStyle.font_12w400.copyWith(
                          color: AppColors.grayA7A9AC,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 40.h,
                  width: 40.h,
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Assets.svg.bookmarkIcon.svg(),
                  ),
                )
              ],
            ),
          ),
        )

        // Content section
        // Column(
        //   crossAxisAlignment: CrossAxisAlignment.start,
        //   children: [
        //     Text(
        //       title,
        //       style: myTextStyle.font_16w600.copyWith(
        //         color: AppColors.textColor,
        //       ),
        //       maxLines: 2,
        //       overflow: TextOverflow.ellipsis,
        //     ),
        //     8.h.verticalSpace,
        //     Row(
        //       children: [
        //         Text(
        //           duration,
        //           style: myTextStyle.font_12w400.copyWith(
        //             color: AppColors.gray717171,
        //           ),
        //         ),
        //         const Spacer(),
        //         Container(
        //           padding: EdgeInsets.all(8.w),
        //           decoration: BoxDecoration(
        //             color: AppColors.green.withOpacity(0.1),
        //             borderRadius: BorderRadius.circular(6.r),
        //           ),
        //           child: Icon(
        //             Icons.bookmark_border,
        //             size: 16.w,
        //             color: AppColors.green,
        //           ),
        //         ),
        //       ],
        //     ),
        //   ],
        // ),
      ],
    );
  }

  Widget _buildShimmerContent() {
    return Shimmer.fromColors(
      baseColor: AppColors.grayF5F5F5,
      highlightColor: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Shimmer image section
          Container(
            height: 120.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(LayoutConstants.defaultRadiusValue.r),
                topRight: Radius.circular(LayoutConstants.defaultRadiusValue.r),
              ),
            ),
          ),

          // Shimmer content section
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title shimmer
                Container(
                  width: 180.w,
                  height: 16.h,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                4.h.verticalSpace,
                Container(
                  width: 120.w,
                  height: 16.h,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                8.h.verticalSpace,
                // Duration and bookmark shimmer
                Row(
                  children: [
                    Container(
                      width: 80.w,
                      height: 12.h,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      width: 32.w,
                      height: 32.w,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
