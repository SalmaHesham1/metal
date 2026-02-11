import 'package:flutter/widgets.dart';

extension MediaQueryExtension on BuildContext {
  /// Screen width
  double get screenWidth => MediaQuery.of(this).size.width;

  /// Screen height
  double get screenHeight => MediaQuery.of(this).size.height;

  /// Screen aspect ratio
  double get aspectRatio => MediaQuery.of(this).size.aspectRatio;

  /// Pixel ratio (for scaling UI)
  double get pixelRatio => MediaQuery.of(this).devicePixelRatio;

  /// Safe area top (e.g., notch area)
  double get topPadding => MediaQuery.of(this).padding.top;

  /// Safe area bottom (e.g., home indicator area)
  double get bottomPadding => MediaQuery.of(this).padding.bottom;

  /// Safe area left
  double get leftPadding => MediaQuery.of(this).padding.left;

  /// Safe area right
  double get rightPadding => MediaQuery.of(this).padding.right;

  /// Check if the device is in landscape mode
  bool get isLandscape =>
      MediaQuery.of(this).orientation == Orientation.landscape;

  /// Check if the device is in portrait mode
  bool get isPortrait =>
      MediaQuery.of(this).orientation == Orientation.portrait;

  /// Total safe area height (top + bottom)
  double get safeAreaHeight => topPadding + bottomPadding;

  /// Usable height excluding both top and bottom safe areas
  double get usableHeight => screenHeight - safeAreaHeight;
}
