import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:getx_clean_architecture/core/theme/text_styling.dart';
import 'package:getx_clean_architecture/common/utils/layout_constants.dart';
import 'package:getx_clean_architecture/features/home/presentation/widgets/recommendation_card.dart';
import 'package:getx_clean_architecture/features/home/domain/entites/recommendations_entity.dart';

/// Recommendations Section Widget
/// Displays a horizontal scrollable list of recommendation cards
class RecommendationsSection extends StatelessWidget {
  final List<RecommendationsEntity>? recommendations;
  final bool isLoading;

  const RecommendationsSection({
    super.key,
    this.recommendations,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header with "View All" action
        Padding(
          padding: LayoutConstants.onlyHorizontalPadding,
          child: _buildSectionHeader('Recommendation', 'View All'),
        ),
        16.h.verticalSpace,

        // Recommendations List
        _buildRecommendationsList(),
      ],
    );
  }

  /// Section header with title and action button
  Widget _buildSectionHeader(String title, String actionText) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: myTextStyle.font_16w700.copyWith(
            color: AppColors.textColor,
          ),
        ),
        GestureDetector(
          onTap: () {
            // TODO: Navigate to recommendations page
            Get.snackbar('Coming Soon', 'View All Recommendations');
          },
          child: Text(
            actionText,
            style: myTextStyle.font_14w500.copyWith(
              color: AppColors.green,
              fontSize: 13.sp,
            ),
          ),
        ),
      ],
    );
  }

  /// Recommendations list using API data
  Widget _buildRecommendationsList() {
    // If loading, show shimmer cards
    if (isLoading) {
      return SizedBox(
        height: 220.h,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 3, // Show 3 shimmer cards
          itemBuilder: (context, index) {
            return const RecommendationCard(
              title: '',
              duration: '',
              isLoading: true,
            );
          },
        ),
      );
    }

    // If no API data, show empty state
    if (recommendations?.isEmpty ?? true) {
      return _buildEmptyRecommendationsState();
    }

    return SizedBox(
      height: 240.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: recommendations!.length,
        padding: LayoutConstants.onlyHorizontalPadding,
        itemBuilder: (context, index) {
          final recommendation = recommendations![index];

          return RecommendationCard(
            imageUrl: recommendation.image, // API image URL
            title: recommendation.heading ?? 'No Title',
            duration:
                '${recommendation.durationInDays ?? 0} Days | ${recommendation.dietPlan ?? 'Daily'}',
            onTap: () => Get.snackbar(
              'Recommendation',
              recommendation.heading ?? 'Recommendation ${index + 1}',
            ),
          );
        },
      ),
    );
  }

  /// Empty state for recommendations when no API data
  Widget _buildEmptyRecommendationsState() {
    return SizedBox(
      height: 220.h,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.recommend_outlined,
              size: 48.w,
              color: AppColors.gray717171,
            ),
            8.h.verticalSpace,
            Text(
              'No recommendations available',
              style: myTextStyle.font_14w500.copyWith(
                color: AppColors.gray717171,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
