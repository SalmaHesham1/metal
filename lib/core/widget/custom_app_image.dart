import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';


class CustomAppImage extends StatelessWidget {
  final String path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final bool isNetwork;
  final BorderRadius? borderRadius;
  final Widget? placeholder;
  final Widget? errorWidget;

  const CustomAppImage({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.isNetwork = false,
    this.borderRadius,
    this.placeholder,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    Widget image;

    if (isNetwork) {
      // network image with caching & placeholder
      image = CachedNetworkImage(
        key: ValueKey(path), // 🔹 Force rebuild when path changes
        imageUrl: path,
        width: width,
        height: height,
        fit: fit,
        placeholder: (_, __) =>
            placeholder ??
            SizedBox(
              width: width,
              height: height,
              child: const Center(child: CircularProgressIndicator()),
            ),
        errorWidget: (_, __, ___) =>
            errorWidget ??
            SizedBox(
              width: width,
              height: height,
              child: const Center(child: Icon(Icons.broken_image)),
            ),
        fadeInDuration: const Duration(milliseconds: 300),
        fadeOutDuration: const Duration(milliseconds: 200),
      );
    } else {
      // asset image with placeholder & fade-in
      image = Image.asset(
        path,
        key: ValueKey(path), // 🔹 Force rebuild
        width: width,
        height: height,
        fit: fit,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
          if (wasSynchronouslyLoaded) return child;
          if (frame == null) {
            return SizedBox(
              width: width,
              height: height,
              child: placeholder ?? Container(color: Colors.grey.shade300),
            );
          }
          return AnimatedOpacity(
            opacity: 1,
            duration: const Duration(milliseconds: 300),
            child: child,
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return SizedBox(
            width: width,
            height: height,
            child: errorWidget ?? const Center(child: Icon(Icons.broken_image)),
          );
        },
      );
    }

    // apply border radius if provided
    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: image);
    }

    return image;
  }
}
