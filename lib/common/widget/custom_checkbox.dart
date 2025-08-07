import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:getx_clean_architecture/core/theme/app_color.dart';
import 'package:getx_clean_architecture/core/theme/text_styling.dart';

/// Custom checkbox widget with modern styling
/// Matches the design from the login screen screenshot
class CustomCheckbox extends StatelessWidget {
  const CustomCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
    this.textColor = const Color(0xFFA0A0A0),
  });

  final bool value;
  final ValueChanged<bool?> onChanged;
  final String label;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 20,
          height: 20,
          child: Checkbox(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF7CB342), // Same green as button
            checkColor: Colors.white,
            side: const BorderSide(
              color: Color(0xFFA0A0A0),
              width: 1,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
          ),
        ),
        8.w.horizontalSpace,
        Text(
          label,
          style: myTextStyle.font_14w500.copyWith(
            color: AppColors.grey73858F,
          ),
        ),
      ],
    );
  }
}
