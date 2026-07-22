import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'routes.dart';
import 'theme.dart';
import 'components/web_refresh_guard.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  void initState() {
    super.initState();

    if (kIsWeb) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // garante que a URL (hash) começa no login sem reload
        ensureStartsAtLogin();

        // Ctrl/Cmd+R e F5 => volta pro login sem recarregar
        installRefreshShortcutsToLogin(
          onReset: () {
            navKey.currentState?.pushNamedAndRemoveUntil('/login', (r) => false);
          },
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navKey,
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      routes: appRoutes,

      // refresh/reload sempre começa no /login
      onGenerateInitialRoutes: (_) {
        final loginBuilder = appRoutes['/login']!;
        return [
          MaterialPageRoute(
            settings: const RouteSettings(name: '/login'),
            builder: loginBuilder,
          ),
        ];
      },
    );
  }
}

