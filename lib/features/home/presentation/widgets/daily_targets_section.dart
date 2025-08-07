import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:getx_clean_architecture/core/theme/text_styling.dart';
import 'package:getx_clean_architecture/common/utils/layout_constants.dart';
import 'package:getx_clean_architecture/features/home/presentation/widgets/daily_target_card.dart';
import 'package:getx_clean_architecture/features/home/domain/entites/daily_targets_entity.dart';

/// Daily Targets Section Widget
/// Displays a grid of daily nutrition targets with loading states and empty states
class DailyTargetsSection extends StatelessWidget {
  final List<DailyTargetsEntity>? dailyTargets;
  final bool isLoading;

  const DailyTargetsSection({
    super.key,
    this.dailyTargets,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title
        Padding(
          padding: LayoutConstants.onlyHorizontalPadding,
          child: _buildSectionTitle('Daily Target'),
        ),
        16.h.verticalSpace,

        // Daily Targets Grid
        Padding(
          padding: LayoutConstants.onlyHorizontalPadding,
          child: _buildDailyTargetsGrid(),
        ),
      ],
    );
  }

  /// Section title with consistent styling
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: myTextStyle.font_16w700.copyWith(
        color: AppColors.textColor,
      ),
    );
  }

  /// Daily targets grid using GridView.builder with API data
  Widget _buildDailyTargetsGrid() {
    // If loading, show shimmer cards
    if (isLoading) {
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12.h,
          crossAxisSpacing: 12.w,
          mainAxisExtent: 80.h,
        ),
        itemCount: 4, // Show 4 shimmer cards
        itemBuilder: (context, index) {
          return const DailyTargetCard(
            title: '',
            currentValue: '',
            targetValue: '',
            valueColor: AppColors.primaryColor,
            isLoading: true,
          );
        },
      );
    }

    // If no API data, show empty state
    if (dailyTargets?.isEmpty ?? true) {
      return _buildEmptyTargetsState();
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12.h,
        crossAxisSpacing: 12.w,
        mainAxisExtent: 80.h,
      ),
      itemCount: dailyTargets!.length,
      itemBuilder: (context, index) {
        final target = dailyTargets![index];

        // Map different target types to appropriate colors
        Color getTargetColor(String? name) {
          switch (name?.toLowerCase()) {
            case 'carbs':
              return AppColors.yellowFBAC00;
            case 'protein':
            case 'protien': // Handle typo in current hardcoded data
              return AppColors.orangeEA6230;
            case 'fat':
              return AppColors.green;
            case 'calories':
              return AppColors.blue47C1EE;
            default:
              return AppColors.primaryColor;
          }
        }

        return DailyTargetCard(
          title: target.name ?? 'Unknown',
          currentValue: target.achievedTarget?.toStringAsFixed(0) ?? '0',
          targetValue: target.totalTarget?.toString() ?? '0',
          valueColor: getTargetColor(target.name),
        );
      },
    );
  }

  /// Empty state for daily targets when no API data
  Widget _buildEmptyTargetsState() {
    return Container(
      height: 200.h,
      decoration: BoxDecoration(
        color: AppColors.grayF5F5F5,
        borderRadius: LayoutConstants.defaultBorderRadius,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.track_changes,
              size: 48.w,
              color: AppColors.gray717171,
            ),
            8.h.verticalSpace,
            Text(
              'No daily targets available',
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
