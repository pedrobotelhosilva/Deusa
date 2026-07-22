import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../components/app_image.dart';
import '../routes.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const ringGreen = Color(0xFF7CFF4D);

  static const titleUrl =
      'https://firebasestorage.googleapis.com/v0/b/myprincipessa.firebasestorage.app/o/shrekflix%2Fprofile%2Fshrekflix_titulo.png?alt=media&token=8583aa7a-84d3-43e7-be1a-28631b21c2b6';

  static const avatarUrl =
      'https://firebasestorage.googleapis.com/v0/b/myprincipessa.firebasestorage.app/o/shrekflix%2Fprofile%2Fmy_principessa_shrek.png?alt=media&token=6f676f93-dec5-4691-870d-9de1dd10a0f9';

  static const bgUrl =
      'https://firebasestorage.googleapis.com/v0/b/myprincipessa.firebasestorage.app/o/shrekflix%2Fprofile%2Fbackground_whitout_sunflower.png?alt=media&token=ec605607-ac0b-49bc-8163-fe6f63a1b5da';

  double _clamp(double v, double a, double b) => v.clamp(a, b).toDouble();

  void _selectProfile(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Perfil selecionado'),
        duration: Duration(milliseconds: 900),
      ),
    );
  }

  void _addNewOgre(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Em breve: adicionar novo ogro'),
        duration: Duration(milliseconds: 900),
      ),
    );
  }

  void _manageProfiles(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Em breve: gerenciar perfis'),
        duration: Duration(milliseconds: 900),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: AppImage(
              url: bgUrl,
              coverViewport: true,
              fit: BoxFit.cover,
            ),
          ),
          Container(color: Colors.black.withOpacity(0.10)),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, c) {
                final w = c.maxWidth;
                final h = c.maxHeight;

                final s = _clamp(math.min(w / 1024.0, h / 700.0), 0.78, 1.12);
                final contentMaxW = _clamp(w, 0, 980);

                final logoH = 150.0 * s;
                final headlineSize = 36.0 * s;

                final avatarSize = 210.0 * s;
                final ring = 9.0 * s;

                final nameSize = 18.0 * s;

                final topGap = 10.0 * s;
                final afterLogoGap = 14.0 * s;
                final afterHeadlineGap = 34.0 * s;

                final addH = 46.0 * s;
                final addIcon = 22.0 * s;

                final manageH = 34.0 * s;
                final managePadH = 16.0 * s;

                return Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: contentMaxW),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 18 * s,
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: topGap),

                          SizedBox(
                            height: logoH,
                            child: AppImage(
                              url: titleUrl,
                              fit: BoxFit.contain,
                            ),
                          ),

                          SizedBox(height: afterLogoGap),

                          Text(
                            "Quem está assistindo?",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.92),
                              fontSize: headlineSize,
                              fontWeight: FontWeight.w900,
                              height: 1.06,
                            ),
                          ),

                          SizedBox(height: afterHeadlineGap),

                          _PressHoverAvatarButton(
                            size: avatarSize,
                            ring: ring,
                            ringColor: ringGreen,
                            imageUrl: avatarUrl,
                            label: 'Minha Jessica',
                            labelSize: nameSize,
                            onTap: () => navKey.currentState?.pushReplacementNamed('/home'),
                          ),

                          const Spacer(),

                          _PressHoverAddButton(
                            height: addH,
                            iconSize: addIcon,
                            label: 'Adicionar um novo ogro',
                            onTap: () => _addNewOgre(context),
                          ),

                          SizedBox(height: 18 * s),

                          SizedBox(
                            height: manageH,
                            child: TextButton(
                              onPressed: () => _manageProfiles(context),
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.symmetric(horizontal: managePadH),
                                backgroundColor: Colors.black.withOpacity(0.12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6 * s),
                                  side: BorderSide(
                                    color: Colors.white.withOpacity(0.35),
                                    width: 1.2 * s,
                                  ),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Gerenciar perfis',
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.92),
                                      fontSize: 13.5 * s,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 0.2,
                                    ),
                                  ),
                                  SizedBox(width: 8 * s),
                                  Icon(
                                    Icons.edit,
                                    size: 16 * s,
                                    color: Colors.white.withOpacity(0.90),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          SizedBox(height: 8 * s),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PressHoverAvatarButton extends StatefulWidget {
  final double size;
  final double ring;
  final Color ringColor;
  final String imageUrl;
  final String label;
  final double labelSize;
  final VoidCallback onTap;

  const _PressHoverAvatarButton({
    required this.size,
    required this.ring,
    required this.ringColor,
    required this.imageUrl,
    required this.label,
    required this.labelSize,
    required this.onTap,
  });

  @override
  State<_PressHoverAvatarButton> createState() => _PressHoverAvatarButtonState();
}

class _PressHoverAvatarButtonState extends State<_PressHoverAvatarButton>
    with SingleTickerProviderStateMixin {
  bool _hover = false;
  bool _pressed = false;

  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 140),
    reverseDuration: const Duration(milliseconds: 180),
  );

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  bool get _active => _pressed || _hover;

  @override
  Widget build(BuildContext context) {
    final t = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
    final scale = Tween<double>(begin: 1.0, end: 1.05).animate(t);
    final glow = Tween<double>(begin: 0.0, end: 22.0).animate(t);
    final ringOpacity = Tween<double>(begin: 0.92, end: 1.0).animate(t);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) {
            _hover = true;
            if (_active) _c.forward();
            setState(() {});
          },
          onExit: (_) {
            _hover = false;
            if (!_active) _c.reverse();
            setState(() {});
          },
          child: Material(
            color: Colors.transparent,
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: widget.onTap,
              onHighlightChanged: (v) {
                _pressed = v;
                if (_active) {
                  _c.forward();
                } else {
                  _c.reverse();
                }
                setState(() {});
              },
              child: AnimatedBuilder(
                animation: _c,
                builder: (context, _) {
                  return Transform.scale(
                    scale: scale.value,
                    child: Container(
                      width: widget.size,
                      height: widget.size,
                      padding: EdgeInsets.all(widget.ring),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.ringColor.withOpacity(ringOpacity.value),
                        boxShadow: glow.value == 0
                            ? const []
                            : [
                                BoxShadow(
                                  color: widget.ringColor.withOpacity(0.25),
                                  blurRadius: glow.value,
                                  spreadRadius: 1,
                                ),
                              ],
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.black.withOpacity(0.12),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: IgnorePointer(
                          child: AppImage(
                            url: widget.imageUrl,
                            fit: BoxFit.cover,
                            circle: true,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          widget.label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.92),
            fontSize: widget.labelSize,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}

class _PressHoverAddButton extends StatefulWidget {
  final double height;
  final double iconSize;
  final String label;
  final VoidCallback onTap;

  const _PressHoverAddButton({
    required this.height,
    required this.iconSize,
    required this.label,
    required this.onTap,
  });

  @override
  State<_PressHoverAddButton> createState() => _PressHoverAddButtonState();
}

class _PressHoverAddButtonState extends State<_PressHoverAddButton>
    with SingleTickerProviderStateMixin {
  bool _hover = false;
  bool _pressed = false;

  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 140),
    reverseDuration: const Duration(milliseconds: 180),
  );

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  bool get _active => _pressed || _hover;

  @override
  Widget build(BuildContext context) {
    final t = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
    final scale = Tween<double>(begin: 1.0, end: 1.04).animate(t);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        _hover = true;
        if (_active) _c.forward();
        setState(() {});
      },
      onExit: (_) {
        _hover = false;
        if (!_active) _c.reverse();
        setState(() {});
      },
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(999),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: widget.onTap,
          onHighlightChanged: (v) {
            _pressed = v;
            if (_active) {
              _c.forward();
            } else {
              _c.reverse();
            }
            setState(() {});
          },
          child: AnimatedBuilder(
            animation: _c,
            builder: (context, _) {
              final bg = Colors.black.withOpacity(_active ? 0.16 : 0.10);
              final border = Colors.white.withOpacity(_active ? 0.70 : 0.55);
              final shadow = _active
                  ? [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.08),
                        blurRadius: 18,
                        spreadRadius: 1,
                      ),
                    ]
                  : const <BoxShadow>[];

              return Transform.scale(
                scale: scale.value,
                child: Container(
                  height: widget.height,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: border, width: 1.2),
                    boxShadow: shadow,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.add,
                        size: widget.iconSize,
                        color: Colors.white.withOpacity(_active ? 1.0 : 0.92),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        widget.label,
                        style: TextStyle(
                          color: Colors.white.withOpacity(_active ? 1.0 : 0.92),
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

