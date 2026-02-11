import 'package:flutter/material.dart';
import 'package:metal/core/utils/strings.dart';

class UnDefinedRoute extends StatelessWidget {
  const UnDefinedRoute({super.key, required this.text, required this.onTap});
  final String text;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.pageNotFound),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              color: Colors.red,
              size: 60,
            ),
            SizedBox(height: 20),
            Text(
              AppStrings.oopsPageNotFound,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              AppStrings.thePageYouAreLookingForDoesNotExist,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: onTap,
              child: Text(text),
            ),
          ],
        ),
      ),
    );
  }
}
