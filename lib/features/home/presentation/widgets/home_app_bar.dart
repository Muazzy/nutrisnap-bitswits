import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:getx_clean_architecture/gen/assets.gen.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onNotificationTap;
  final VoidCallback? onMessageTap;
  final VoidCallback? onLogoutTap;

  const HomeAppBar({
    super.key,
    this.onNotificationTap,
    this.onMessageTap,
    this.onLogoutTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.lightGreyE4EFF4,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      title: Assets.images.appLogo.image(
        height: 36.h,
      ),
      actions: [
        IconButton(
          onPressed: onLogoutTap,
          icon: Assets.svg.logoutIcon.svg(
            width: 20.w,
            height: 20.w,
          ),
        ),
        IconButton(
          onPressed: onMessageTap,
          icon: Assets.svg.messageIcon.svg(
            width: 20.w,
            height: 20.w,
          ),
        ),
        IconButton(
          onPressed: onNotificationTap,
          icon: Assets.svg.notificationIcon.svg(
            width: 20.w,
            height: 20.w,
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 10);
}
