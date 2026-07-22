import 'package:flutter/material.dart';
import '../components/app_image.dart';
import '../components/curtain_overlay.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  static const terminalGreen = Color(0xFF00FF66);

  static const bgUrl =
      'https://firebasestorage.googleapis.com/v0/b/myprincipessa.firebasestorage.app/o/shrekflix%2Fbg%2Fbackground_charada.png?alt=media&token=7cbedae3-08cb-4dcd-9750-c8d8cebacfc6';

  final _controller = TextEditingController();
  String? _error;

//  final List<String> _answers = ['batman', 'the batman', 'o batman'];
  final List<String> _answers = ['eu', 'tu', 'nós bota nela'];

  String _normalize(String s) {
    return s
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^\p{L}\p{N}\s]+', unicode: true), '')
        .replaceAll(RegExp(r'\s+'), ' ');
  }

  Future<void> _check() async {
    final value = _normalize(_controller.text);
    final ok = _answers.map(_normalize).contains(value);

    setState(() => _error = ok ? null : ' ');

    if (!ok) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.black.withOpacity(0.85),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: const Text(
          'Acesso liberado ✅',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: terminalGreen,
            fontWeight: FontWeight.w900,
            fontSize: 18,
          ),
        ),
      ),
    );

    await Future.delayed(const Duration(milliseconds: 700));
    if (mounted) Navigator.of(context).pop();

    if (!mounted) return;

    await CurtainOverlay.run(
      context,
      color: const Color(0xFF8B0000), // cortina vermelha
      onClosed: () async {
        Navigator.of(context).pushReplacementNamed('/perfil');
        await Future.delayed(const Duration(milliseconds: 16)); // 1 frame
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final keyboardOpen = bottomInset > 0;

    const padH = 24.0;
    const padTop = 32.0;
    const padBottom = 32.0;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: AppImage(
              url: bgUrl,
              coverViewport: true,
            ),
          ),
          Container(color: Colors.black.withOpacity(0.48)),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, c) {
                final w = c.maxWidth;

                final titleSize = w < 380 ? 24.0 : 28.0;
                final inputSize = w < 380 ? 16.0 : 18.0;

                final minH =
                    (c.maxHeight - padTop - padBottom).clamp(0.0, double.infinity);

                return ScrollConfiguration(
                  behavior: const _NoGlow(),
                  child: SingleChildScrollView(
                    physics: keyboardOpen
                        ? const ClampingScrollPhysics()
                        : const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(
                      padH,
                      padTop,
                      padH,
                      padBottom + (keyboardOpen ? bottomInset : 0),
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: minH),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 420),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                '¿O alter ego de seu namorado?',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: terminalGreen,
                                  fontSize: titleSize,
                                  fontWeight: FontWeight.w900,
                                  height: 1.15,
                                ),
                              ),
                              const SizedBox(height: 22),
                              TextField(
                                controller: _controller,
                                autofocus: true,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: terminalGreen,
                                  fontWeight: FontWeight.w800,
                                  fontSize: inputSize,
                                ),
                                cursorColor: terminalGreen,
                                decoration: InputDecoration(
                                  hintText: 'Resposta',
                                  hintStyle: TextStyle(
                                    color: terminalGreen.withOpacity(0.55),
                                    fontWeight: FontWeight.w700,
                                  ),
                                  errorText: _error,
                                  errorStyle: const TextStyle(color: terminalGreen),
                                  filled: true,
                                  fillColor: Colors.black.withOpacity(0.35),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 18,
                                    vertical: 16,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: BorderSide(
                                      color: terminalGreen.withOpacity(0.35),
                                      width: 1.2,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(16),
                                    borderSide: const BorderSide(
                                      color: terminalGreen,
                                      width: 1.6,
                                    ),
                                  ),
                                ),
                                onSubmitted: (_) => _check(),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                _error == null ? '??????????' : 'Resposta errada :(',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: terminalGreen.withOpacity(0.65),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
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

class _NoGlow extends MaterialScrollBehavior {
  const _NoGlow();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}

