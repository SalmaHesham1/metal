import 'package:flutter/material.dart';
import 'package:metal/core/utils/styles_manager.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key, required this.title, required this.color});

  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: StyleHelper.textStyle20Bold(context, color: color),
      ),
      iconTheme: IconThemeData(color: color),
    );
  }

  // Provide the preferred size for the AppBar
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
