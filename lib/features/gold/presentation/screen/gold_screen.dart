import 'package:flutter/material.dart';
import 'package:metal/core/utils/colors.dart';
import 'package:metal/core/utils/strings.dart';
import 'package:metal/core/widget/custom_app_bar.dart';
import 'package:metal/features/gold/presentation/screen/widgets/gold_info_widget.dart';

class GoldScreen extends StatelessWidget {
  const GoldScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        color: AppColors.goldPrimary,
        title: AppStrings.gold,
      ),
      body: GoldInfoWidget(),
    );
  }
}
