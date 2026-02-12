import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:metal/core/dl/sl.dart';
import 'package:metal/core/route/routes.dart';
import 'package:metal/core/route/un_defined_route.dart';
import 'package:metal/core/utils/strings.dart';
import 'package:metal/features/gold/data/repo/gold_repo.dart';
import 'package:metal/features/gold/presentation/cubit/gold_cubit.dart';
import 'package:metal/features/gold/presentation/screen/gold_screen.dart';
import 'package:metal/features/home/presentation/screen/home_screen.dart';
import 'package:metal/features/silver/data/repo/silver_repo.dart';
import 'package:metal/features/silver/presentation/cubit/silver_cubit.dart';
import 'package:metal/features/silver/presentation/screen/silver_screen.dart';

class AppRoutes {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    // final arguments = settings.arguments as Map?;
    switch (settings.name) {
      case Routes.home:
        return MaterialPageRoute(builder: (context) => HomeScreen());
      case Routes.gold:
        return MaterialPageRoute(
          builder: (context) => BlocProvider<GoldCubit>(
            create: (context) {
              return GoldCubit(goldRepo: sl<GoldRepo>())
                ..getGoldInfo(context: context);
            },
            child: GoldScreen(),
          ),
        );
      case Routes.silver:
        return MaterialPageRoute(
          builder: (context) => BlocProvider<SilverCubit>(
            create: (context) {
              return SilverCubit(silverRepo: sl<SilverRepo>())
                ..getSilverInfo(context: context);
            },
            child: SilverScreen(),
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (context) => UnDefinedRoute(
            onTap: () {
              Navigator.of(context).pushReplacementNamed(Routes.home);
            },
            text: AppStrings.goToHome,
          ),
        );
    }
  }
}
