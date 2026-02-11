import 'package:flutter/material.dart';
import 'package:metal/core/route/routes.dart';
import 'package:metal/core/route/un_defined_route.dart';
import 'package:metal/core/utils/strings.dart';
import 'package:metal/features/home/view/screen/home_screen.dart';

class AppRoutes {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    // final arguments = settings.arguments as Map?;
    switch (settings.name) {
      case Routes.home:
        return MaterialPageRoute(
          builder: (context) => HomeScreen(),
        );
      default:
        return MaterialPageRoute(
            builder: (context) => UnDefinedRoute(
                  onTap: () {
                    Navigator.of(context).pushReplacementNamed(Routes.home);
                  },
                  text: AppStrings.goToHome,
                ));
    }
  }
}
