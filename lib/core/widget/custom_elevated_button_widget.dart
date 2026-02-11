import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:metal/core/utils/colors.dart';

class CustomElevatedButtonWidget extends StatelessWidget {
  const CustomElevatedButtonWidget({
    super.key,
    required this.onPressed,
    required this.text,
    this.width,
    this.backGroundColor,
  });

  final VoidCallback? onPressed;
  final String text;
  final double? width;
  final Color? backGroundColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100.h, // Increased height for better usability on web
      width: width ?? double.infinity,
      child: ElevatedButton(
        style: Theme.of(context).elevatedButtonTheme.style!.copyWith(
              backgroundColor:
                  WidgetStatePropertyAll(backGroundColor ?? AppColors.white),
            ),
        onPressed: onPressed,
        child: Text(
          text,
          style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                color: AppColors.white,
                fontSize: 16.sp, // Larger text size for better visibility
              ),
        ),
      ),
    );
  }
}
