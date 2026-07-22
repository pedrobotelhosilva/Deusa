import 'dart:html' as html;

bool _installed = false;

bool _isHome() {
  final hash = (html.window.location.hash ?? '').trim();
  return hash.startsWith('#/home');
}

void ensureStartsAtLogin() {
  // mantém como você quiser; não mexe aqui se já tá ok.
  // (se quiser deixar: só força #/login quando não estiver em nenhuma rota conhecida)
}

void installRefreshShortcutsToLogin({required void Function() onReset}) {
  if (_installed) return;
  _installed = true;

  html.document.onKeyDown.listen((e) {
    final key = (e.key ?? '').toLowerCase();
    final ctrlOrMeta = e.ctrlKey || e.metaKey;

    final isF5 = key == 'f5';
    final isCtrlR = ctrlOrMeta && key == 'r';

    if (!isF5 && !isCtrlR) return;

    // SEMPRE bloqueia o refresh do browser
    e.preventDefault();
    e.stopPropagation();

    // No HOME: não faz nada (só bloqueia)
    if (_isHome()) return;

    // Fora do HOME: seu comportamento antigo (voltar pro login)
    html.window.history.replaceState(null, '', '#/login');
    onReset();
  });
}

