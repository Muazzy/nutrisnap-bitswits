import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:getx_clean_architecture/common/utils/layout_constants.dart';
import 'package:getx_clean_architecture/features/home/presentation/widgets/home_app_bar.dart';
import 'package:getx_clean_architecture/features/home/presentation/widgets/daily_targets_section.dart';
import 'package:getx_clean_architecture/features/home/presentation/widgets/charts_section.dart';
import 'package:getx_clean_architecture/features/home/presentation/widgets/ad_banner_section.dart';
import 'package:getx_clean_architecture/features/home/presentation/widgets/recommendations_section.dart';
import 'package:getx_clean_architecture/features/home/presentation/widgets/discover_section.dart';
import 'package:getx_clean_architecture/features/home/presentation/widgets/error_state_widget.dart';
import 'package:getx_clean_architecture/features/home/presentation/controllers/home_controller.dart';
import 'package:getx_clean_architecture/common/dialog/logout_dialog.dart';
import 'package:getx_clean_architecture/di.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Initialize the HomeController using dependency injection
  final HomeController homeController = Get.put(getIt<HomeController>());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGreyE4EFF4,
      appBar: HomeAppBar(
        onNotificationTap: () {
          // TODO: Navigate to notifications
        },
        onMessageTap: () {
          // TODO: Navigate to messages
        },
        onLogoutTap: () => showLogoutDialog(),
      ),
      body: Obx(() {
        // Show error state if no data is available and not loading
        if (homeController.homeData.value == null &&
            !homeController.isLoading.value) {
          return ErrorStateWidget(
            onRetry: () => homeController.fetchHomeData(),
          );
        }

        // Always show main content with loading states for each section
        return _buildMainContent();
      }),
    );
  }

  /// Main content widget when data is successfully loaded
  Widget _buildMainContent() {
    return SingleChildScrollView(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.lightGreyf7f7f7,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20.r),
            topRight: Radius.circular(20.r),
          ),
        ),
        padding: LayoutConstants.onlyVerticalPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            20.h.verticalSpace,

            // Daily Target Section
            DailyTargetsSection(
              dailyTargets: homeController.homeData.value?.dailyTargets,
              isLoading: homeController.isLoading.value,
            ),

            32.h.verticalSpace,

            // Today Section (Interactive Charts)
            Padding(
              padding: LayoutConstants.onlyHorizontalPadding,
              child: _buildSectionTitle('Today'),
            ),
            16.h.verticalSpace,
            Padding(
              padding: LayoutConstants.onlyHorizontalPadding,
              child: ChartsSection(
                graphsData: homeController.homeData.value?.graphs,
                isLoading: homeController.isLoading.value,
              ),
            ),

            32.h.verticalSpace,

            const AdBannerSection(),

            32.h.verticalSpace,

            // Recommendation Section
            RecommendationsSection(
              recommendations: homeController.homeData.value?.recommendations,
              isLoading: homeController.isLoading.value,
            ),

            32.h.verticalSpace,

            // Discover Section
            DiscoverSection(
              categories: homeController.homeData.value?.categories,
              isLoading: homeController.isLoading.value,
            ),

            32.h.verticalSpace,
          ],
        ),
      ),
    );
  }

  /// Section title with consistent styling
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w700,
        color: AppColors.textColor,
      ),
    );
  }
}
