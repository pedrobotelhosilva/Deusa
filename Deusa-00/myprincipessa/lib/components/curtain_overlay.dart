import 'dart:async';
import 'package:flutter/material.dart';

class CurtainOverlay extends StatefulWidget {
  final Future<void> Function() onClosed;
  final VoidCallback onFinish;

  final Color color;
  final Duration closeDuration;
  final Duration openDuration;

  const CurtainOverlay({
    super.key,
    required this.onClosed,
    required this.onFinish,
    this.color = const Color(0xFF8B0000),
    this.closeDuration = const Duration(milliseconds: 650),
    this.openDuration = const Duration(milliseconds: 520),
  });

  static Future<void> run(
    BuildContext context, {
    required Future<void> Function() onClosed,
    Color color = const Color(0xFF8B0000),
    Duration closeDuration = const Duration(milliseconds: 650),
    Duration openDuration = const Duration(milliseconds: 520),
  }) {
    final overlay = Overlay.of(context);
    if (overlay == null) return Future.value();

    final completer = Completer<void>();
    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (_) => CurtainOverlay(
        onClosed: onClosed,
        onFinish: () {
          entry.remove();
          if (!completer.isCompleted) completer.complete();
        },
        color: color,
        closeDuration: closeDuration,
        openDuration: openDuration,
      ),
    );

    overlay.insert(entry);
    return completer.future;
  }

  @override
  State<CurtainOverlay> createState() => _CurtainOverlayState();
}

class _CurtainOverlayState extends State<CurtainOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: widget.closeDuration);
    _run();
  }

  Future<void> _run() async {
    await _c.forward();

    await widget.onClosed();

    if (!mounted) return;

    _c.duration = widget.openDuration;
    await _c.reverse();

    widget.onFinish();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  double _physicsClose(double t) {
    final eased = Curves.easeInCubic.transform(t);
    return Curves.easeOutBack.transform(eased).clamp(0.0, 1.0);
  }

  double _physicsOpen(double t) {
    final eased = Curves.easeOutCubic.transform(t);
    return eased.clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: true,
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, __) {
          final raw = _c.value;

          final isClosing = _c.status != AnimationStatus.reverse;
          final p = isClosing ? _physicsClose(raw) : _physicsOpen(raw);

          return LayoutBuilder(
            builder: (context, c) {
              final half = c.maxWidth / 2;

              return Stack(
                children: [
                  Positioned(
                    left: -half * (1 - p),
                    top: 0,
                    bottom: 0,
                    width: half,
                    child: Container(color: widget.color),
                  ),
                  Positioned(
                    right: -half * (1 - p),
                    top: 0,
                    bottom: 0,
                    width: half,
                    child: Container(color: widget.color),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

