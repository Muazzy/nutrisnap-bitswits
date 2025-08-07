import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:getx_clean_architecture/core/theme/text_styling.dart';
import 'package:getx_clean_architecture/features/home/domain/entites/graphs_entity.dart';
import 'package:getx_clean_architecture/features/home/presentation/widgets/digestion_chart.dart';

/// Comprehensive charts section with PageView containing multiple chart types
/// Features a modern Apple-style design with smooth animations and interactions
class ChartsSection extends StatefulWidget {
  final GraphsEntity? graphsData;
  final bool isLoading;

  const ChartsSection({
    super.key,
    this.graphsData,
    this.isLoading = false,
  });

  @override
  State<ChartsSection> createState() => _ChartsSectionState();
}

class _ChartsSectionState extends State<ChartsSection>
    with TickerProviderStateMixin {
  late PageController _pageController;

  final RxInt _currentPageIndex = 0.obs;
  final RxString _selectedPeriod = 'Weekly'.obs;

  // Available chart types and periods
  final List<String> _chartTypes = [
    'Digestion',
    'Food Intake',
    'Water',
    'Micronutrients'
  ];
  final List<String> _periods = ['Daily', 'Weekly', 'Monthly'];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.08),
            blurRadius: 20.r,
            offset: Offset(0, 4.h),
            spreadRadius: 0,
          ),
        ],
      ),
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with title and period selector
          _buildHeader(),

          24.h.verticalSpace,

          // Chart content area
          SizedBox(
            height: 280.h,
            child: widget.isLoading
                ? _buildLoadingState()
                : _buildChartsPageView(),
          ),

          20.h.verticalSpace,

          // Page indicators
          _buildPageIndicators(),
        ],
      ),
    );
  }

  /// Modern header with title and animated dropdown selector
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Dynamic chart title based on current page
        Obx(() => AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) {
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0.3, 0),
                    end: Offset.zero,
                  ).animate(animation),
                  child: FadeTransition(opacity: animation, child: child),
                );
              },
              child: Text(
                _chartTypes[_currentPageIndex.value],
                key: ValueKey(_currentPageIndex.value),
                style: myTextStyle.font_18w700.copyWith(
                  color: AppColors.textColor,
                ),
              ),
            )),

        // Animated period selector dropdown

        SizedBox(
          height: 50.h,
          child: _buildPeriodSelector(),
        ),
      ],
    );
  }

  /// Sleek Apple-style dropdown selector with smooth animations
  Widget _buildPeriodSelector() {
    return Obx(() => Container(
          decoration: BoxDecoration(
            color: AppColors.lightGreyf7f7f7,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: Colors.transparent,
              width: 1.5.w,
            ),
          ),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 5.h),
          child: DropdownButton<String>(
            value: _selectedPeriod.value,
            onChanged: (String? newValue) {
              if (newValue != null) {
                _selectedPeriod.value = newValue;
                setState(() {});
              }
            },
            underline: const SizedBox.shrink(), // Remove default underline
            icon: Icon(
              Icons.keyboard_arrow_down,
              size: 20.w,
              color: AppColors.gray717171,
            ),
            style: myTextStyle.font_14w600.copyWith(
              color: AppColors.textColor,
            ),
            dropdownColor: AppColors.white,
            borderRadius: BorderRadius.circular(12.r),
            elevation: 8,
            menuMaxHeight: 200.h,
            items: _periods.map<DropdownMenuItem<String>>((String period) {
              return DropdownMenuItem<String>(
                value: period,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: Text(
                    period,
                    style: myTextStyle.font_14w500.copyWith(
                      color: AppColors.textColor,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ));
  }

  /// PageView containing different chart types
  Widget _buildChartsPageView() {
    return PageView(
      controller: _pageController,
      onPageChanged: (index) => _currentPageIndex.value = index,
      children: [
        // Digestion Chart Page
        _buildChartPage(
          child: DigestionChart(
            digestionData: widget.graphsData?.digestionChart,
            isLoading: widget.isLoading,
            selectedPeriod: _selectedPeriod.value,
          ),
        ),

        // Food Intake Chart Page (Placeholder for now)
        _buildChartPage(
          child: _buildPlaceholderChart(
            'Food Intake Chart',
            Icons.pie_chart_outline,
            'Shows daily meal distribution',
          ),
        ),

        // Water Intake Chart Page (Placeholder for now)
        _buildChartPage(
          child: _buildPlaceholderChart(
            'Water Intake',
            Icons.local_drink_outlined,
            'Track your hydration levels',
          ),
        ),

        // Micronutrients Chart Page (Placeholder for now)
        _buildChartPage(
          child: _buildPlaceholderChart(
            'Micronutrients',
            Icons.bar_chart_outlined,
            'Monitor vitamin and mineral intake',
          ),
        ),
      ],
    );
  }

  /// Individual chart page wrapper with consistent styling
  Widget _buildChartPage({required Widget child}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: child,
    );
  }

  /// Placeholder for charts that haven't been implemented yet
  Widget _buildPlaceholderChart(String title, IconData icon, String subtitle) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lightGreyf7f7f7,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64.w,
              height: 64.w,
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 32.w,
                color: AppColors.primaryColor,
              ),
            ),
            16.h.verticalSpace,
            Text(
              title,
              style: myTextStyle.font_16w600.copyWith(
                color: AppColors.textColor,
              ),
            ),
            8.h.verticalSpace,
            Text(
              subtitle,
              style: myTextStyle.font_12w400.copyWith(
                color: AppColors.gray717171,
              ),
              textAlign: TextAlign.center,
            ),
            16.h.verticalSpace,
            Text(
              'Coming Soon',
              style: myTextStyle.font_12w500.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Modern page indicators with smooth animations
  Widget _buildPageIndicators() {
    return Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: _chartTypes.asMap().entries.map((entry) {
            final index = entry.key;
            final isActive = index == _currentPageIndex.value;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              width: isActive ? 24.w : 8.w,
              height: 8.h,
              decoration: BoxDecoration(
                color: isActive
                    ? AppColors.primaryColor
                    : AppColors.gray717171.withOpacity(0.3),
                borderRadius: BorderRadius.circular(4.r),
              ),
            );
          }).toList(),
        ));
  }

  /// Loading state with elegant shimmer effect
  Widget _buildLoadingState() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lightGreyf7f7f7,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 40.w,
              height: 40.w,
              child: CircularProgressIndicator(
                color: AppColors.primaryColor,
                strokeWidth: 3.w,
              ),
            ),
            16.h.verticalSpace,
            Text(
              'Loading charts...',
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
