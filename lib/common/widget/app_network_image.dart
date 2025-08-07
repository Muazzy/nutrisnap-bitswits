import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:getx_clean_architecture/common/widget/default_shimmer.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:getx_clean_architecture/gen/assets.gen.dart';

class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    required this.url,
    super.key,
    this.color,
    this.heightAndWidth,
    this.fit = BoxFit.contain,
    this.errorIcon = Icons.image_not_supported,
    this.placeHolderSize = 50,
    this.placeHolderRadius = 0,
  });

  final Color? color;
  final double? heightAndWidth;
  final String? url;
  final BoxFit fit;
  final IconData errorIcon;
  final double placeHolderSize;
  final double placeHolderRadius;

  @override
  Widget build(BuildContext context) {
    if (url == null || url!.isEmpty) {
      return Container(
        width: heightAndWidth ?? placeHolderSize,
        height: heightAndWidth ?? placeHolderSize,
        decoration: BoxDecoration(
          color: AppColors.lightGrey,
          borderRadius: BorderRadius.circular(placeHolderRadius),
        ),
        child: Image.asset(
          Assets.images.imagePlaceholder.path,
          color: AppColors.grey,
        ),
      );
    }

    return CachedNetworkImage(
      imageUrl: url!,
      fit: fit,
      color: color,
      width: heightAndWidth,
      height: heightAndWidth,
      progressIndicatorBuilder: (context, url, progress) {
        return DefaultShimmer(
          heightAndWidth: heightAndWidth ?? placeHolderSize,
          radius: placeHolderRadius,
        );
      },
      errorWidget: (context, url, error) => Container(
        width: heightAndWidth ?? placeHolderSize,
        height: heightAndWidth ?? placeHolderSize,
        decoration: BoxDecoration(
          color: AppColors.secondary,
          borderRadius: BorderRadius.circular(placeHolderRadius),
        ),
        child: Icon(
          errorIcon,
          color: AppColors.white,
          size: heightAndWidth != null
              ? heightAndWidth! * 0.5
              : placeHolderSize * 0.5,
        ),
      ),
    );
  }
}
