import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:getx_clean_architecture/core/theme/text_styling.dart';
import 'package:getx_clean_architecture/common/utils/layout_constants.dart';
import 'package:getx_clean_architecture/features/home/presentation/widgets/category_card.dart';
import 'package:getx_clean_architecture/features/home/domain/entites/categories_entity.dart';

/// Discover Section Widget
/// Displays a grid of category cards for different nutrition and health topics
class DiscoverSection extends StatelessWidget {
  final List<CategoriesEntity>? categories;
  final bool isLoading;

  const DiscoverSection({
    super.key,
    this.categories,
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
          child: _buildSectionTitle('Discover'),
        ),
        24.h.verticalSpace,

        // Categories Grid
        Padding(
          padding: LayoutConstants.onlyHorizontalPadding,
          child: _buildDiscoverGrid(),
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

  /// Discover categories grid using API data with GridView.builder
  Widget _buildDiscoverGrid() {
    // If loading, show shimmer cards
    if (isLoading) {
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10.w,
          mainAxisSpacing: 10.h,
          childAspectRatio: 0.8,
        ),
        itemCount: 4, // Show 4 shimmer cards
        itemBuilder: (context, index) {
          return const CategoryCard(
            title: '',
            subtitle: '',
            backgroundColor: AppColors.primaryColor,
            isLoading: true,
          );
        },
      );
    }

    // If no API data, show empty state
    if (categories?.isEmpty ?? true) {
      return _buildEmptyCategoriesState();
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10.w,
        mainAxisSpacing: 10.h,
        childAspectRatio: 0.8,
      ),
      itemCount: categories!.length,
      itemBuilder: (context, index) {
        final category = categories![index];

        // Map different categories to appropriate colors
        Color getCategoryColor(String? name, int index) {
          switch (name?.toLowerCase()) {
            case 'recipe':
              return AppColors.lightGreen;
            case 'nutritionist':
              return AppColors.yellowFBAC00;
            case 'blogs':
              return AppColors.orangeEA6230;
            case 'favorite':
            case 'favourite':
              return AppColors.pinkF14F76;
            default:
              // Cycle through colors if category name doesn't match
              final colors = [
                AppColors.lightGreen,
                AppColors.yellowFBAC00,
                AppColors.orangeEA6230,
                AppColors.pinkF14F76,
              ];
              return colors[index % colors.length];
          }
        }

        return CategoryCard(
          title: category.name ?? 'Unknown Category',
          subtitle: category.description ?? 'No description available',
          backgroundColor: getCategoryColor(category.name, index),
          onTap: () {
            // TODO: Navigate to category detail page
          },
          imageUrl: category.image,
        );
      },
    );
  }

  /// Empty state for categories when no API data
  Widget _buildEmptyCategoriesState() {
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
              Icons.category_outlined,
              size: 48.w,
              color: AppColors.gray717171,
            ),
            8.h.verticalSpace,
            Text(
              'No categories available',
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
