import 'package:flutter/material.dart';

extension NavigationExtension on BuildContext {
  // Push Replacement
  void pushReplacement(Widget page) {
    Navigator.of(this).pushReplacement(
      MaterialPageRoute(builder: (context) => page),
    );
  }

  // Push Replacement named
  void pushReplacementNamed(String routeName) {
    Navigator.of(this).pushReplacementNamed(routeName);
  }

  // Push Named with options argument
  Future<T?> pushNamed<T>(String routeName, {Object? arguments}) {
    return Navigator.of(this).pushNamed<T>(routeName, arguments: arguments);
  }

  // Push Named with Arguments
  void pushNamedWithArgs(String routeName, {required Object arguments}) {
    Navigator.of(this).pushNamed(routeName, arguments: arguments);
  }

  // Pop
  void pop() {
    Navigator.pop(this);
  }

  // Pop until named route
  void popUntilNamed(String routeName) {
    Navigator.of(this).popUntil(ModalRoute.withName(routeName));
  }

  // Push And Remove Until Named Route
  void pushAndRemoveUntilNamed(
    String newRouteName,
  ) {
    Navigator.of(this, rootNavigator: true).pushNamedAndRemoveUntil(
      newRouteName,
      (_) => false,
    );
  }

  // Replace Route
  void replaceRoute(Widget newWidget) {
    Navigator.of(this).pushReplacement(
      MaterialPageRoute(builder: (_) => newWidget),
    );
  }

  void replaceRouteNamed(String newWidget) {
    Navigator.of(this).pushReplacementNamed(newWidget);
  }

  // Pop And Push Named
  void popAndPushNamed(String newWidget) {
    Navigator.of(this).popAndPushNamed(newWidget);
  }
}
