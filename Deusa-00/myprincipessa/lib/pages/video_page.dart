import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoArgs {
  final int id;
  final String title;
  final String videoUrl;
  final String? posterUrl;

  const VideoArgs({
    required this.id,
    required this.title,
    required this.videoUrl,
    this.posterUrl,
  });
}

class VideoPage extends StatefulWidget {
  const VideoPage({super.key});

  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  VideoPlayerController? _controller;
  bool _uiVisible = true;
  bool _loading = true;
  bool _error = false;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _init(VideoArgs args) async {
    try {
      final c = VideoPlayerController.networkUrl(Uri.parse(args.videoUrl));
      _controller = c;

      await c.initialize();
      await c.setLooping(false);
      await c.play();

      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = true;
      });
    }
  }

  void _toggleUi() {
    setState(() => _uiVisible = !_uiVisible);
  }

  void _togglePlay() {
    final c = _controller;
    if (c == null || !c.value.isInitialized) return;

    if (c.value.isPlaying) {
      c.pause();
    } else {
      c.play();
    }
    setState(() {});
  }

  String _fmt(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    final h = d.inHours;
    final m = d.inMinutes.remainder(60);
    final s = d.inSeconds.remainder(60);

    if (h > 0) {
      return '${two(h)}:${two(m)}:${two(s)}';
    }
    return '${two(m)}:${two(s)}';
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as VideoArgs?;

    if (args == null) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Text(
            'Faltou argumentos do player.',
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    }

    if (_controller == null && !_loading && !_error) {
      // não entra aqui
    }

    if (_controller == null && _loading) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_controller == null) _init(args);
      });
    }

    final c = _controller;
    final initialized = c?.value.isInitialized ?? false;
    final playing = c?.value.isPlaying ?? false;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _toggleUi,
                child: Center(
                  child: _error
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
                                setState(() {
                                  _loading = true;
                                  _error = false;
                                });
                                _controller?.dispose();
                                _controller = null;
                                _init(args);
                              },
                              child: const Text('Tentar de novo'),
                            ),
                          ],
                        )
                      : _loading || !initialized
                          ? const AspectRatio(
                              aspectRatio: 16 / 9,
                              child: Center(
                                child: CircularProgressIndicator(),
                              ),
                            )
                          : AspectRatio(
                              aspectRatio: c!.value.aspectRatio == 0
                                  ? (16 / 9)
                                  : c.value.aspectRatio,
                              child: VideoPlayer(c),
                            ),
                ),
              ),
            ),

            // UI Overlay
            if (_uiVisible) ...[
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                          onTap: () => Navigator.of(context).pop(),
                          child: const Padding(
                            padding: EdgeInsets.all(10),
                            child: Icon(Icons.arrow_back, color: Colors.white),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          args.title,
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

              // Play/Pause center
              if (!_loading && initialized)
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
                            playing ? Icons.pause : Icons.play_arrow,
                            color: Colors.white.withOpacity(0.95),
                            size: 44,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

              // Bottom controls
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
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_loading || !initialized)
                        const SizedBox(height: 24)
                      else
                        ValueListenableBuilder(
                          valueListenable: c!,
                          builder: (context, VideoPlayerValue v, _) {
                            final pos = v.position;
                            final dur = v.duration;

                            final maxMs = dur.inMilliseconds <= 0 ? 1 : dur.inMilliseconds;
                            final curMs = pos.inMilliseconds.clamp(0, maxMs);

                            return Column(
                              children: [
                                Slider(
                                  value: curMs.toDouble(),
                                  min: 0,
                                  max: maxMs.toDouble(),
                                  onChanged: (val) {
                                    c.seekTo(Duration(milliseconds: val.round()));
                                  },
                                ),
                                Row(
                                  children: [
                                    Text(
                                      _fmt(pos),
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.85),
                                        fontWeight: FontWeight.w700,
                                        fontSize: 12,
                                      ),
                                    ),
                                    const Spacer(),
                                    Text(
                                      _fmt(dur),
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.85),
                                        fontWeight: FontWeight.w700,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          },
                        ),

                      const SizedBox(height: 6),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (!kIsWeb)
                            const SizedBox.shrink(),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

