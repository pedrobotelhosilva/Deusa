import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'html_image.dart';

class AppImage extends StatefulWidget {
  final String url;
  final BoxFit fit;

  final bool coverViewport;
  final bool circle;
  final double borderRadius;

  final int? cacheWidth;
  final int? cacheHeight;

  const AppImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.coverViewport = false,
    this.circle = false,
    this.borderRadius = 0,
    this.cacheWidth,
    this.cacheHeight,
  });

  @override
  State<AppImage> createState() => _AppImageState();
}

class _AppImageState extends State<AppImage> {
  ImageProvider? _provider;
  String? _lastUrl;
  int? _lastCw;
  int? _lastCh;

  void _ensureProvider({required int? cw, required int? ch}) {
    final url = widget.url;

    if (_provider != null &&
        _lastUrl == url &&
        _lastCw == cw &&
        _lastCh == ch) {
      return;
    }

    final base = NetworkImage(url);

    if (cw != null || ch != null) {
      _provider = ResizeImage(
        base,
        width: cw,
        height: ch,
        allowUpscaling: false,
      );
    } else {
      _provider = base;
    }

    _lastUrl = url;
    _lastCw = cw;
    _lastCh = ch;
  }

  @override
  void didUpdateWidget(covariant AppImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.url != widget.url ||
        oldWidget.cacheWidth != widget.cacheWidth ||
        oldWidget.cacheHeight != widget.cacheHeight) {
      _provider = null;
      _lastUrl = null;
      _lastCw = null;
      _lastCh = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.url.isEmpty) return const SizedBox.shrink();

    if (kIsWeb) {
      return HtmlImage(
        imageUrl: widget.url,
        fit: widget.fit,
        coverViewport: widget.coverViewport,
        circle: widget.circle,
        borderRadius: widget.borderRadius,
      );
    }

    return LayoutBuilder(
      builder: (context, c) {
        final dpr = MediaQuery.of(context).devicePixelRatio;

        int? cw = widget.cacheWidth;
        int? ch = widget.cacheHeight;

        if (cw == null) {
          final w = c.maxWidth.isFinite
              ? c.maxWidth
              : (widget.coverViewport ? MediaQuery.of(context).size.width : 0);
          if (w > 0) cw = (w * dpr).round();
        }

        if (ch == null) {
          final h = c.maxHeight.isFinite
              ? c.maxHeight
              : (widget.coverViewport ? MediaQuery.of(context).size.height : 0);
          if (h > 0) ch = (h * dpr).round();
        }

        _ensureProvider(cw: cw, ch: ch);

        Widget img = Image(
          image: _provider!,
          fit: widget.fit,
          filterQuality: FilterQuality.low,
          gaplessPlayback: true,
          errorBuilder: (_, __, ___) =>
              Container(color: Colors.black.withOpacity(0.08)),
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return Container(color: Colors.black.withOpacity(0.06));
          },
        );

        if (widget.circle) {
          img = ClipOval(child: img);
        } else if (widget.borderRadius > 0) {
          img = ClipRRect(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            child: img,
          );
        }

        // isola repaint (ajuda MUITO em scroll + imagem)
        img = RepaintBoundary(child: img);

        return widget.coverViewport ? SizedBox.expand(child: img) : img;
      },
    );
  }
}

