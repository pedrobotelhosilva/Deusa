import 'dart:html' as html;
import 'dart:ui_web' as ui;

import 'package:flutter/material.dart';

class HtmlImage extends StatelessWidget {
  final String imageUrl;
  final BoxFit fit;

  final bool coverViewport; // true => 100vw/100vh + fixed (background)
  final double borderRadius; // px
  final bool circle; // avatar circular

  const HtmlImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
    this.coverViewport = false,
    this.borderRadius = 0,
    this.circle = false,
  });

  static int _counter = 0;

  String _fitCss(BoxFit f) {
    switch (f) {
      case BoxFit.contain:
        return 'contain';
      case BoxFit.fill:
        return 'fill';
      case BoxFit.none:
        return 'none';
      case BoxFit.scaleDown:
        return 'scale-down';
      case BoxFit.cover:
      default:
        return 'cover';
    }
  }

  @override
  Widget build(BuildContext context) {
    if (imageUrl.isEmpty) return const SizedBox.shrink();

    final viewType = 'html-image-${_counter++}';
    final fitCss = _fitCss(fit);
    final radiusCss = circle ? '50%' : '${borderRadius}px';

    // ignore: undefined_prefixed_name
    ui.platformViewRegistry.registerViewFactory(viewType, (int viewId) {
      final img = html.ImageElement()
        ..src = imageUrl
        ..style.objectFit = fitCss
        ..style.borderRadius = radiusCss
        ..style.display = 'block'
        ..style.pointerEvents = 'none'
        ..style.userSelect = 'none'
        ..draggable = false;

      // Esses setters NÃO existem na tua versão -> usa atributos (ou ignora)
      // Ajuda um pouco em performance em alguns browsers
      img.setAttribute('loading', 'lazy');
      img.setAttribute('decoding', 'async');

      if (coverViewport) {
        img
          ..style.width = '100vw'
          ..style.height = '100vh'
          ..style.position = 'fixed'
          ..style.left = '0'
          ..style.top = '0';
      } else {
        img
          ..style.width = '100%'
          ..style.height = '100%';
      }

      return img;
    });

    return HtmlElementView(viewType: viewType);
  }
}

