import 'package:flutter/material.dart';
import 'package:metal/core/theme/elevated_button_theme.dart';
import 'package:metal/core/theme/text_theme.dart';
import 'package:metal/core/utils/colors.dart';

ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  useMaterial3: true,
  colorScheme: const ColorScheme.dark(
    brightness: Brightness.dark,
    error: AppColors.errorColor,
  ),
  textTheme: textTheme,
  elevatedButtonTheme: elevatedButtonTheme,
  appBarTheme: AppBarTheme(centerTitle: true, elevation: 0),
);
