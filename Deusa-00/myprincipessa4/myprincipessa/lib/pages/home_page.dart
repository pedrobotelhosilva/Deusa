import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../components/app_image.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const homeBgUrl =
      'https://firebasestorage.googleapis.com/v0/b/myprincipessa.firebasestorage.app/o/shrekflix%2Fprofile%2Fbackground_whitout_sunflower.png?alt=media&token=ec605607-ac0b-49bc-8163-fe6f63a1b5da';

  static const logoUrl =
      'https://firebasestorage.googleapis.com/v0/b/myprincipessa.firebasestorage.app/o/shrekflix%2Fprofile%2Fshrekflix_titulo.png?alt=media&token=8583aa7a-84d3-43e7-be1a-28631b21c2b6';

  static const avatarUrl =
      'https://firebasestorage.googleapis.com/v0/b/myprincipessa.firebasestorage.app/o/shrekflix%2Fprofile%2Fmy_principessa_shrek.png?alt=media&token=6f676f93-dec5-4691-870d-9de1dd10a0f9';

  // ====== BANNERS (23 imagens) ======
  static const _bannerToken = '4ba60949-78fa-42a1-bddf-70a58268580e';
  static String _bannerUrl(int n) =>
      'https://firebasestorage.googleapis.com/v0/b/myprincipessa.firebasestorage.app/o/shrekflix%2Fbanners%2Fshrek_$n.jpg?alt=media&token=$_bannerToken';

  static const titles = <String>[
    'Pântano do Amor',
    'Para Sempre, Fiona',
    'Ogro Apaixonado',
    'Amor em Terras Distantes',
    'A Princesa e o Ogro',
    'Coração de Ogro',
    'Beijo de Meia-Noite',
    'Contra o Conto de Fadas',
    'O Amor Não Tem Forma',
    'Meu Lar é Você',
    'O Destino do Pântano',
    'A Escolha do Ogro',
    'Eu Te Amo, Fiona',
    'Amor Fora do Reino',
    'A Última Torre',
    'Ogro em Chamas',
    'A Promessa do Pântano',
    'Fiona: Meu Paraíso',
    'Dois Monstros, Um Amor',
    'A Noiva do Ogro',
    'Entre Brigas e Beijos',
    'O Final Feliz do Ogro',
    'O Único Final que Importa',
  ];

  double _clamp(double v, double a, double b) => v.clamp(a, b).toDouble();

  void _openSynopsis(BuildContext context, {required String imageUrl, required String title}) {
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.75),
      builder: (_) => _SynopsisDialog(imageUrl: imageUrl, title: title),
    );
  }

  @override
  Widget build(BuildContext context) {
    // fileiras:
    final rowTop = List.generate(10, (i) => 13 + i); // 13..22
    final rowMid = List.generate(6, (i) => 7 + i);  // 7..12
    final rowBot = List.generate(6, (i) => 1 + i);  // 1..6

    // banner principal = 23
    final heroN = 23;
    final heroUrl = _bannerUrl(heroN);
    final heroTitle = titles[heroN - 1];

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: AppImage(
              url: homeBgUrl,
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

                final s = _clamp(math.min(w / 1024.0, h / 720.0), 0.82, 1.12);
                final maxPanelW = _clamp(w, 0, 1040);

                final padH = 26.0 * s;
                final padV = 20.0 * s;

                final navFont = 15.0 * s;

                final heroRadius = 18.0 * s;
                final heroH = _clamp(220.0 * s, 180.0, 320.0);

                final rowTitle = 18.0 * s;
                final cardH = 92.0 * s;
                final cardW = 164.0 * s;
                final cardRadius = 12.0 * s;

                return Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxPanelW),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.0 * s,
                        vertical: 10.0 * s,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(14 * s),
                        child: Stack(
                          children: [
                            Container(color: Colors.white.withOpacity(0.10)),
                            SingleChildScrollView(
                              physics: const BouncingScrollPhysics(),
                              padding: EdgeInsets.symmetric(
                                horizontal: padH,
                                vertical: padV,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _TopBarLikeReference(
                                    s: s,
                                    logoUrl: logoUrl,
                                    avatarUrl: avatarUrl,
                                    navFont: navFont,
                                    onTab: (_) {},
                                    onSearch: () {},
                                    onAvatar: () {},
                                  ),
                                  SizedBox(height: 18 * s),

                                  _HeroBanner(
                                    s: s,
                                    height: heroH,
                                    radius: heroRadius,
                                    imageUrl: heroUrl,
                                    title: heroTitle,
                                    onTap: () => _openSynopsis(
                                      context,
                                      imageUrl: heroUrl,
                                      title: heroTitle,
                                    ),
                                  ),

                                  SizedBox(height: 20 * s),

                                  _SnapRowSection(
                                    s: s,
                                    title: 'Trending Now:',
                                    titleSize: rowTitle,
                                    cardW: cardW,
                                    cardH: cardH,
                                    radius: cardRadius,
                                    items: rowTop,
                                    imageOf: (n) => _bannerUrl(n),
                                    titleOf: (n) => titles[n - 1],
                                    onTap: (n) => _openSynopsis(
                                      context,
                                      imageUrl: _bannerUrl(n),
                                      title: titles[n - 1],
                                    ),
                                  ),

                                  SizedBox(height: 18 * s),

                                  _SnapRowSection(
                                    s: s,
                                    title: 'Swampy Classics',
                                    titleSize: rowTitle,
                                    cardW: cardW,
                                    cardH: cardH,
                                    radius: cardRadius,
                                    items: rowMid,
                                    imageOf: (n) => _bannerUrl(n),
                                    titleOf: (n) => titles[n - 1],
                                    onTap: (n) => _openSynopsis(
                                      context,
                                      imageUrl: _bannerUrl(n),
                                      title: titles[n - 1],
                                    ),
                                  ),

                                  SizedBox(height: 18 * s),

                                  _SnapRowSection(
                                    s: s,
                                    title: "Far Far'ay Adventures",
                                    titleSize: rowTitle,
                                    cardW: cardW,
                                    cardH: cardH,
                                    radius: cardRadius,
                                    items: rowBot,
                                    imageOf: (n) => _bannerUrl(n),
                                    titleOf: (n) => titles[n - 1],
                                    onTap: (n) => _openSynopsis(
                                      context,
                                      imageUrl: _bannerUrl(n),
                                      title: titles[n - 1],
                                    ),
                                  ),

                                  SizedBox(height: 10 * s),
                                ],
                              ),
                            ),
                          ],
                        ),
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

class _TopBarLikeReference extends StatelessWidget {
  final double s;
  final String logoUrl;
  final String avatarUrl;
  final double navFont;
  final void Function(String tab) onTab;
  final VoidCallback onSearch;
  final VoidCallback onAvatar;

  const _TopBarLikeReference({
    required this.s,
    required this.logoUrl,
    required this.avatarUrl,
    required this.navFont,
    required this.onTab,
    required this.onSearch,
    required this.onAvatar,
  });

  @override
  Widget build(BuildContext context) {
    final tabs = const ['Home', 'Movies', 'Series', 'My List'];

    return Stack(
      children: [
        Column(
          children: [
            SizedBox(
              height: 98 * s,
              child: Center(
                child: AppImage(
                  url: logoUrl,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            SizedBox(height: 6 * s),
            Center(
              child: Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 26 * s,
                runSpacing: 10 * s,
                children: [
                  for (int i = 0; i < tabs.length; i++)
                    _NavItem(
                      s: s,
                      label: tabs[i],
                      selected: i == 0,
                      fontSize: navFont,
                      onTap: () => onTab(tabs[i]),
                    ),
                  _IconHoverButton(
                    s: s,
                    icon: Icons.search,
                    onTap: onSearch,
                  ),
                ],
              ),
            ),
          ],
        ),
        Positioned(
          right: 0,
          top: 0,
          child: _AvatarButton(
            s: s,
            url: avatarUrl,
            onTap: onAvatar,
          ),
        ),
      ],
    );
  }
}

class _NavItem extends StatefulWidget {
  final double s;
  final String label;
  final bool selected;
  final double fontSize;
  final VoidCallback onTap;

  const _NavItem({
    required this.s,
    required this.label,
    required this.selected,
    required this.fontSize,
    required this.onTap,
  });

  @override
  State<_NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<_NavItem> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.selected || _hover;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.label,
              style: TextStyle(
                color: Colors.white.withOpacity(active ? 0.95 : 0.75),
                fontSize: widget.fontSize,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 6 * widget.s),
            AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              curve: Curves.easeOut,
              height: 2.2 * widget.s,
              width: (widget.selected ? 40 : (_hover ? 28 : 0)) * widget.s,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.85),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IconHoverButton extends StatefulWidget {
  final double s;
  final IconData icon;
  final VoidCallback onTap;

  const _IconHoverButton({
    required this.s,
    required this.icon,
    required this.onTap,
  });

  @override
  State<_IconHoverButton> createState() => _IconHoverButtonState();
}

class _IconHoverButtonState extends State<_IconHoverButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOut,
          padding: EdgeInsets.all(8 * widget.s),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(_hover ? 0.16 : 0.0),
            borderRadius: BorderRadius.circular(10 * widget.s),
            border: Border.all(
              color: Colors.white.withOpacity(_hover ? 0.30 : 0.0),
              width: 1.0,
            ),
          ),
          child: Icon(
            widget.icon,
            size: 20 * widget.s,
            color: Colors.white.withOpacity(_hover ? 0.98 : 0.82),
          ),
        ),
      ),
    );
  }
}

class _AvatarButton extends StatefulWidget {
  final double s;
  final String url;
  final VoidCallback onTap;

  const _AvatarButton({
    required this.s,
    required this.url,
    required this.onTap,
  });

  @override
  State<_AvatarButton> createState() => _AvatarButtonState();
}

class _AvatarButtonState extends State<_AvatarButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final size = 34.0 * widget.s;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOut,
          width: size,
          height: size,
          padding: EdgeInsets.all(2.0 * widget.s),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withOpacity(_hover ? 0.90 : 0.70),
              width: 2.0 * widget.s,
            ),
          ),
          child: ClipOval(
            child: AppImage(url: widget.url, fit: BoxFit.cover, circle: true),
          ),
        ),
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  final double s;
  final double height;
  final double radius;
  final String imageUrl;
  final String title;
  final VoidCallback onTap;

  const _HeroBanner({
    required this.s,
    required this.height,
    required this.radius,
    required this.imageUrl,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.of(context).devicePixelRatio;
    final cw = (1200 * dpr).round();
    final ch = (700 * dpr).round();

    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Stack(
          children: [
            SizedBox(
              height: height,
              width: double.infinity,
              child: AppImage(
                url: imageUrl,
                fit: BoxFit.cover,
                cacheWidth: kIsWeb ? null : cw,
                cacheHeight: kIsWeb ? null : ch,
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      Colors.black.withOpacity(0.55),
                      Colors.black.withOpacity(0.06),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 18 * s,
              top: 18 * s,
              child: Text(
                title,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.95),
                  fontWeight: FontWeight.w900,
                  fontSize: 18 * s,
                  height: 1.08,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SnapRowSection extends StatelessWidget {
  final double s;
  final String title;
  final double titleSize;
  final double cardW;
  final double cardH;
  final double radius;

  final List<int> items;
  final String Function(int n) imageOf;
  final String Function(int n) titleOf;
  final void Function(int n) onTap;

  const _SnapRowSection({
    required this.s,
    required this.title,
    required this.titleSize,
    required this.cardW,
    required this.cardH,
    required this.radius,
    required this.items,
    required this.imageOf,
    required this.titleOf,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final gap = 12.0 * s;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.white.withOpacity(0.90),
            fontSize: titleSize,
            fontWeight: FontWeight.w900,
          ),
        ),
        SizedBox(height: 10 * s),
        SizedBox(
          height: cardH,
          child: LayoutBuilder(
            builder: (context, c) {
              final available = c.maxWidth;
              final frac = (cardW + gap) / math.max(1.0, available);
              final viewportFraction = frac.clamp(0.28, 0.62).toDouble();

              return _SnapCarousel(
                key: ValueKey('snap-$viewportFraction-${items.length}'),
                s: s,
                radius: radius,
                gap: gap,
                viewportFraction: viewportFraction,
                items: items,
                imageOf: imageOf,
                titleOf: titleOf,
                onTap: onTap,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _SnapCarousel extends StatefulWidget {
  final double s;
  final double radius;
  final double gap;
  final double viewportFraction;

  final List<int> items;
  final String Function(int n) imageOf;
  final String Function(int n) titleOf;
  final void Function(int n) onTap;

  const _SnapCarousel({
    super.key,
    required this.s,
    required this.radius,
    required this.gap,
    required this.viewportFraction,
    required this.items,
    required this.imageOf,
    required this.titleOf,
    required this.onTap,
  });

  @override
  State<_SnapCarousel> createState() => _SnapCarouselState();
}

class _SnapCarouselState extends State<_SnapCarousel> {
  late final PageController _controller = PageController(
    viewportFraction: widget.viewportFraction,
  );

  double _currentPage() {
    if (!_controller.hasClients) return 0;
    return _controller.page ?? _controller.initialPage.toDouble();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final page = _currentPage();

        return PageView.builder(
          controller: _controller,
          padEnds: false,
          itemCount: widget.items.length,
          physics: const BouncingScrollPhysics(),
          itemBuilder: (context, i) {
            final dist = (page - i).abs();
            final t = (1.0 - dist).clamp(0.0, 1.0);
            final scale = 0.96 + (0.06 * t);

            final n = widget.items[i];
            final img = widget.imageOf(n);
            final ttl = widget.titleOf(n);

            return Padding(
              padding: EdgeInsets.only(right: widget.gap),
              child: Transform.scale(
                scale: scale,
                alignment: Alignment.center,
                child: _ThumbCard(
                  s: widget.s,
                  radius: widget.radius,
                  imageUrl: img,
                  title: ttl,
                  onTap: () => widget.onTap(n),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _ThumbCard extends StatelessWidget {
  final double s;
  final double radius;
  final String imageUrl;
  final String title;
  final VoidCallback onTap;

  const _ThumbCard({
    required this.s,
    required this.radius,
    required this.imageUrl,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.of(context).devicePixelRatio;
    final cw = (170 * s * dpr).round();
    final ch = (100 * s * dpr).round();

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AppImage(
            url: imageUrl,
            fit: BoxFit.cover,
            cacheWidth: kIsWeb ? null : cw,
            cacheHeight: kIsWeb ? null : ch,
            borderRadius: radius,
          ),

          // fade de baixo + titulo
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.65),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            left: 10 * s,
            right: 10 * s,
            bottom: 8 * s,
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withOpacity(0.95),
                fontWeight: FontWeight.w900,
                fontSize: 11.5 * s,
                height: 1.05,
              ),
            ),
          ),

          // botão em cima da imagem
          Positioned.fill(
            child: Material(
              color: Colors.transparent,
              child: InkWell(onTap: onTap),
            ),
          ),
        ],
      ),
    );
  }
}

// ====== MODAL / SINOPSE ======

class _SynopsisDialog extends StatelessWidget {
  final String imageUrl;
  final String title;

  const _SynopsisDialog({
    required this.imageUrl,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final s = (w / 1024).clamp(0.85, 1.1);

    final maxW = (720.0 * s).clamp(320.0, 820.0);
    final radius = 16.0 * s;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxW),
        child: Material(
          color: Colors.transparent,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(radius),
            child: Container(
              color: const Color(0xFF0B100C).withOpacity(0.98),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        AppImage(url: imageUrl, fit: BoxFit.cover),
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.black.withOpacity(0.25),
                                  Colors.black.withOpacity(0.80),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 16 * s,
                          right: 54 * s,
                          bottom: 14 * s,
                          child: Text(
                            title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.96),
                              fontWeight: FontWeight.w900,
                              fontSize: 18 * s,
                              height: 1.05,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 10 * s,
                          right: 10 * s,
                          child: InkWell(
                            onTap: () => Navigator.of(context).pop(),
                            borderRadius: BorderRadius.circular(999),
                            child: Container(
                              padding: EdgeInsets.all(8 * s),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.45),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.18),
                                  width: 1,
                                ),
                              ),
                              child: Icon(
                                Icons.close,
                                size: 18 * s,
                                color: Colors.white.withOpacity(0.92),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.fromLTRB(16 * s, 14 * s, 16 * s, 16 * s),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sinopse',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.92),
                            fontWeight: FontWeight.w900,
                            fontSize: 14 * s,
                          ),
                        ),
                        SizedBox(height: 8 * s),
                        Text(
                          'Em breve: texto de sinopse aqui. (Depois você me manda o texto ou eu gero um pra cada título.)',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.78),
                            fontWeight: FontWeight.w600,
                            fontSize: 12.5 * s,
                            height: 1.35,
                          ),
                        ),
                        SizedBox(height: 14 * s),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.play_arrow),
                                label: const Text('Assistir'),
                              ),
                            ),
                            SizedBox(width: 10 * s),
                            OutlinedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.add),
                              label: const Text('Minha lista'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

