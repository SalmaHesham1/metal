import 'package:flutter/material.dart';
import 'package:metal/core/utils/colors.dart';
import 'package:metal/core/utils/strings.dart';
import 'package:metal/core/widget/custom_app_bar.dart';
import 'package:metal/features/silver/presentation/screen/widgets/silver_body_widget.dart';

class SilverScreen extends StatelessWidget {
  const SilverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: AppStrings.silver,
        color: AppColors.silverPrimary,
      ),
      body: SilverBodyWidget(),
    );
  }
}
