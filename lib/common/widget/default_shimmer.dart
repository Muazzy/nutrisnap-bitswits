import 'package:flutter/material.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:shimmer/shimmer.dart';

class DefaultShimmer extends StatelessWidget {
  const DefaultShimmer({
    super.key,
    this.baseColor = AppColors.grey,
    this.highlightColor = AppColors.lightGrey,
    this.heightAndWidth = 50,
    this.radius = 0,
    this.shape,
    this.height,
    this.width,
  });
  final Color baseColor;
  final Color highlightColor;
  final double heightAndWidth;
  final double radius;
  final BoxShape? shape;

  //for custom height and width in some cases
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: Container(
        width: width ?? heightAndWidth,
        height: height ?? heightAndWidth,
        decoration: BoxDecoration(
          color: baseColor,
          borderRadius: shape != null ? null : BorderRadius.circular(radius),
          shape: shape ?? BoxShape.rectangle,
        ),
      ),
    );
  }
}
