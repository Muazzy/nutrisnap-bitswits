import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:getx_clean_architecture/core/theme/text_styling.dart';
import 'package:getx_clean_architecture/gen/assets.gen.dart';

/// Ad Banner Section Widget
/// Displays a promotional banner with premium upgrade call-to-action
class AdBannerSection extends StatelessWidget {
  const AdBannerSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Banner Image
        Container(
          height: 52.h,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Assets.images.bannerAd.image(
            fit: BoxFit.cover,
            width: double.infinity,
          ),
        ),

        10.h.verticalSpace,

        // Call to Action Text
        Center(
          child: Text(
            'Say GoodBye to Ads, Buy Premium',
            style: myTextStyle.font_12w400.copyWith(
              color: AppColors.grey73858F,
            ),
          ),
        ),
      ],
    );
  }
}
