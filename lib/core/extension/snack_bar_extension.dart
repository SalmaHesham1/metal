import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension SnackBarExtension on BuildContext {
  void showSnackBar({
    required String message,
    bool isError = false,
    String? label,
  }) {
    final scaffold = ScaffoldMessenger.of(this);
    scaffold.showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        duration: const Duration(seconds: 2),
        // backgroundColor:
        //     isError ? AppColors.errorColor : AppColors.primaryColor,
        action: label != null
            ? SnackBarAction(
                label: label,
                onPressed: scaffold.hideCurrentSnackBar,
              )
            : null,
      ),
    );
  }
}
