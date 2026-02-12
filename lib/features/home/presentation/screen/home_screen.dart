import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:metal/core/extension/media_query_extension.dart';
import 'package:metal/core/extension/navigation_extension.dart'
    show NavigationExtension;
import 'package:metal/core/route/routes.dart';
import 'package:metal/core/utils/colors.dart';
import 'package:metal/core/utils/strings.dart';
import 'package:metal/core/widget/custom_elevated_button_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomElevatedButtonWidget(
              onPressed: () {
                context.pushNamed(Routes.gold);
              },
              width: context.screenWidth * 0.6,
              text: AppStrings.gold,
              backGroundColor: AppColors.goldLight,
            ),
            SizedBox(height: 15.h),
            CustomElevatedButtonWidget(
              onPressed: () {
                context.pushNamed(Routes.silver);
              },
              width: context.screenWidth * 0.6,
              text: AppStrings.silver,
              backGroundColor: AppColors.silverLight,
            ),
          ],
        ),
      ),
    );
  }
}
