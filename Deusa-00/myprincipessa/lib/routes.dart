import 'package:flutter/material.dart';

import 'pages/login_page.dart';
import 'pages/profile_page.dart';
import 'pages/home_page.dart';
import 'pages/video_page.dart';

final GlobalKey<NavigatorState> navKey = GlobalKey<NavigatorState>();

final Map<String, WidgetBuilder> appRoutes = {
  '/login': (_) => const LoginPage(),
  '/perfil': (_) => const ProfilePage(),
  '/home': (_) => const HomePage(),
  '/player': (_) => const VideoPage(),
};

Route<void> curtainRoute(Widget page, {Color color = Colors.black}) {
  return PageRouteBuilder<void>(
    transitionDuration: const Duration(milliseconds: 520),
    reverseTransitionDuration: const Duration(milliseconds: 420),
    pageBuilder: (_, __, ___) => page,
    transitionsBuilder: (_, animation, __, child) {
      final a = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);

      return LayoutBuilder(
        builder: (context, c) {
          final half = c.maxWidth / 2;

          return Stack(
            children: [
              child,
              Align(
                alignment: Alignment.centerLeft,
                child: Transform.translate(
                  offset: Offset(-half * (1 - a.value), 0),
                  child: Container(width: half, height: double.infinity, color: color),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Transform.translate(
                  offset: Offset(half * (1 - a.value), 0),
                  child: Container(width: half, height: double.infinity, color: color),
                ),
              ),
            ],
          );
        },
      );
    },
  );
}

