import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:metal/core/extension/media_query_extension.dart';
import 'package:metal/core/utils/colors.dart';
import 'package:metal/core/utils/images.dart';
import 'package:metal/core/utils/styles_manager.dart';
import 'package:metal/core/widget/custom_app_image.dart';
import 'package:metal/features/gold/presentation/cubit/gold_cubit.dart';

class GoldInfoWidget extends StatelessWidget {
  const GoldInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GoldCubit, GoldState>(
      builder: (context, state) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: context.screenWidth * 0.6,
                height: context.screenHeight * 0.3,
                child: CustomAppImage(
                  path: AppImages.goldImage,
                  width: context.screenWidth * 0.6,
                  height: context.screenWidth * 0.3,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: 10.h),
              if (state is GetGoldInfoLoadingState)
                Center(
                  child: CircularProgressIndicator(
                    color: AppColors.goldPrimary,
                  ),
                )
              else if (state is GetGoldInfoErrorState)
                Center(
                  child: Text(
                    state.error,

                    style: StyleHelper.textStyle20Bold(
                      context,
                      color: AppColors.errorColor,
                    ),
                  ),
                )
              else if (state is GetGoldInfoSuccessState)
                Center(
                  child: Text(
                    "${state.goldModel.price!.toStringAsFixed(2)} USD",
                    style: StyleHelper.textStyle20Bold(
                      context,
                      color: AppColors.goldPrimary,
                    ),
                  ),
                )
              else
                SizedBox.shrink(),
            ],
          ),
        );
      },
    );
  }
}
