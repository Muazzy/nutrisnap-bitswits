import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:getx_clean_architecture/core/theme/text_styling.dart';
import 'package:getx_clean_architecture/common/widget/buttons/main_button.dart';
import 'package:getx_clean_architecture/features/auth/presentation/controllers/auth_controller.dart';
import 'package:getx_clean_architecture/di.dart';

class LogoutDialog extends StatelessWidget {
  const LogoutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = getIt<AuthController>();

    return AlertDialog(
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      contentPadding: EdgeInsets.all(24.w),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Logout Icon
          Container(
            width: 64.w,
            height: 64.w,
            decoration: BoxDecoration(
              color: AppColors.redF14336.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.logout_rounded,
              size: 32.w,
              color: AppColors.redF14336,
            ),
          ),

          20.h.verticalSpace,

          // Title
          Text(
            'Logout',
            style: myTextStyle.font_18w700.copyWith(
              color: AppColors.textColor,
            ),
          ),

          12.h.verticalSpace,

          // Message
          Text(
            'Are you sure you want to logout from your account?',
            textAlign: TextAlign.center,
            style: myTextStyle.font_14w400.copyWith(
              color: AppColors.grey73858F,
              height: 1.4,
            ),
          ),

          32.h.verticalSpace,

          // Buttons
          Row(
            children: [
              // Cancel Button
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Get.back(),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(
                      color: AppColors.greyCBCBCB,
                      width: 1.5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(89),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 14.h),
                  ),
                  child: Text(
                    'Cancel',
                    style: myTextStyle.font_14w600.copyWith(
                      color: AppColors.grey73858F,
                    ),
                  ),
                ),
              ),

              16.w.horizontalSpace,

              // Logout Button
              Expanded(
                child: Obx(() => MainButton(
                      buttonText: 'Logout',
                      buttonColor: AppColors.redF14336,
                      isLoading: authController.isLoading.value,
                      onPressed: () {
                        Get.back(); // Close dialog first
                        authController.logout();
                      },
                      height: 48.h,
                    )),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Function to show the logout dialog
Future<void> showLogoutDialog() {
  return Get.dialog(
    const LogoutDialog(),
    barrierDismissible: true,
  );
}
