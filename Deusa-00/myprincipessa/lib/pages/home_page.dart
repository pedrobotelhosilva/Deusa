import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../components/app_image.dart';
import '../routes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // =========================
  // BACKGROUND / LOGO / AVATAR
  // =========================
  static const homeBgUrl =
      'https://firebasestorage.googleapis.com/v0/b/myprincipessa.firebasestorage.app/o/shrekflix%2Fprofile%2Fbackground_whitout_sunflower.png?alt=media&token=ec605607-ac0b-49bc-8163-fe6f63a1b5da';

  static const logoUrl =
      'https://firebasestorage.googleapis.com/v0/b/myprincipessa.firebasestorage.app/o/shrekflix%2Fprofile%2Fshrekflix_titulo.png?alt=media&token=8583aa7a-84d3-43e7-be1a-28631b21c2b6';

  static const avatarUrl =
      'https://firebasestorage.googleapis.com/v0/b/myprincipessa.firebasestorage.app/o/shrekflix%2Fprofile%2Fmy_principessa_shrek.png?alt=media&token=6f676f93-dec5-4691-870d-9de1dd10a0f9';

  // =========================
  // BANNERS (1..23) + TITULOS
  // =========================
  static const _token = '4ba60949-78fa-42a1-bddf-70a58268580e';
  static const _base =
      'https://firebasestorage.googleapis.com/v0/b/myprincipessa.firebasestorage.app/o/shrekflix%2Fbanners%2Fshrek_';

  static String bannerUrl(int n) => '$_base$n.jpg?alt=media&token=$_token';

  static const titles = <String>[
    'Pântano do Amor', // 1
    'Para Sempre, Fiona', // 2
    'Ogro Apaixonado', // 3
    'Amor em Terras Distantes', // 4
    'A Princesa e o Ogro', // 5
    'Coração de Ogro', // 6
    'Beijo de Meia-Noite', // 7
    'Contra o Conto de Fadas', // 8
    'O Amor Não Tem Forma', // 9
    'Meu Lar é Você', // 10
    'O Destino do Pântano', // 11
    'A Escolha do Ogro', // 12
    'Eu Te Amo, Fiona', // 13
    'Amor Fora do Reino', // 14
    'A Última Torre', // 15
    'Ogro em Chamas', // 16
    'A Promessa do Pântano', // 17
    'Fiona: Meu Paraíso', // 18
    'Dois Monstros, Um Amor', // 19
    'A Noiva do Ogro', // 20
    'Entre Brigas e Beijos', // 21
    'O Final Feliz do Ogro', // 22
    'O Único Final que Importa', // 23
  ];

  // =========================
  // SINOPSES (1..23)
  // =========================
  static const synopses = <String>[
    'Amor Além da Ciência\nUm sentimento que não cabe em fórmulas vira o meu jeito mais simples de te amar: sem explicação, só verdade.', // 1
    'Paixão é Pouco\nEu achava que paixão era o máximo… até você aparecer e mudar o tamanho de tudo.', // 2
    'A Palavra Forte\nQuando eu digo “amor”, eu digo com convicção — e com você eu nunca tive dúvida.', // 3
    'Cada Pedaço de Você\nUm filme onde eu me apaixono por inteiro: por você inteira, sem atalhos.', // 4
    'Do Jeito Certo\nEntre encontros e detalhes, eu percebo: eu me apaixonei certo… porque foi por você.', // 5
    'Futebol e Fúria\nMesmo quando você fica brava, eu só consigo te achar mais real — e mais minha.', // 6
    'Me Veja Com Meus Olhos\nVocê tenta se diminuir, e eu passo o filme inteiro tentando te mostrar o que eu vejo: beleza e luz.', // 7
    'Cuidado Em Silêncio\nVocê ama fazendo. E eu aprendo que carinho é atitude, não discurso.', // 8
    'Detalhes que Acertam\nVocê repara no pequeno, e eu me sinto amado no grande — porque você sempre acerta em cheio.', // 9
    'O “R” no Final\nUma comédia romântica em que seu jeito de falar vira meu jeito favorito de sorrir.', // 10
    'Ironia Gostosa\nVocê lança uma frase, joga o “r” no fim… e eu me apaixono de novo, sem perceber.', // 11
    'Riso Preso, Amor Solto\nQuando você segura o riso, eu solto o coração — porque até isso em você é lindo.', // 12
    'Graça Questionável\nA gente ri do que não devia, e eu amo que com você tudo vira leve.', // 13
    'O Sorriso Mais Vivo\nUm romance onde o seu sorriso é a cena que eu quero rever todos os dias.', // 14
    'Dentes de Luz\nVocê sorri, e o mundo fica melhor — simples assim.', // 15
    'Lábios que Brilham\nEu chego perto e me perco, porque teus lábios parecem acender o resto do meu dia.', // 16
    'Pele Reluzente\nUm filme onde eu fico desarmado só de te ver, como se você tivesse a própria iluminação.', // 17
    'Quase Cego de Você\nVocê brilha, eu travo, e mesmo assim eu vou… porque é você.', // 18
    'Perdido nas Curvas\nEu me encontro em você exatamente quando eu me perco — e isso vira casa.', // 19
    'A Forma do Meu Destino\nEu não planejei te amar assim, mas parece que meu coração já sabia.', // 20
    'Convicção\nTodo mundo tem medo de dizer “eu te amo”. Eu não tenho, porque é você.', // 21
    'Minha Deusa\nUm final simples e gigante: eu te admiro, te desejo, te respeito — e te amo demais.', // 22
    '''Eu não sei bem como colocar em palavras um sentimento tão inexplicável — um daqueles que nem a ciência consegue explicar direito. Paixão é fácil de explicar, e é óbvio que eu estou apaixonado por você. Mas o que eu sinto vai além disso.

“Amor” é uma palavra forte. E justamente por ser forte, ela só faz sentido quando é dita com certeza e convicção. Por isso eu posso escrever com tranquilidade: eu amo cada pedaço de você. Sinto que eu me apaixonei do jeito certo.

Você é linda em todos os detalhes: quando fica puta com futebol; quando tenta justificar essa visão torta que você tem de si mesma (eu queria que você pudesse se ver com os meus olhos); o esforço que você faz pra cuidar de quem ama. Você presta atenção nas coisas pequenas e acerta em cheio.

Eu amo os “r” no fim da frase quando você tá sendo irônica ou engraçada. O riso meio preso quando você acha graça de algo levemente questionável. O seu sorriso — eu nunca vi ninguém sorrir com os dentes de um jeito tão vivo quanto você. E os seus lábios… parece que emitem luz. Junto com a sua pele reluzente, eles quase me cegam e me deixam perdido nas curvas do seu corpo.

EU TE AMO MUITO, MINHA DEUSA.''', // 23
  ];

  // =========================
  // VIDEOS (1..23)
  // =========================
  static const _videoToken = '6df87bf8-94d0-42fe-b6f5-f5765b45ab20';
  static const _videoBase =
      'https://firebasestorage.googleapis.com/v0/b/myprincipessa.firebasestorage.app/o/shrekflix%2Fvideos%2Fi_love_you_';

  static String videoUrl(int n) => '$_videoBase$n.mp4?alt=media&token=$_videoToken';

  double _clamp(double v, double a, double b) => v.clamp(a, b).toDouble();

  final Set<int> _myList = <int>{};
  int _tabIndex = 0; // 0 = Home, 1 = My List

  // =========================
  // INLINE PLAYER (overlay)
  // =========================
  bool _showPlayer = false;
  bool _playerUi = true;
  bool _playerLoading = false;
  bool _playerError = false;
  int? _playingId;
  VideoPlayerController? _vc;

  @override
  void dispose() {
    _vc?.dispose();
    super.dispose();
  }

  String _fmt(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    final s = d.inSeconds.remainder(60);
    if (h > 0) return '${two(h)}:${two(m)}:${two(s)}';
    return '${two(m)}:${two(s)}';
  }

  Future<void> _playInline(int id) async {
    if (id < 1 || id > 23) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Esse vídeo ainda não foi enviado.'),
          duration: Duration(milliseconds: 900),
        ),
      );
      return;
    }

    await _vc?.dispose();
    _vc = null;

    setState(() {
      _showPlayer = true;
      _playerUi = true;
      _playerLoading = true;
      _playerError = false;
      _playingId = id;
    });

    try {
      final c = VideoPlayerController.networkUrl(Uri.parse(videoUrl(id)));
      _vc = c;

      await c.initialize();
      await c.setLooping(false);
      await c.play();

      if (!mounted) return;
      setState(() {
        _playerLoading = false;
        _playerError = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _playerLoading = false;
        _playerError = true;
      });
    }
  }

  void _togglePlay() {
    final c = _vc;
    if (c == null || !c.value.isInitialized) return;

    if (c.value.isPlaying) {
      c.pause();
    } else {
      c.play();
    }
    setState(() {});
  }

  void _closePlayer() {
    _vc?.pause();
    setState(() {
      _showPlayer = false;
      _playerUi = true;
      _playerLoading = false;
      _playerError = false;
      _playingId = null;
    });
  }

  // =========================
  // MODAL (COM SINOPSE)
  // =========================
  void _openDetails(int id, double s) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'details',
      barrierColor: Colors.black.withOpacity(0.55),
      transitionDuration: const Duration(milliseconds: 180),
      pageBuilder: (_, __, ___) => const SizedBox.shrink(),
      transitionBuilder: (context, anim, __, ___) {
        final t = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
        final scale = 0.98 + (0.02 * t.value);

        final title = titles[id - 1];
        final url = bannerUrl(id);
        final synopsis = synopses[id - 1];
        final inList = _myList.contains(id);

        return Transform.scale(
          scale: scale,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Material(
                color: const Color(0xFF0E1410),
                borderRadius: BorderRadius.circular(16),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: AppImage(
                              url: url,
                              fit: BoxFit.cover,
                              borderRadius: 0,
                              cacheWidth: kIsWeb
                                  ? null
                                  : (1000 * MediaQuery.of(context).devicePixelRatio).round(),
                              cacheHeight: kIsWeb
                                  ? null
                                  : (560 * MediaQuery.of(context).devicePixelRatio).round(),
                            ),
                          ),
                          Positioned.fill(
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.black.withOpacity(0.15),
                                    Colors.black.withOpacity(0.55),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            left: 14,
                            right: 14,
                            bottom: 12,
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
                            right: 10,
                            top: 10,
                            child: Material(
                              color: Colors.black.withOpacity(0.40),
                              shape: const CircleBorder(),
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                onTap: () => Navigator.of(context).pop(),
                                child: const Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Icon(Icons.close, color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Sinopse',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.92),
                              fontWeight: FontWeight.w900,
                              fontSize: 13.5 * s,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            synopsis,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.76),
                              fontWeight: FontWeight.w600,
                              fontSize: 12.5 * s,
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: _ActionButton(
                                  s: s,
                                  icon: Icons.play_arrow_rounded,
                                  label: 'Assistir',
                                  onTap: () {
                                    Navigator.of(context).pop();
                                    _playInline(id);
                                  },
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _ActionButton(
                                  s: s,
                                  icon: inList ? Icons.check : Icons.add,
                                  label: inList ? 'Na Minha Lista' : 'Adicionar',
                                  onTap: () {
                                    setState(() {
                                      if (inList) {
                                        _myList.remove(id);
                                      } else {
                                        _myList.add(id);
                                      }
                                    });
                                    Navigator.of(context).pop();
                                  },
                                ),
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
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final trendingIds = List<int>.generate(10, (i) => 13 + i); // 13..22
    final classicsIds = List<int>.generate(6, (i) => 7 + i); // 7..12
    final adventuresIds = List<int>.generate(6, (i) => 1 + i); // 1..6
    final heroId = 23;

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

                final content = _tabIndex == 0
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _TopBar(
                            s: s,
                            logoUrl: logoUrl,
                            avatarUrl: avatarUrl,
                            navFont: navFont,
                            selectedIndex: _tabIndex,
                            onTabIndex: (i) => setState(() => _tabIndex = i),
                            onSearch: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Pesquisar (em breve)'),
                                  duration: Duration(milliseconds: 900),
                                ),
                              );
                            },
                            onAvatar: () {
                              navKey.currentState?.pushReplacementNamed('/perfil');
                            },
                          ),
                          SizedBox(height: 18 * s),
                          _HeroBanner(
                            s: s,
                            height: heroH,
                            radius: heroRadius,
                            imageUrl: bannerUrl(heroId),
                            title: titles[heroId - 1],
                            onTap: () => _openDetails(heroId, s),
                          ),
                          SizedBox(height: 20 * s),
                          _SnapRowSection(
                            s: s,
                            title: 'Em Alta: Te Amo!',
                            titleSize: rowTitle,
                            cardW: cardW,
                            cardH: cardH,
                            radius: cardRadius,
                            ids: trendingIds,
                            onTapId: (id) => _openDetails(id, s),
                          ),
                          SizedBox(height: 18 * s),
                          _SnapRowSection(
                            s: s,
                            title: 'Clássicos: Ti Amo Principessa!',
                            titleSize: rowTitle,
                            cardW: cardW,
                            cardH: cardH,
                            radius: cardRadius,
                            ids: classicsIds,
                            onTapId: (id) => _openDetails(id, s),
                          ),
                          SizedBox(height: 18 * s),
                          _SnapRowSection(
                            s: s,
                            title: "Aventuras Tão Tão Distantes: I Love You!",
                            titleSize: rowTitle,
                            cardW: cardW,
                            cardH: cardH,
                            radius: cardRadius,
                            ids: adventuresIds,
                            onTapId: (id) => _openDetails(id, s),
                          ),
                          SizedBox(height: 10 * s),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _TopBar(
                            s: s,
                            logoUrl: logoUrl,
                            avatarUrl: avatarUrl,
                            navFont: navFont,
                            selectedIndex: _tabIndex,
                            onTabIndex: (i) => setState(() => _tabIndex = i),
                            onSearch: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Pesquisar (em breve)'),
                                  duration: Duration(milliseconds: 900),
                                ),
                              );
                            },
                            onAvatar: () {
                              navKey.currentState?.pushReplacementNamed('/perfil');
                            },
                          ),
                          SizedBox(height: 18 * s),
                          Text(
                            'My List',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.92),
                              fontWeight: FontWeight.w900,
                              fontSize: 20 * s,
                            ),
                          ),
                          SizedBox(height: 10 * s),
                          if (_myList.isEmpty)
                            Text(
                              'Sua lista está vazia. Abra um card e adicione.',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.70),
                                fontWeight: FontWeight.w700,
                                fontSize: 13.5 * s,
                              ),
                            )
                          else
                            Wrap(
                              spacing: 12 * s,
                              runSpacing: 12 * s,
                              children: [
                                for (final id in _myList)
                                  _MyListCard(
                                    s: s,
                                    radius: 12 * s,
                                    id: id,
                                    onTap: () => _openDetails(id, s),
                                    onRemove: () => setState(() => _myList.remove(id)),
                                  ),
                              ],
                            ),
                          SizedBox(height: 16 * s),
                        ],
                      );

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
                              child: content,
                            ),
                            if (_showPlayer)
                              Positioned.fill(
                                child: GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onTap: () => setState(() => _playerUi = !_playerUi),
                                  child: Container(
                                    color: Colors.black,
                                    child: Stack(
                                      children: [
                                        Positioned.fill(
                                          child: Center(
                                            child: _playerError
                                                ? Column(
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      Text(
                                                        'Erro ao carregar vídeo.',
                                                        style: TextStyle(
                                                          color: Colors.white.withOpacity(0.9),
                                                          fontWeight: FontWeight.w800,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 10),
                                                      TextButton(
                                                        onPressed: () {
                                                          final id = _playingId;
                                                          if (id == null) return;
                                                          _playInline(id);
                                                        },
                                                        child: const Text('Tentar de novo'),
                                                      ),
                                                    ],
                                                  )
                                                : _playerLoading || _vc == null || !_vc!.value.isInitialized
                                                    ? const CircularProgressIndicator()
                                                    : AspectRatio(
                                                        aspectRatio: _vc!.value.aspectRatio == 0
                                                            ? (16 / 9)
                                                            : _vc!.value.aspectRatio,
                                                        child: VideoPlayer(_vc!),
                                                      ),
                                          ),
                                        ),
                                        if (_playerUi) ...[
                                          Positioned(
                                            left: 0,
                                            right: 0,
                                            top: 0,
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  begin: Alignment.topCenter,
                                                  end: Alignment.bottomCenter,
                                                  colors: [
                                                    Colors.black.withOpacity(0.75),
                                                    Colors.black.withOpacity(0.0),
                                                  ],
                                                ),
                                              ),
                                              child: Row(
                                                children: [
                                                  Material(
                                                    color: Colors.black.withOpacity(0.35),
                                                    shape: const CircleBorder(),
                                                    child: InkWell(
                                                      customBorder: const CircleBorder(),
                                                      onTap: _closePlayer,
                                                      child: const Padding(
                                                        padding: EdgeInsets.all(10),
                                                        child: Icon(Icons.close, color: Colors.white),
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Expanded(
                                                    child: Text(
                                                      _playingId == null ? '' : titles[_playingId! - 1],
                                                      maxLines: 1,
                                                      overflow: TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        color: Colors.white.withOpacity(0.92),
                                                        fontWeight: FontWeight.w900,
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          if (!_playerLoading && _vc != null && _vc!.value.isInitialized)
                                            Positioned.fill(
                                              child: Center(
                                                child: Material(
                                                  color: Colors.black.withOpacity(0.30),
                                                  shape: const CircleBorder(),
                                                  child: InkWell(
                                                    customBorder: const CircleBorder(),
                                                    onTap: _togglePlay,
                                                    child: Padding(
                                                      padding: const EdgeInsets.all(16),
                                                      child: Icon(
                                                        _vc!.value.isPlaying ? Icons.pause : Icons.play_arrow,
                                                        color: Colors.white.withOpacity(0.95),
                                                        size: 52,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          Positioned(
                                            left: 0,
                                            right: 0,
                                            bottom: 0,
                                            child: Container(
                                              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                  begin: Alignment.bottomCenter,
                                                  end: Alignment.topCenter,
                                                  colors: [
                                                    Colors.black.withOpacity(0.75),
                                                    Colors.black.withOpacity(0.0),
                                                  ],
                                                ),
                                              ),
                                              child: (_vc == null || !_vc!.value.isInitialized)
                                                  ? const SizedBox(height: 24)
                                                  : ValueListenableBuilder(
                                                      valueListenable: _vc!,
                                                      builder: (context, VideoPlayerValue v, _) {
                                                        final pos = v.position;
                                                        final dur = v.duration;

                                                        final maxMs = dur.inMilliseconds <= 0 ? 1 : dur.inMilliseconds;
                                                        final curMs = pos.inMilliseconds.clamp(0, maxMs);

                                                        return Column(
                                                          mainAxisSize: MainAxisSize.min,
                                                          children: [
                                                            Slider(
                                                              value: curMs.toDouble(),
                                                              min: 0,
                                                              max: maxMs.toDouble(),
                                                              onChanged: (val) {
                                                                _vc!.seekTo(Duration(milliseconds: val.round()));
                                                              },
                                                            ),
                                                            Row(
                                                              children: [
                                                                Text(
                                                                  _fmt(pos),
                                                                  style: TextStyle(
                                                                    color: Colors.white.withOpacity(0.85),
                                                                    fontWeight: FontWeight.w800,
                                                                    fontSize: 12,
                                                                  ),
                                                                ),
                                                                const Spacer(),
                                                                Text(
                                                                  _fmt(dur),
                                                                  style: TextStyle(
                                                                    color: Colors.white.withOpacity(0.85),
                                                                    fontWeight: FontWeight.w800,
                                                                    fontSize: 12,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ],
                                                        );
                                                      },
                                                    ),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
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

// =========================
// TOP BAR (Home / My List)
// =========================

class _TopBar extends StatelessWidget {
  final double s;
  final String logoUrl;
  final String avatarUrl;
  final double navFont;
  final int selectedIndex;
  final void Function(int i) onTabIndex;
  final VoidCallback onSearch;
  final VoidCallback onAvatar;

  const _TopBar({
    required this.s,
    required this.logoUrl,
    required this.avatarUrl,
    required this.navFont,
    required this.selectedIndex,
    required this.onTabIndex,
    required this.onSearch,
    required this.onAvatar,
  });

  @override
  Widget build(BuildContext context) {
    final tabs = const ['Home', 'My List'];

    return Stack(
      clipBehavior: Clip.none,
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
                      selected: selectedIndex == i,
                      fontSize: navFont,
                      onTap: () => onTabIndex(i),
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
              width: (widget.selected ? 46 : (_hover ? 30 : 0)) * widget.s,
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

// =========================
// AVATAR (clicável inteiro)
// =========================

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
    final size = 56.0 * widget.s;

    return SizedBox(
      width: size,
      height: size,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: Material(
          color: Colors.transparent,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: widget.onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              curve: Curves.easeOut,
              padding: EdgeInsets.all(3.0 * widget.s),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(_hover ? 0.95 : 0.75),
                  width: 2.2 * widget.s,
                ),
              ),
              child: ClipOval(
                child: AppImage(url: widget.url, fit: BoxFit.cover, circle: true),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// =========================
// HERO (imagem = botão)
// =========================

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

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(radius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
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
              right: 18 * s,
              child: Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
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

// =========================
// SNAP ROW (PageView) - ids
// =========================

class _SnapRowSection extends StatelessWidget {
  final double s;
  final String title;
  final double titleSize;
  final double cardW;
  final double cardH;
  final double radius;
  final List<int> ids;
  final void Function(int id) onTapId;

  const _SnapRowSection({
    required this.s,
    required this.title,
    required this.titleSize,
    required this.cardW,
    required this.cardH,
    required this.radius,
    required this.ids,
    required this.onTapId,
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
                key: ValueKey('snap-$viewportFraction-${ids.length}'),
                s: s,
                radius: radius,
                gap: gap,
                viewportFraction: viewportFraction,
                ids: ids,
                onTapId: onTapId,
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
  final List<int> ids;
  final void Function(int id) onTapId;

  const _SnapCarousel({
    super.key,
    required this.s,
    required this.radius,
    required this.gap,
    required this.viewportFraction,
    required this.ids,
    required this.onTapId,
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
          itemCount: widget.ids.length,
          physics: const BouncingScrollPhysics(),
          itemBuilder: (context, i) {
            final dist = (page - i).abs();
            final t = (1.0 - dist).clamp(0.0, 1.0);
            final scale = 0.96 + (0.06 * t);

            final id = widget.ids[i];

            return Padding(
              padding: EdgeInsets.only(right: widget.gap),
              child: Transform.scale(
                scale: scale,
                alignment: Alignment.center,
                child: _ThumbCard(
                  s: widget.s,
                  radius: widget.radius,
                  id: id,
                  onTap: () => widget.onTapId(id),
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
  final int id;
  final VoidCallback onTap;

  const _ThumbCard({
    required this.s,
    required this.radius,
    required this.id,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.of(context).devicePixelRatio;
    final cw = (170 * s * dpr).round();
    final ch = (100 * s * dpr).round();

    final url = _HomePageState.bannerUrl(id);
    final title = _HomePageState.titles[id - 1];

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(radius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            Positioned.fill(
              child: AppImage(
                url: url,
                fit: BoxFit.cover,
                cacheWidth: kIsWeb ? null : cw,
                cacheHeight: kIsWeb ? null : ch,
                borderRadius: radius,
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.05),
                      Colors.black.withOpacity(0.60),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 10 * s,
              right: 10 * s,
              bottom: 10 * s,
              child: Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.95),
                  fontWeight: FontWeight.w900,
                  fontSize: 12.5 * s,
                  height: 1.05,
                ),
              ),
            ),
            Positioned(
              right: 8 * s,
              top: 8 * s,
              child: Icon(
                Icons.play_circle_fill,
                size: 18 * s,
                color: Colors.white.withOpacity(0.85),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =========================
// MY LIST CARD
// =========================

class _MyListCard extends StatelessWidget {
  final double s;
  final double radius;
  final int id;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  const _MyListCard({
    required this.s,
    required this.radius,
    required this.id,
    required this.onTap,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final url = _HomePageState.bannerUrl(id);
    final title = _HomePageState.titles[id - 1];

    return SizedBox(
      width: 190 * s,
      child: Material(
        color: Colors.black.withOpacity(0.10),
        borderRadius: BorderRadius.circular(radius),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: AppImage(
                  url: url,
                  fit: BoxFit.cover,
                  borderRadius: 0,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.92),
                        fontWeight: FontWeight.w900,
                        fontSize: 13.5 * s,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 34 * s,
                      child: TextButton(
                        onPressed: onRemove,
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.black.withOpacity(0.18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(
                              color: Colors.white.withOpacity(0.20),
                              width: 1.0,
                            ),
                          ),
                        ),
                        child: Text(
                          'Remover',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.92),
                            fontWeight: FontWeight.w800,
                            fontSize: 12.5 * s,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =========================
// ACTION BUTTON (modal)
// =========================

class _ActionButton extends StatelessWidget {
  final double s;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.s,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40 * s,
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          backgroundColor: Colors.white.withOpacity(0.08),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(
              color: Colors.white.withOpacity(0.20),
              width: 1.0,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white.withOpacity(0.92)),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withOpacity(0.92),
                fontWeight: FontWeight.w900,
                fontSize: 13.0 * s,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

