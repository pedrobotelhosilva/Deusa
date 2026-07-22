import 'package:flutter/material.dart';

class HtmlImage extends StatelessWidget {
  final String imageUrl;
  final BoxFit fit;

  final bool coverViewport;
  final double borderRadius;
  final bool circle;

  const HtmlImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
    this.coverViewport = false,
    this.borderRadius = 0,
    this.circle = false,
  });

  @override
  Widget build(BuildContext context) {
    Widget img = Image.network(
      imageUrl,
      fit: fit,
      gaplessPlayback: true,
    );

    if (circle) {
      img = ClipOval(child: img);
    } else if (borderRadius > 0) {
      img = ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: img,
      );
    }

    return coverViewport ? SizedBox.expand(child: img) : img;
  }
}

