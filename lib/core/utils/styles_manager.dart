import 'package:flutter/material.dart';
import 'package:metal/core/utils/responsive.dart';

abstract class StyleHelper {
  //regular
  // static TextStyle textStyle12Regular(
  //   BuildContext context, {
  //   required Color color,
  // }) {
  //   return TextStyle(
  //       fontSize: getResponsiveFontSize(context, fontSize: 12),
  //       fontWeight: FontWeight.w400,
  //       color: color,
  //       overflow: TextOverflow.ellipsis);
  // }
}

double getResponsiveFontSize(BuildContext context, {required double fontSize}) {
  double scaleFactor = calculateScaleFactor(context);
  double responsiveSize = fontSize * scaleFactor;
  return responsiveSize.clamp(fontSize * 0.8, fontSize * 1.2);
}

//fittedBox
//aspectRation
//layoutbuilder
double calculateScaleFactor(BuildContext context) {
  double layoutWidth = MediaQuery.sizeOf(context).width;
  if (Responsive.isMobile(context)) {
    return layoutWidth / 550;
  } else if (Responsive.isTablet(context)) {
    return layoutWidth / 1000;
  } else {
    return layoutWidth / 2500;
  }
}
