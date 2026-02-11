import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:metal/core/route/app_routes.dart';
import 'package:metal/core/route/routes.dart';
import 'package:metal/core/theme/dark_theme.dart';

class MetalApp extends StatelessWidget {
  const MetalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        // Use builder only if you need to use library outside ScreenUtilInit context
        builder: (_, child) {
          return MaterialApp(
            title: 'Metal',
            debugShowCheckedModeBanner: false,
            onGenerateRoute: AppRoutes.onGenerateRoute,
            initialRoute: Routes.home,
            theme: darkTheme,
          );
        });
  }
}
