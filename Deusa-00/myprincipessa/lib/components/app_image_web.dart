import 'package:flutter/material.dart';
import 'html_image.dart';

class AppImage extends StatelessWidget {
  final String url;
  final BoxFit fit;
  final double? width;
  final double? height;

  final bool coverViewport;
  final double borderRadius;
  final bool circle;

  const AppImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.coverViewport = false,
    this.borderRadius = 0,
    this.circle = false,
  });

  @override
  Widget build(BuildContext context) {
    final child = HtmlImage(
      imageUrl: url,
      fit: fit,
      coverViewport: coverViewport,
      borderRadius: borderRadius,
      circle: circle,
    );

    if (coverViewport) return child;

    if (width != null || height != null) {
      return SizedBox(width: width, height: height, child: child);
    }

    return child;
  }
}

